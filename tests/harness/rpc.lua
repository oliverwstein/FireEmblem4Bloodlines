-- Generic Mesen 2 --testrunner RPC engine for FE4 unit, scenario, and UI tests.
-- Template variables substituted by mesen_runner.py:
--   %(bootstate)s       hex string of .mss savestate or nil
--   %(save_bootstate)s  true/false
--   %(wait_addr)s       24-bit CPU address of rlMainLoopWaitForVBlank
--   %(cursor_addr)s     WRAM offset of wMapCursorState
--   %(flags_addr)s      WRAM offset of wMapSystemFlags
--   %(rn_array_addr)s   WRAM offset of aRNArray
--   %(rn_index_addr)s   WRAM offset of wRNIndex
--   %(jobs)s            Lua table of jobs

local sram_size = (emu.getMemorySize and emu.getMemorySize(emu.memType.snesSaveRam)) or 0x2000
for i = 0, sram_size - 1 do emu.write(i, 0, emu.memType.snesSaveRam) end

local WAIT_ADDR = %(wait_addr)s
local JOBS = %(jobs)s
local VWF_UPLOAD_ADDR = %(vwf_upload_addr)s
local VWF_TILES = %(vwf_tiles_lua)s
local INIDISP_ADDR = %(inidisp_addr)s
local TM_ADDR = %(tm_addr)s
local BG3SC_ADDR = %(bg3sc_addr)s
local BG34NBA_ADDR = %(bg34nba_addr)s

local f = 0
local phase = "boot"
local base_state = nil
local want = nil
local sawScene = false
local idleSince = nil

local job_idx = 1
local step_idx = 1
local call_state = nil
local run_state = nil
local watch_cb = nil
local stop_cb = nil
local vwf_dirty_frames = 0
local vwf_reported = {}
local vwf_report_count = 0
-- Frames to wait for the main loop to come back to rlMainLoopWaitForVBlank between
-- steps; a screen whose routine loops on its own (or a hang) never does.
local STUCK_FRAMES = 1200
local wait_since = nil

local function hex(s)
  local h = {}
  for i = 1, #s do h[#h + 1] = string.format("%%02x", s:byte(i)) end
  return table.concat(h)
end

local function dump_mem(mt, off, len)
  local h = {}
  for i = 0, len - 1 do
    h[#h + 1] = string.format("%%02x", emu.read(off + i, mt))
  end
  return table.concat(h)
end

local function mem_type(name)
  if name == "sram" then return emu.memType.snesSaveRam end
  if name == "vram" then return emu.memType.snesVideoRam end
  if name == "cgram" then return emu.memType.snesCgRam end
  if name == "oam" then return emu.memType.snesSpriteRam end
  return emu.memType.snesWorkRam
end

local registered_stops = {}
local registered_watches = {}

-- Record the registers where the call is cut short (stop_at), then put the CPU back
-- at rlMainLoopWaitForVBlank with the stack, flags, data bank and direct page it had
-- before the call (rlMainLoopWaitForVBlank itself does rep #$30).
local function capture_post()
  local post = emu.getState()
  call_state.post = {
    ["cpu.a"] = post["cpu.a"], ["cpu.x"] = post["cpu.x"], ["cpu.y"] = post["cpu.y"],
    ["cpu.sp"] = post["cpu.sp"], ["cpu.ps"] = post["cpu.ps"],
    ["cpu.dbr"] = post["cpu.dbr"], ["cpu.d"] = post["cpu.d"],
    ["cpu.k"] = post["cpu.k"], ["cpu.pc"] = post["cpu.pc"],
  }
  return post
end

local function leave_call()
  local post = capture_post()
  post["cpu.sp"] = call_state.pre_sp
  post["cpu.ps"] = call_state.pre_ps
  post["cpu.dbr"] = call_state.pre_dbr
  post["cpu.d"] = call_state.pre_d
  post["cpu.k"] = (WAIT_ADDR >> 16) & 0xFF
  post["cpu.pc"] = WAIT_ADDR & 0xFFFF
  emu.setState(post)
end

local function ensure_stop_cb(addr)
  if registered_stops[addr] then return end
  registered_stops[addr] = true
  emu.addMemoryCallback(function()
    if call_state and call_state.stop_at == addr and not call_state.stopped_at then
      call_state.stopped_at = true
      leave_call()
    end
  end, emu.callbackType.exec, addr, addr)
end

local function ensure_watch_cb(s_addr, e_addr)
  local key = string.format("%%05X:%%05X", s_addr, e_addr)
  if registered_watches[key] then return key end
  registered_watches[key] = true
  emu.addMemoryCallback(function(addr, val)
    if call_state and call_state.watch_key == key then
      -- Keep the first 32 (a routine looping over the range writes millions).
      local hits = call_state.watch_hits
      if #hits < 32 then
        hits[#hits + 1] = string.format("%%06X:%%02X", addr, val)
      elseif #hits == 32 then
        hits[33] = "more"
      end
    end
  end, emu.callbackType.write, s_addr, e_addr, emu.cpuType.snes, emu.memType.snesWorkRam)
  return key
end

local BOOTSTATE = %(bootstate)s
if BOOTSTATE then
  local b = {}
  for i = 1, #BOOTSTATE, 2 do b[#b + 1] = string.char(tonumber(BOOTSTATE:sub(i, i + 1), 16)) end
  base_state = table.concat(b)
  phase = "load_base"
  want = "load_boot"
end

local function check_live_vwf_collisions(job, dt)
  local inidisp = emu.read(INIDISP_ADDR, emu.memType.snesWorkRam)
  local tm = emu.read(TM_ADDR, emu.memType.snesWorkRam)
  if (inidisp & 0x80) ~= 0 or (tm & 0x04) == 0 then
    return
  end
  local bg3sc = emu.read(BG3SC_ADDR, emu.memType.snesWorkRam)
  local bg34nba = emu.read(BG34NBA_ADDR, emu.memType.snesWorkRam)
  local map_base = ((bg3sc >> 2) * 0x400) * 2
  local chr_base = (bg34nba & 0x0F) * 0x2000
  local vram = emu.memType.snesVideoRam
  local seen = {}
  local non_blank = {}
  local tiles = VWF_TILES
  if job.vwf_tiles then
    if not job._vwf_set then
      local s = {}
      for _, t in ipairs(job.vwf_tiles) do s[t] = true end
      job._vwf_set = s
    end
    tiles = job._vwf_set
  end
  for i = 0, 895 do
    local off = map_base + i * 2
    local lo = emu.read(off, vram)
    local hi = emu.read(off + 1, vram)
    local t = (lo + hi * 256) & 0x3FF
    if tiles[t] then
      local nb = non_blank[t]
      if nb == nil then
        nb = false
        local tbase = chr_base + t * 16
        for b = 0, 15 do
          if emu.read(tbase + b, vram) ~= 0 then
            nb = true
            break
          end
        end
        non_blank[t] = nb
      end
      if nb then
        local c = i %% 32
        local r = i // 32
        if seen[t] then
          local p = seen[t]
          local key = string.format("%%d:%%d,%%d:%%d,%%d", t, p[1], p[2], c, r)
          if not vwf_reported[key] and vwf_report_count < 16 then
            vwf_reported[key] = true
            vwf_report_count = vwf_report_count + 1
            print(string.format("VWF_COLLISION %%s frame=%%d tile=%%d pos=(%%d,%%d)+(%%d,%%d)",
              job.id, dt, t, p[1], p[2], c, r))
          end
        else
          seen[t] = {c, r}
        end
      end
    end
  end
end

if VWF_UPLOAD_ADDR > 0 then
  emu.addMemoryCallback(function()
    if phase == "run_frames" then
      vwf_dirty_frames = 3
    end
  end, emu.callbackType.exec, VWF_UPLOAD_ADDR, VWF_UPLOAD_ADDR)
end

local function finish_job()
  vwf_dirty_frames = 0
  vwf_reported = {}
  vwf_report_count = 0
  job_idx = job_idx + 1
  step_idx = 1
  if job_idx > #JOBS then
    print("DONE")
    emu.stop(0)
    return false
  end
  want = "load_base"
  wait_since = f
  return true
end

local function report_call()
  local post = call_state.post or emu.getState()
  local sp_delta = post["cpu.sp"] - call_state.pre_sp
  local job = JOBS[job_idx]
  local st = job.steps[step_idx]
  print(string.format(
    "CALL %%s %%s a=%%04X x=%%04X y=%%04X sp=%%04X ps=%%02X dbr=%%02X d=%%04X pc=%%02X:%%04X sp_delta=%%d stopped_at=%%s timed_out=%%s hits=%%s",
    job.id, st.name or "call",
    post["cpu.a"] or 0, post["cpu.x"] or 0, post["cpu.y"] or 0,
    post["cpu.sp"] or 0, post["cpu.ps"] or 0, post["cpu.dbr"] or 0, post["cpu.d"] or 0,
    post["cpu.k"] or 0, post["cpu.pc"] or 0,
    sp_delta, tostring(call_state.stopped_at), tostring(call_state.timed_out),
    table.concat(call_state.watch_hits, ",")
  ))
end

local run_sync_steps

-- Drop the rest of the current job and start the next from the boot state at the
-- very next instruction, wherever the CPU is. Jumping back to
-- rlMainLoopWaitForVBlank is not enough: a routine run on bad data can overwrite
-- the RAM the NMI handler jumps through, and the NMI due at end of frame then
-- crashes before the main loop runs again.
local recovering = false
local function arm_recovery()
  wait_since = nil
  if recovering then return end
  recovering = true
  local ref
  ref = emu.addMemoryCallback(function()
    if not recovering then return end
    recovering = false
    emu.removeMemoryCallback(ref, emu.callbackType.exec, 0x000000, 0xFFFFFF)
    emu.loadSavestate(base_state)
    want = nil
    phase = "jobs"
    run_sync_steps()
  end, emu.callbackType.exec, 0x000000, 0xFFFFFF)
end

local function abort_job(reason)
  print(string.format("ABORT %%s %%s", JOBS[job_idx].id, reason))
  call_state = nil
  run_state = nil
  phase = "jobs"
  if finish_job() then arm_recovery() end
end

function run_sync_steps()
  local job = JOBS[job_idx]
  while job and step_idx <= #job.steps do
    local st = job.steps[step_idx]
    local op = st.op
    if op == "poke_byte" then
      emu.write(st.addr, st.val & 0xFF, mem_type(st.mem))
      step_idx = step_idx + 1
    elseif op == "poke_word" then
      local mt = mem_type(st.mem)
      emu.write(st.addr, st.val & 0xFF, mt)
      emu.write(st.addr + 1, (st.val >> 8) & 0xFF, mt)
      step_idx = step_idx + 1
    elseif op == "poke_bytes" then
      local mt = mem_type(st.mem)
      local data = st.hex
      for i = 1, #data, 2 do
        emu.write(st.addr + ((i - 1) // 2), tonumber(data:sub(i, i + 1), 16), mt)
      end
      step_idx = step_idx + 1
    elseif op == "set_rns" then
      local mt = emu.memType.snesWorkRam
      for i, v in ipairs(st.rns) do
        emu.write(%(rn_array_addr)s + (i - 1), v & 0xFF, mt)
      end
      emu.write(%(rn_index_addr)s, 0, mt)
      emu.write(%(rn_index_addr)s + 1, 0, mt)
      step_idx = step_idx + 1
    elseif op == "read" then
      local mt = mem_type(st.mem)
      print(string.format("READ %%s %%s %%s", job.id, st.name, dump_mem(mt, st.addr, st.len)))
      step_idx = step_idx + 1
    elseif op == "regs" then
      local r = function(a) return emu.read(a, emu.memType.snesWorkRam) end
      print(string.format("REGS %%s %%s BGMODE=%%02X BG12NBA=%%02X BG34NBA=%%02X BG3SC=%%02X",
        job.id, st.name, r(0x74), r(0x7A), r(0x7B), r(0x78)))
      step_idx = step_idx + 1
    elseif op == "shot" then
      print(string.format("SHOT %%s %%s %%s", job.id, st.name, hex(emu.takeScreenshot())))
      step_idx = step_idx + 1
    elseif op == "call" then
      local s = emu.getState()
      local sp = s["cpu.sp"]
      local ret = WAIT_ADDR - 1
      emu.write(sp, (WAIT_ADDR >> 16) & 0xFF, emu.memType.snesMemory)
      emu.write(sp - 1, (ret >> 8) & 0xFF, emu.memType.snesMemory)
      emu.write(sp - 2, ret & 0xFF, emu.memType.snesMemory)
      call_state = {
        pre_sp = sp,
        pre_ps = s["cpu.ps"],
        pre_dbr = s["cpu.dbr"],
        pre_d = s["cpu.d"],
        frames = 0,
        max_frames = st.max_frames or 10,
        watch_hits = {},
        stopped_at = false,
        timed_out = false,
      }
      s["cpu.sp"] = sp - 3
      if st.a ~= nil then s["cpu.a"] = st.a end
      if st.x ~= nil then s["cpu.x"] = st.x end
      if st.y ~= nil then s["cpu.y"] = st.y end
      if st.ps ~= nil then s["cpu.ps"] = st.ps end
      if st.dbr ~= nil then s["cpu.dbr"] = st.dbr end
      if st.d ~= nil then s["cpu.d"] = st.d end
      s["cpu.k"] = (st.target >> 16) & 0xFF
      s["cpu.pc"] = st.target & 0xFFFF

      if st.watch_start and st.watch_end then
        call_state.watch_key = ensure_watch_cb(st.watch_start, st.watch_end)
      end

      if st.stop_at then
        call_state.stop_at = st.stop_at
        ensure_stop_cb(st.stop_at)
      end

      emu.setState(s)
      return true
    elseif op == "run_frames" then
      run_state = {
        start_frame = f,
        frames = st.frames,
        inputs = st.inputs or {},
        until_wram = st.until_wram,
      }
      phase = "run_frames"
      return true
    else
      print("ERROR unknown op " .. tostring(op))
      emu.stop(1)
      return false
    end
  end
  return finish_job()
end

emu.addMemoryCallback(function()
  if recovering then return end
  wait_since = nil
  if want == "save_boot" then
    base_state = emu.createSavestate()
    want = nil
    if %(save_bootstate)s then
      print("STATE " .. hex(base_state))
    end
    phase = "jobs"
    if #JOBS == 0 then
      print("DONE")
      emu.stop(0)
      return
    end
    run_sync_steps()
    return
  elseif want == "load_boot" then
    emu.loadSavestate(base_state)
    base_state = emu.createSavestate()
    want = nil
    phase = "jobs"
    if #JOBS == 0 then
      print("DONE")
      emu.stop(0)
      return
    end
    run_sync_steps()
    return
  elseif want == "load_base" then
    emu.loadSavestate(base_state)
    want = nil
    phase = "jobs"
    run_sync_steps()
    return
  end

  if phase == "jobs" and call_state then
    report_call()
    call_state = nil
    step_idx = step_idx + 1
    run_sync_steps()
  elseif phase == "run_frames_done" then
    phase = "jobs"
    step_idx = step_idx + 1
    run_sync_steps()
  end
end, emu.callbackType.exec, WAIT_ADDR, WAIT_ADDR)

emu.addEventCallback(function()
  if phase == "boot" then
    if not idleSince then
      emu.setInput({a = (f %% 20) < 2, start = (f %% 120) < 2 and f < 4000}, 0)
    else
      emu.setInput({}, 0)
    end
  elseif phase == "run_frames" and run_state then
    local dt = f - run_state.start_frame
    for _, p in ipairs(run_state.inputs) do
      if p[2] == "reset" and dt == p[1] then
        -- A soft reset (the console's button): RAM is cleared by the game, SRAM kept.
        emu.reset()
      end
    end
    local inp = {}
    for _, p in ipairs(run_state.inputs) do
      if p[2] ~= "reset" and dt >= p[1] and dt < p[1] + (p[3] or 2) then
        inp[p[2]] = true
      end
    end
    emu.setInput(inp, 0)
  else
    emu.setInput({}, 0)
  end
end, emu.eventType.inputPolled)

emu.addEventCallback(function()
  f = f + 1
  if phase == "boot" then
    local cs = emu.read(%(cursor_addr)s, emu.memType.snesWorkRam) + emu.read(%(cursor_addr)s + 1, emu.memType.snesWorkRam) * 256
    local fl = emu.read(%(flags_addr)s, emu.memType.snesWorkRam)
    if cs == 0xFFFF then sawScene = true end
    if sawScene and cs == 0 and (fl & 0xF0) == 0 then
      if not idleSince then idleSince = f end
    else
      idleSince = nil
    end
    if idleSince and f == idleSince + 360 then
      want = "save_boot"
      print("BOOT idle at frame " .. idleSince)
    end
    if f > 40000 then
      print("BOOT never idle")
      emu.stop(1)
    end
    return
  end

  if phase == "jobs" and call_state then
    call_state.frames = call_state.frames + 1
    if call_state.frames >= call_state.max_frames then
      call_state.timed_out = true
      capture_post()
      report_call()
      abort_job(JOBS[job_idx].steps[step_idx].name or "call")
    end
  elseif phase == "run_frames" and run_state then
    local dt = f - run_state.start_frame
    for _, p in ipairs(run_state.inputs) do
      if p[2] == "reset" and dt == p[1] then
        -- A soft reset (the console's button): RAM is cleared by the game, SRAM kept.
        emu.reset()
      end
    end
    if vwf_dirty_frames > 0 then
      vwf_dirty_frames = vwf_dirty_frames - 1
      if vwf_dirty_frames == 0 then
        local job = JOBS[job_idx]
        if job then
          check_live_vwf_collisions(job, dt)
        end
      end
    end
    local done = (dt >= run_state.frames)
    if not done and run_state.until_wram then
      local u = run_state.until_wram
      local v = emu.read(u.addr, emu.memType.snesWorkRam)
      if u.word then
        v = v + emu.read(u.addr + 1, emu.memType.snesWorkRam) * 256
      end
      if (v & (u.mask or 0xFFFF)) == u.eq then
        done = true
      end
    end
    if done then
      run_state = nil
      phase = "run_frames_done"
      wait_since = f
    end
  end

  if wait_since and f - wait_since > STUCK_FRAMES then
    -- Never got back to rlMainLoopWaitForVBlank (a screen that loops on its own, or a hang).
    if phase == "run_frames_done" then
      abort_job(string.format("stuck_after_step_%%d", step_idx))
    else
      -- Between jobs: the next job's boot-state load was due at rlMainLoopWaitForVBlank.
      arm_recovery()
    end
  end
end, emu.eventType.endFrame)

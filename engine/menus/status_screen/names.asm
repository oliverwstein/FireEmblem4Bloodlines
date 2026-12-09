; The condition names (healthy, silence, sleep...) and the skills' names and
; descriptions. The status screen (see open.asm) shows them; the castle's lists read
; the condition names too (rlCastleDrawInfoLine).


    .section ConditionNamePointersSection

      .al
      .xl

      aConditionNamePointers ; 89/A76C

        ; Read by rlCastleDrawInfoLine (status names) followed by skill descriptions & names.

        .long aConditionHealthyText
        .long aConditionCuredText
        .long aConditionFreelancerText
        .long aConditionCaptiveText
        .long aConditionSilenceText
        .long aConditionSleepText
        .long aConditionBerserkText

      aConditionHealthyText ; 89/A781
        .enc "SJIS"
          .text strConditionHealthyText

      aConditionCuredText ; 89/A78D
        .enc "SJIS"
          .text strConditionCuredText

      aConditionFreelancerText ; 89/A797
        .enc "SJIS"
          .text strConditionFreelancerText

      aConditionCaptiveText ; 89/A7A3
        .enc "SJIS"
          .text strConditionCaptiveText

      aConditionSilenceText ; 89/A7AB
        .enc "SJIS"
          .text strConditionSilenceText

      aConditionSleepText ; 89/A7B5
        .enc "SJIS"
          .text strConditionSleepText

      aConditionBerserkText ; 89/A7BF
        .enc "SJIS"
          .text strConditionBerserkText

      aSkillDescriptionGreatShield ; 89/A7C9
        .enc "SJIS"
          .text strSkillDescriptionGreatShield

      aSkillDescriptionWrath ; 89/A7FF
        .enc "SJIS"
          .text strSkillDescriptionWrath

      aSkillDescriptionPursuit ; 89/A825
        .enc "SJIS"
          .text strSkillDescriptionPursuit

      aSkillDescriptionAdept ; 89/A85B
        .enc "SJIS"
          .text strSkillDescriptionAdept

      aSkillDescriptionSteal ; 89/A881
        .enc "SJIS"
          .text strSkillDescriptionSteal

      aSkillDescriptionDance ; 89/A8B1
        .enc "SJIS"
          .text strSkillDescriptionDance

      aSkillDescriptionCharm ; 89/A8ED
        .enc "SJIS"
          .text strSkillDescriptionCharm

      aSkillDescriptionNihil ; 89/A917
        .enc "SJIS"
          .text strSkillDescriptionNihil

      aSkillDescriptionMiracle ; 89/A937
        .enc "SJIS"
          .text strSkillDescriptionMiracle

      aSkillDescriptionCritical ; 89/A95F
        .enc "SJIS"
          .text strSkillDescriptionCritical

      aSkillDescriptionVantage ; 89/A995
        .enc "SJIS"
          .text strSkillDescriptionVantage

      aSkillDescriptionAccost ; 89/A9C5
        .enc "SJIS"
          .text strSkillDescriptionAccost

      aSkillDescriptionAstra ; 89/A9FB
        .enc "SJIS"
          .text strSkillDescriptionAstra

      aSkillDescriptionLuna ; 89/AA1D
        .enc "SJIS"
          .text strSkillDescriptionLuna

      aSkillDescriptionSol ; 89/AA41
        .enc "SJIS"
          .text strSkillDescriptionSol

      aSkillDescriptionRenewal ; 89/AA69
        .enc "SJIS"
          .text strSkillDescriptionRenewal

      aSkillDescriptionParagon ; 89/AA9F
        .enc "SJIS"
          .text strSkillDescriptionParagon

      aSkillDescriptionBargain ; 89/AAC3
        .enc "SJIS"
          .text strSkillDescriptionBargain

      aSkillNameGreatShield ; 89/AAFD
        .enc "SJIS"
          .text strSkillNameGreatShield

      aSkillNameWrath ; 89/AB0B
        .enc "SJIS"
          .text strSkillNameWrath

      aSkillNamePursuit ; 89/AB19
        .enc "SJIS"
          .text strSkillNamePursuit

      aSkillNameAdept ; 89/AB27
        .enc "SJIS"
          .text strSkillNameAdept

      aSkillNameSteal ; 89/AB35
        .enc "SJIS"
          .text strSkillNameSteal

      aSkillNameDance ; 89/AB43
        .enc "SJIS"
          .text strSkillNameDance

      aSkillNameCharm ; 89/AB51
        .enc "SJIS"
          .text strSkillNameCharm

      aSkillNameNihil ; 89/AB5F
        .enc "SJIS"
          .text strSkillNameNihil

      aSkillNameMiracle ; 89/AB6D
        .enc "SJIS"
          .text strSkillNameMiracle

      aSkillNameCritical ; 89/AB7B
        .enc "SJIS"
          .text strSkillNameCritical

      aSkillNameVantage ; 89/AB89
        .enc "SJIS"
          .text strSkillNameVantage

      aSkillNameAccost ; 89/AB97
        .enc "SJIS"
          .text strSkillNameAccost

      aSkillNameAstra ; 89/ABA5
        .enc "SJIS"
          .text strSkillNameAstra

      aSkillNameLuna ; 89/ABB3
        .enc "SJIS"
          .text strSkillNameLuna

      aSkillNameSol ; 89/ABC1
        .enc "SJIS"
          .text strSkillNameSol

      aSkillNameRenewal ; 89/ABCF
        .enc "SJIS"
          .text strSkillNameRenewal

      aSkillNameParagon ; 89/ABDD
        .enc "SJIS"
          .text strSkillNameParagon

      aSkillNameBargain ; 89/ABEB
        .enc "SJIS"
          .text strSkillNameBargain

        ; 89/ABF9

    .endsection ConditionNamePointersSection


    .section SkillDescriptionPointersSection

      .al
      .xl

      aSkillDescriptionPointers ; 89/ABF9

        ; A long pointer per skill, as rlCollectSelectedUnitIconSkills numbers them (0 for none). Read by
        ; rsStatusScreenDrawSkillDescription.

        .long 0
        .long 0
        .long aSkillDescriptionGreatShield
        .long aSkillDescriptionWrath
        .long aSkillDescriptionPursuit
        .long aSkillDescriptionAdept
        .long aSkillDescriptionSteal
        .long 0
        .long aSkillDescriptionDance
        .long 0
        .long 0
        .long 0
        .long aSkillDescriptionCharm
        .long 0
        .long aSkillDescriptionNihil
        .long aSkillDescriptionMiracle
        .long aSkillDescriptionCritical
        .long aSkillDescriptionVantage
        .long aSkillDescriptionAccost
        .long aSkillDescriptionAstra
        .long aSkillDescriptionLuna
        .long aSkillDescriptionSol
        .long 0
        .long 0
        .long aSkillDescriptionRenewal
        .long aSkillDescriptionParagon
        .long 0
        .long 0
        .long aSkillDescriptionBargain
        .long 0
        .long 0

        ; 89/AC56

    .endsection SkillDescriptionPointersSection

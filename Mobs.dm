mob
	appearance_flags = LONG_GLIDE | KEEP_TOGETHER
	SelfDense = 1
	runlevel = 1
	Combative
		verb
			DecreaseHP()
				src:DecHealth(usr,200)

			UpRunSpeed()
				var/mob/Combative/Player/P = src

				if(P.runlevel == 11)
					return
				else
					runlevel++
					P << "Speed: [runlevel]"
					var/obj/STAT_DISPLAY/O = P.CharacterInfo["MovementSpeed"]
					O.Update("<font align = left>    Move Level:   <font align = center><font color = #6699CC>[P.runlevel]/20")

			Spin()
				for(var/i = 8*input("How many spins?") as num, i > 0, i--)
					src.dir = turn(src.dir, -45)
					sleep(TICK)

		proc
			IFRUN(mob/Combative/M)
				if(M.Running==TRUE)
					M.Run()
				else
					M.icon_state = ""
					M.step_size = 4

		var
			tmp
				CanRegenHealth = TRUE
				CanRegenChakra = TRUE
				CanRegenStamina = TRUE
		Player
			var
				tmp
					list/HUD = list()
					VisibleHUDs = FALSE
					obj/HUD/BARS/HEALTHBAR/HBar
					obj/HUD/BARS/HEALTHBAR/MBar
					obj/HUD/BARS/HEALTHBAR/SBar
					obj/HUD/BARS/HEALTHBAR/EBar

			proc
				BuildHUD()
					HUD = list(new/obj/HUD/BARS/BACKGROUND(src.client,1,18,1,null),
						new/obj/HUD/BARS/HEALTHBAR(src.client,1,18,1,src),
						new/obj/HUD/BARS/MANABAR(src.client,1,18,1,src),
						new/obj/HUD/BARS/STAMINABAR(src.client,1,18,1,src),
						new/obj/HUD/BARS/EXPBAR(src.client,1,18,1,src),
						new/obj/HUD/HOTSLOT_BAR(src.client,1,6,1,src),
						new/obj/HUD/SKILLCARDS/SKILLCARD(src.client,1,1,16),
						new/obj/HUD/SKILLCARDS/NUMBERS(src.client,1,1,16),
						new/obj/HUD/CHATBOX/BOX(src.client,"22:-1","1:1",1,null),
						new/obj/HUD/CHATBOX/CHATBOX_ICONS/VIEW(src.client,22,"6:-9",0,null),
						new/obj/HUD/CHATBOX/CHATBOX_ICONS/WORLD(src.client,23,"6:-9",0,null),
					//	new/obj/HUD/CHATBOX/CHATBOX_ICONS/PARTY(src.client,24,6,1,null),
					//	new/obj/HUD/CHATBOX/CHATBOX_ICONS/GUILD(src.client,25,6,1,null),
						new/obj/HUD/BAR(src.client,1,1,1),
						new/obj/HUD/MENUS/CHARACTER_INFO(src.client,"1",1,1,null),
						new/obj/HUD/MENUS/INVENTORY(src.client,"3",1,1,null),
						new/obj/HUD/MENUS/QUESTS(src.client,"5",1,1,null),
						new/obj/HUD/MENUS/SKILLS(src.client,"7",1,1,null),
						new/obj/HUD/MENUS/SOCIAL(src.client,"9",1,1,null),
						new/obj/HUD/MENUS/SETTINGS(src.client,"11",1,1,null),
						new/obj/HUD/WEAPON_SWITCH/BLANK(src.client, 1,2,3, null),
						new/obj/HUD/WEAPON_SWITCH/POINTER(src.client, 1,2,4, null))
					VisibleHUDs = TRUE
					for(var/obj/HUD/BARS/O in src.client.screen)
						O.Update(src)

				ToggleHUD()
					if(VisibleHUDs)
						client.screen -= HUD
						VisibleHUDs = FALSE
					else
						VisibleHUDs = TRUE
						client.screen += HUD
						for(var/obj/HUD/BARS/O in client.screen)
							O.Update(src)

				LevelUpCheck()
					var/O = src.Level.ReqExp-1
					if(src.Level.Exp >= O)
						LevelUp(src)

				LevelUp()
					if(src.Level.Level <= 199)
						var/req = round(src.Level.ReqExp+round(src.Level.ReqExp/(src.Level.Level+1),1),1)
						src.Level.Level ++
						src.Level.ReqExp = req
						src.Level.Exp = 0
						src.statpoints += 6

						var/obj/STAT_DISPLAY/L = src.CharacterInfo["Level"]
						L.Update("<font align = center>    Level:    <font color = #6699CC>[src.Level.Level]    <font color = #99CCFF>([src.Level.Exp]/[src.Level.ReqExp])")
						var/obj/STAT_DISPLAY/S = src.CharacterInfo["StatPoints"]
						S.Update("<font align = center>Total Stat Points:    <font color = #6699CC>[src.statpoints]")
						IncreaseMaxHealth(src, 0.025)
						src.Health.Regen += src.Health.Regen*0.025
						var/obj/STAT_DISPLAY/H = src.CharacterInfo["Health"]
						H.Update("<font align = left>    Health:    <font align = center><font color = #6699CC>[src.Health.Value]/[src.Health.Max] <font color = #99CCFF>([round(src.Health.Regen+src.Health.RegenBonus)])")
						IncreaseMaxChakra(src, 0.025)
						src.Chakra.Regen += src.Chakra.Regen*0.025
						var/obj/STAT_DISPLAY/M = src.CharacterInfo["Chakra"]
						M.Update("<font align = left>    Chakra:    <font align = center><font color = #6699CC>[src.Chakra.Value]/[src.Chakra.Max] <font color = #99CCFF>([round(src.Chakra.Regen+src.Chakra.RegenBonus)])")
						IncreaseMaxStamina(src, 0.025)
						src.Stamina.Regen += src.Stamina.Regen*0.025
						var/obj/STAT_DISPLAY/ST = src.CharacterInfo["Stamina"]
						ST.Update("<font align = left>    Stamina:    <font align = center><font color = #6699CC>[src.Stamina.Value]/[src.Stamina.Max] <font color = #99CCFF>([round(src.Stamina.Regen+src.Stamina.RegenBonus)])")

						src << "<center>You have leveled up! (level [src.Level.Level])<br>You have gained 6 stat points. ([src.statpoints])</center>"

				LevelStat(Stat, Value)
					for(var/Stat/S in src.Stats)
						if(S.Name == "[Stat]")
							S.Level += Value
							var/obj/STAT_DISPLAY/O = src.CharacterInfo["[Stat]"]
							O.Update("<font align = left>    [Stat]:    <font align = center><font color = #6699CC>[S.Level] <font color = #99CCFF>(+[S.Bonus])")


				StatUp(Stat, N)
					if(N)
						src.statpoints --
						var/obj/STAT_DISPLAY/S = src.CharacterInfo["StatPoints"]
						S.Update("<font align = center>Total Stat Points:    <font color = #6699CC>[src.statpoints]")
						if(!src.SPBank)
							src.SPBank = list()
					for(var/Stat/S in src.Stats)
						if(S.Name == "[Stat]")
							src.SPBank["[Stat]"] ++
							S.Value ++
							var/obj/STAT_DISPLAY/O = src.CharacterInfo["[Stat]"]
							O.Update("<font align = left>    [Stat]:    <font align = center><font color = #6699CC>[S.Level + S.Value] <font color = #99CCFF>(+[S.Bonus])")

				StatLower(Stat)
					if(Stat && src.SPBank)
						for(var/Stat/S in src.Stats)
							if(S.Name == "[Stat]")
								if(src.SPBank["[Stat]"])
									src.SPBank["[Stat]"] --
									S.Value --
									src.statpoints ++
									var/obj/STAT_DISPLAY/O = src.CharacterInfo["StatPoints"]
									O.Update("<font align = center>Total Stat Points:    <font color = #6699CC>[src.statpoints]")
									O = src.CharacterInfo["[Stat]"]
									O.Update("<font align = left>    [Stat]:    <font align = center><font color = #6699CC>[S.Level + S.Value] <font color = #99CCFF>(+[S.Bonus])")
									if(!src.SPBank["[Stat]"])
										src.SPBank -= src.SPBank["[Stat]"]
									if(!src.SPBank.len)
										src.SPBank = null

				IncreaseMaxHealth(mob/Combative/target, percent)
					if(target)
						var/p = round(target.Health.Max*percent)
						target.Health.Max += p
						target << "<center>Your Max Health has increased by [p]! ([target.Health.Max])<center>"
					else return

				IncreaseMaxChakra(mob/Combative/target, percent)
					if(target)
						var/p = round(target.Chakra.Max*percent)
						target << "<center>Your Max Chakra has increased by [p]! ([target.Chakra.Max])<center>"
						target.Chakra.Max += p

				IncreaseMaxStamina(mob/Combative/target, percent)
					if(target)
						var/p = round(target.Stamina.Max*percent)
						target << "<center>Your Max Stamina has increased by [p]! ([target.Stamina.Max])<center>"
						target.Stamina.Max += p

				DecHealth(mob/Combative/target, amount)
					if(target)
						target.incombat = 1
						target.Health.Value = max(target.Health.Value - amount, 0)
						HBar.Update(target)
						var/obj/STAT_DISPLAY/H = src.CharacterInfo["Health"]
						H.Update("<font align = left>    Health:    <font align = center><font color = #6699CC>[src.Health.Value]/[src.Health.Max] <font color = #99CCFF>([round(src.Health.Regen+src.Health.RegenBonus)])")
						spawn(40)
							target.incombat = 0

				DecChakra(mob/Combative/target, amount)
					if(target)
						target.incombat = 1
						target.Chakra.Value = max(target.Chakra.Value - amount, 0)
						MBar.Update(target)
						var/obj/STAT_DISPLAY/M = src.CharacterInfo["Chakra"]
						M.Update("<font align = left>    Chakra:    <font align = center><font color = #6699CC>[src.Chakra.Value]/[src.Chakra.Max] <font color = #99CCFF>([round(src.Chakra.Regen+src.Chakra.RegenBonus)])")
						spawn(40)
							target.incombat = 0

				DecStam(mob/Combative/target, amount)
					if(target)
						target.incombat = 1
						target.Stamina.Value = max(target.Stamina.Value - amount, 0)
						SBar.Update(target)
						var/obj/STAT_DISPLAY/ST = src.CharacterInfo["Stamina"]
						ST.Update("<font align = left>    Stamina:    <font align = center><font color = #6699CC>[src.Stamina.Value]/[src.Stamina.Max] <font color = #99CCFF>([round(src.Stamina.Regen+src.Stamina.RegenBonus)])")
						spawn(40)
							target.incombat = 0

				Health_Regen()
					set waitfor = 0
					if(src)
						Start
						if(src.incombat)
							spawn(10)
								goto Start
						else
							if(src.Health.Value <= src.Health.Max-1&&!src.incombat&&!src.Running)
								src.Health.Value += round(src.Health.Regen,1)
								HBar.Update(src)
								var/obj/STAT_DISPLAY/H = src.CharacterInfo["Health"]
								H.Update("<font align = left>    Health:    <font align = center><font color = #6699CC>[src.Health.Value]/[src.Health.Max] <font color = #99CCFF>([round(src.Health.Regen+src.Health.RegenBonus)])")
								if(src.Health.Value >= src.Health.Max)
									src.Health.Value = src.Health.Max
									HBar.Update(src)
									H.Update("<font align = left>    Health:    <font align = center><font color = #6699CC>[src.Health.Value]/[src.Health.Max] <font color = #99CCFF>([round(src.Health.Regen+src.Health.RegenBonus)])")
								spawn(30)
									if(src)
										Health_Regen(src)
							else
								spawn(10)	Health_Regen(src)
				Chakra_Regen()
					set waitfor = 0
					if(src)
						Start
						if(src.incombat)
							spawn(10)
								goto Start
						else
							if(src.Chakra.Value <= src.Chakra.Max-1&&!src.incombat&&!src.Running)
								src.Chakra.Value += round(src.Chakra.Regen,1)
								MBar.Update(src)
								var/obj/STAT_DISPLAY/M = src.CharacterInfo["Chakra"]
								M.Update("<font align = left>    Chakra:    <font align = center><font color = #6699CC>[src.Chakra.Value]/[src.Chakra.Max] <font color = #99CCFF>([round(src.Chakra.Regen+src.Chakra.RegenBonus)])")
								if(src.Chakra.Value >= src.Chakra.Max)
									src.Chakra.Value = src.Chakra.Max
									MBar.Update(src)
									M.Update("<font align = left>    Chakra:    <font align = center><font color = #6699CC>[src.Chakra.Value]/[src.Chakra.Max] <font color = #99CCFF>([round(src.Chakra.Regen+src.Chakra.RegenBonus)])")
								spawn(30)
									if(src)
										Chakra_Regen(src)
							else
								spawn(10)	Chakra_Regen(src)
				Stamina_Regen()
					set waitfor = 0
					if(src)
						Start
						if(src.incombat)
							spawn(10)
								goto Start
						else
							if(src.Stamina.Value <= src.Stamina.Max-1&&!src.incombat&&!src.Running)
								src.Stamina.Value += round(src.Stamina.Regen,1)
								SBar.Update(src)
								var/obj/STAT_DISPLAY/ST = src.CharacterInfo["Stamina"]
								ST.Update("<font align = left>    Stamina:    <font align = center><font color = #6699CC>[src.Stamina.Value]/[src.Stamina.Max] <font color = #99CCFF>([round(src.Stamina.Regen+src.Stamina.RegenBonus)])")
								if(src.Stamina.Value >= src.Stamina.Max)
									src.Stamina.Value = src.Stamina.Max
									SBar.Update(src)
									ST.Update("<font align = left>    Stamina:    <font align = center><font color = #6699CC>[src.Stamina.Value]/[src.Stamina.Max] <font color = #99CCFF>([round(src.Stamina.Regen+src.Stamina.RegenBonus)])")
								spawn(30)
									if(src)
										Stamina_Regen(src)
							else
								spawn(10)	Stamina_Regen(src)
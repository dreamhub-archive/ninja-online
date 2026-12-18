/*
Notes:
*/
mob
	Combative
		NPC
			Guard_Dummy
				var/Health.Value = 1000
				name = "Guard Dummy"
				icon = 'M_White.dmi'
				New()
					..()
					src.underlays += 'Shadow.dmi'
					src.Busy += "Block"
					src.icon_state = "guard"

			Test_Dummy
				name = "Test Dummy"
				icon = 'M_White.dmi'
				New()
					..()
					src.underlays += 'Shadow.dmi'
					Durability.Level = 30
					Level.Level = 1
					Health.Value = 10000000
					Health.Max = 10000000
		var
			tmp
				list/Busy = list()
				RegenTick
				Guarding = FALSE
				Attacking = FALSE
			GuardStrength = 30
			GuardStrengthMax = 30

		verb
			PrimaryAttack()
				set hidden = 1
				if(src.Attacking == FALSE)
					src.Attack()
			MaxStr()
				set hidden = 1
				src.Strength.Level = 600
		proc
			Attack()
				var
					damage
					mob/Combative/M = src
					punch = pick("punch 1", "punch 2")
					critchance = round((M.Critical.Level*10)*0.75,1)
					delay = 6-M.Swift.Level

				if(M.Busy.Find("Dead")||M.slowed == 2)
					return 0

				flick("[punch]",M)

				M.Attacking = TRUE

				for(var/mob/Combative/target in bounds(M,24))
					if(target!=M)
						if(target.Busy.Find("Dead"))
							return 0

						if(get_dir(M,target) == M.dir)
							if(prob(critchance))
								new /obj/FX/CRIT_HIT(target)

								damage = (M.Strength.Level + M.GetStatBonus("Strength")) + rand(0,6)
								damage = damage / ((target.Durability.Level + target.GetStatBonus("Durability"))*0.4)
								damage = damage + ((M.Strength.Level + M.GetStatBonus("Strength"))*0.3)
								damage = damage*1.3
								damage = round(damage, 1)
								if(damage <= 1)
									damage = 1

								if(target.protected)
									damage = (damage*target.protected)

								target.ModHealth(damage, M, "CC0000", 0)
							else
								new /obj/FX/HIT(target)

								damage = (M.Strength.Level + M.GetStatBonus("Strength")) + rand(0,6)
								damage = damage / ((target.Durability.Level + target.GetStatBonus("Durability"))*0.4)
								damage = damage + ((M.Strength.Level + M.GetStatBonus("Strength"))*0.3)
								damage = round(damage, 1)
								if(damage <= 1)
									damage = 1

								if(target.protected)
									damage = (damage*target.protected)

								target.ModHealth(damage, M, "FFFFFF", 0)
				spawn(delay)
					M.Attacking = FALSE

			/*
			ModHealth Arguments:
				Amount = Damage being dealt or healed
				Attacker = Mob dealing damage
				ColorType = Determined by main attribute of damage (NinBlue, TaiGreen, GenPurple, or HealLightBlue)
				Heal = Whether or not Amount is added or removed from src's health
			*/
			ModHealth(var/Amount = 0, var/mob/Combative/Attacker, var/ColorType, var/Heal = 0)
				if(src.Busy.Find("Dead"))
					return 0

				var/damage = ceil(Amount)
				if(Heal)
					if(src.Health.Value < src.Health.Max)
						src.Health.Value = min(src.Health.Value + damage, src.Health.Max + src.Health.Bonus)
					else
						damage = 0
				else
					if(src.bodyreplacing == TRUE)
						Replacement(src)

					if(src.Busy.Find("Block")&&src.GuardStrength)
						damage = round(damage/3)
						src.GuardStrength -= damage
						src.Health.Value = max(src.Health.Value - damage, 0)
						flick("guard-hit",src)
						if(ColorType)
							new /obj/FX/COMBAT_DAMAGE(src, src.loc, damage, "[ColorType]")
						if(src.GuardStrength <= 1)
							src.GuardStrength = 0
						if(src.GuardStrength == 0)
							Guard_Break(src)
						return 0

					if(damage > src.Health.Value)
						damage = src.Health.Value
					src.Health.Value = max(src.Health.Value - damage, 0)

				if(src.Health.Value < src.Health.Max && !global.RegenList.Find(src))
					global.RegenList += src
					src.RegenTick = world.timeofday + 30
					if(global.RegenList.len == 1)
						spawn()
							Regeneration()

				if(src.client)
					var/mob/Combative/Player/P = src
					P.HBar.Update(P)
					var/obj/STAT_DISPLAY/H = P.CharacterInfo["Health"]
					H.Update("<font align = left>    Health:    <font align = center><font color = #6699CC>[P.Health.Value]/[P.Health.Max] <font color = #99CCFF>([round(P.Health.Regen+P.Health.RegenBonus)])")
				if(ColorType)
					new /obj/FX/COMBAT_DAMAGE(src, src.loc, damage, "[ColorType]")
				spawn()
					src.DeathCheck(Attacker)

			/*
			ModMana Arguments:
				Amount = Mana being drained or restored
				Caster = Mob causing Mana change
				Restore = Whether or not Amount is added or removed from src's Mana
				IsCost = Whether or not this proc call was caused by a jutsu activation from src
			*/
			ModChakra(var/Amount = 0, var/mob/Combative/Caster, var/Restore = 0, var/IsCost = 0)
				if(src.Busy.Find("Dead"))
					return 0
				var/Chakra = ceil(Amount)
				if(Chakra > src.Chakra.Value)
					if(IsCost)
						return 0
				if(Restore)
					src.Chakra.Value = min(src.Chakra.Value + Chakra, src.Chakra.Max + src.Chakra.Bonus)
				else
					src.Chakra.Value = max(src.Chakra.Value - Chakra, 0)
				if(src.client && src.Chakra.Value < src.Chakra.Max && !global.RegenList.Find(src))
					global.RegenList += src
					src.RegenTick = world.timeofday + 30
					if(global.RegenList.len == 1)
						spawn()
							Regeneration()
				if(src.client)
					var/mob/Combative/Player/P = src
					P.MBar.Update(P)
					var/obj/STAT_DISPLAY/H = P.CharacterInfo["Chakra"]
					H.Update("<font align = left>    Chakra:    <font align = center><font color = #6699CC>[P.Chakra.Value]/[P.Chakra.Max] <font color = #99CCFF>([round(P.Chakra.Regen+P.Chakra.RegenBonus)])")
				return 1

			ModStamina(var/Amount = 0, var/mob/Combative/Reason, var/Restore = 0, var/IsCost = 0)
				if(src.Busy.Find("Dead"))
					return 0
				var/Stamina = ceil(Amount)
				if(Stamina > src.Stamina.Value)
					if(IsCost)
						return 0
				if(Restore)
					src.Stamina.Value = min(src.Stamina.Value + Stamina, src.Stamina.Max + src.Stamina.Bonus)
				else
					src.Stamina.Value = max(src.Stamina.Value - Stamina, 0)
				if(src.client && src.Stamina.Value < src.Stamina.Max && !global.RegenList.Find(src))
					global.RegenList += src
					src.RegenTick = world.timeofday + 30
					if(global.RegenList.len == 1)
						spawn()
							Regeneration()
				if(src.client)
					var/mob/Combative/Player/P = src
					P.SBar.Update(P)
					var/obj/STAT_DISPLAY/H = P.CharacterInfo["Stamina"]
					H.Update("<font align = left>    Stamina:    <font align = center><font color = #6699CC>[P.Stamina.Value]/[P.Stamina.Max] <font color = #99CCFF>([round(P.Stamina.Regen+P.Stamina.RegenBonus)])")
				return 1

			GetStatBonus(var/Stat)
				for(var/Stat/S in src.Stats)
					if(S.Name == Stat)
						Stat = S.Level + S.Bonus
						break
				return Stat

			DeathCheck(var/mob/Combative/Attacker)
				if(src.Health.Value <= 0)
					src.loc = locate(75,75,1)
					src.slowed = 0
					world << "<b><font color = red>[src.name] has been killed by [Attacker.name].</b>"
					src.Health.Value = src.Health.Max

			Block(object,state as num)
				var/mob/Combative/Player/M = src

				if(M.InfoOpen == TRUE)
					return
				if(state)
					if(src.slowed!=2)
						var/d = get_dir(src,object)

						src.Guarding = TRUE
						src.dir = d
						src.Busy += "Block"
						src.icon_state = "guard"
					else return
				else
					src.Busy -= "Block"
					src.Guarding = FALSE
					src.icon_state = ""

			Guard_Break()
				if(!src.GuardStrength)
					src.Guarding = FALSE
					src.Busy -= "Block"
					src.slowed = 2
					src.icon_state = "guard-break"
					spawn(20)
						src.icon_state = ""
						src.slowed = 0
						src.GuardStrength = src.GuardStrengthMax

			JutsuCheck(object,location,state as num)
				var/mob/Combative/Player/M = src
				var/d = get_dir(M,object)

				if(istype(object,/obj/HUD)||istype(object,/mob/QUEST)||istype(object,/obj/GUI)||M.InfoOpen == TRUE||state)
					return

				if(istype(object,/turf/DARK))
					return

				if(!M.skillselected)
					M.dir = d
					return M.PrimaryAttack()
				else
					var/obj/GUI/JUTSU/jutsu = M.skillselected
					jutsu.Use(jutsu, M, object, location)

client
	MouseDown(object,location,control,params)
		..()

		var/list/p = params2list(params)
		if(p["left"])
			mob:JutsuCheck(object,location,1)
		if(p["right"])
			mob:Block(object,1)

	MouseUp(object,location,control,params)
		..()
		var/list/p = params2list(params)
		if(p["left"])
			mob:JutsuCheck(object,location,0)
		if(p["right"])
			mob:Block(object,0)

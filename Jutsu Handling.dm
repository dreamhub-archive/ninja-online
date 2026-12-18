/*
Bug Report:

*/
obj
	marker
		var
			oowner
		New(mob/Combative/M,location)
			..()
			oowner = M
			var/image/I = image('Selected.dmi',src)
			M << I
			loc = location
	GUI
		JUTSU
			layer = MOB_LAYER+250
			icon = 'GUIs.dmi'
			var
				client/client
				jtype
				rank
				level
				uses
				description = ""
				healthcost
				chakracost
				staminacost
				ninknowledgegain
				ninmasterygain
				genknowledgegain
				genmasterygain
				taiknowledgegain
				taimasterygain
				handsealtime
				deactivatable = 0
				cooldown
				oncooldown
				Held
				tmp
					timer = 0
					jselected = FALSE
					selected = FALSE
				chargable = FALSE

			Click()
				..()
				var/mob/Combative/Player/M = usr

				if(M.JutsuOpen)
					if(jselected == FALSE)
						M.jname = src.name
						var/fcolor
						switch(jtype)
							if("Ninjutsu")
								fcolor = "#3399CC"
							if("Genjutsu")
								fcolor = "#FF33FF"
							if("Taijutsu")
								fcolor = "#33FF33"
						var/obj/DESCRIPTIONTEXT/N = M.JutsuBox["Name"]
						N.Update("<font align = top><font align = left>Name:	<font color = [fcolor]><b>[src.name]")
						M.jdesc = src.description
						var/obj/DESCRIPTIONTEXT/D = M.JutsuBox["Description"]
						D.Update("<font align = top><font align = left>Description:	<font color = [fcolor]><b>[src.description]")
						CheckMastery(src, M)
						for(var/obj/GUI/JUTSU/J in M.Skills)
							if(J.jselected == TRUE)
								J.jselected = FALSE
						jselected = TRUE
					else
						M.jname = ""
						M.jdesc = ""
						var/obj/DESCRIPTIONTEXT/N = M.JutsuBox["Name"]
						N.Update("<font align = top><font align = left>Name:	[M.jname]")
						var/obj/DESCRIPTIONTEXT/D = M.JutsuBox["Description"]
						D.Update("<font align = top><font align = left>Description:	[M.jdesc]")
						var/obj/DESCRIPTIONTEXT/MAS = M.JutsuBox["Mastery"]
						MAS.Update("<font align = top><font align = left>Mastery: ")
						jselected = FALSE
			New()
				..()
				level = 1

			MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
				..()
				var/mob/Combative/Player/P = usr
				if(istype(over_object, /obj/HUD/SKILLCARDS/SKILLCARD))
					var/obj/HUD/SKILLCARDS/SKILLCARD/O = over_object
					for(var/obj/HUD/SKILLCARDS/SKILLCARD/H in P.Interface)
						if(H.Holding == src)
							H.Holding = null
							H.overlays -= src
							H.alpha = 175
					O.Holding = src
					src.Held = O.number
					O.overlays += src
					O.alpha = 255
			proc
				Select(obj/GUI/JUTSU/J, mob/Combative/Player/M)
					if(M.skillselected)
						if(M.skillselected == J)
							var/obj/GUI/JUTSU/jutsu = M.skillselected
							for(var/obj/HUD/SKILLCARDS/SKILLCARD/S in M.client.screen)
								if(S.Holding == jutsu)
									S.overlays -= image('Selected.dmi', layer = MOB_LAYER + 300)
									M.skillselected = null
									return
						var/obj/GUI/JUTSU/jutsu = M.skillselected
						for(var/obj/HUD/SKILLCARDS/SKILLCARD/S in M.client.screen)
							if(S.Holding == jutsu)
								S.overlays -= image('Selected.dmi', layer = MOB_LAYER + 300)
								M.skillselected = null
					M.skillselected += J
					for(var/obj/HUD/SKILLCARDS/SKILLCARD/S in M.client.screen)
						if(S.Holding == J)
							S.overlays += image('Selected.dmi', layer = MOB_LAYER + 300)

				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					..()
					spawn(2)
						Select(J, M)

				Handseals(obj/GUI/JUTSU/J, mob/Combative/M,object,location)
					for(J.timer = 1, J.timer+=1)
						M.icon_state = "handseals"
						M.Run()
						if(J.timer == J.handsealtime)
							if(!M.canmove)
								M.canmove = 1
							J.timer = null
							return Activate(J, M, object, location)
						M.canusejutsu = 0
						sleep(1)

				Use(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					if(!M.canusejutsu)
						return
					if(istype(object,/obj/HUD)||istype(object,/obj/GUI))
						return
					if(J.oncooldown == TRUE)
						var/n = (J.cooldown/10)-J.timer
						M << "[J.name] is on cooldown. ([n] seconds remaining.)"
						return
					if(J.healthcost&&J.healthcost >= M.Health.Value)
						M << "You do not have enough Health to use [J.name]. ([M.Health.Value]/[J.healthcost])"
						return
					if(J.chakracost&&J.chakracost >= M.Chakra.Value)
						M << "You do not have enough Chakra to use [J.name]. ([M.Chakra.Value]/[J.chakracost])"
						return
					if(J.staminacost&&J.staminacost >= M.Stamina.Value)
						M << "You do not have enough Stamina to use [J.name]. ([M.Stamina.Value]/[J.staminacost])"
						return
					if(J.healthcost)
						M.ModHealth(J.healthcost, M, null, 0)
					if(J.chakracost)
						M.ModChakra(J.chakracost, M, 0, 1)
					if(J.staminacost)
						M.ModStamina(J.staminacost, M, 0, 1)
					J.uses ++
					var/g = get_dir(M,location)
					M.dir = g
					if(J.handsealtime)
						Handseals(J, M, object, location)
					else
						Activate(J, M, object, location)

				Cooldown(obj/GUI/JUTSU/J)
					J.oncooldown = TRUE
					J.overlays += image('BlankSkill.dmi', "cooldown")
					for(J.timer = 1, J.timer+=1)
						if(J.timer >= J.cooldown/10)
							J.oncooldown = FALSE
							J.timer = 0
							J.overlays -= image('BlankSkill.dmi', "cooldown")
							return
						sleep(10)

				CheckMastery(obj/GUI/JUTSU/J, mob/Combative/Player/M)
					var/fcolor
					switch(jtype)
						if("Ninjutsu")
							fcolor = "#3399CC"
						if("Genjutsu")
							fcolor = "#FF33FF"
						if("Taijutsu")
							fcolor = "#33FF33"
					if(J.level == 1)
						var/obj/DESCRIPTIONTEXT/D = M.JutsuBox["Mastery"]
						D.Update("<font align = top><font align = left>Mastery:	You barely know how to use <font color = [fcolor]><b>[J.name]</b></font>.")
					if(J.level == 2)
						var/obj/DESCRIPTIONTEXT/D = M.JutsuBox["Mastery"]
						D.Update("<font align = top><font align = left>Mastery:	You are getting the hang of <font color = [fcolor]><b>[J.name]</b></font>.")
					if(J.level == 3)
						var/obj/DESCRIPTIONTEXT/D = M.JutsuBox["Mastery"]
						D.Update("<font align = top><font align = left>Mastery:	You are getting better at using <font color = [fcolor]><b>[J.name]</b></font>.")
					if(J.level == 4)
						var/obj/DESCRIPTIONTEXT/D = M.JutsuBox["Mastery"]
						D.Update("<font align = top><font align = left>Mastery:	You can almost use <font color = [fcolor]><b>[J.name]</b></font> perfectly.")
					if(J.level == 5)
						var/obj/DESCRIPTIONTEXT/D = M.JutsuBox["Mastery"]
						D.Update("<font align = top><font align = left>Mastery:	You have mastered <font color = [fcolor]><b>[J.name]</b></font>.")
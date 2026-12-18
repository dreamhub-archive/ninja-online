//	Jutsus and Skills
//		leveling jutsu will make their costs, drains and cooldowns lower and will also allow some jutsu to get stronger and take on different forms and in some cases unlock more jutsu.
obj
	GUI
		JUTSU
			//	GENJUTSU


			//	NINJUTSU
			TRANSFORMATION_TECHNIQUE
				name = "Transformation Technique"
				icon_state = "Transformation Technique"
				description = "Typically used to change into people other than oneself, but one also has the ability to change into animals, plants, and other inanimate objects."
				jtype = "Ninjutsu"
				rank = "E"
				chakracost = 50
				handsealtime = 20
				ninknowledgegain = 0.2
				ninmasterygain = 0.15
				cooldown = 30
			//	Activate then click on a player, animal or certain other objects, player will transform into whatever clicked, once off cooldown, use again on self to return back to normal.
				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					..()
					M.canusejutsu = 0
					M << "Please click a Player, Animal or Plant you wish to transform into."
					M.cantransform = TRUE

			BODY_FLICKER_TECHNIQUE
				name = "Teleport"
				icon_state = "Body Flicker Technique"
				description = "Click somewhere on the map to teleport to it."
				jtype = "Ninjutsu"
				rank = "E"
				chakracost = 35
				handsealtime = 20
				ninknowledgegain = 0.10
				ninmasterygain = 0.01
				cooldown = 10
			//	Click somewhere on the map to teleport to it.
				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					..()
					M.canusejutsu = 0
					M.icon_state = "shadow-dash"
					spawn(2)
						M.loc = location
						spawn(2)
							M.IFRUN(M)
					M.canusejutsu = 1
					Cooldown(J)

			BODY_REPLACEMENT_JUTSU
				name = "Body Replacement Jutsu"
				icon_state = "Body Replacement Jutsu"
				description = "With this technique, users replace their own body with some other object, generally with a block of wood, the moment an attack lands."
				jtype = "Ninjutsu"
				rank = "E"
//				description = ""
				chakracost = 70
				handsealtime = 30
				ninknowledgegain = 0.25
				ninmasterygain = 0.05
				cooldown = 60
			//	Click somewhere on the map to leave a substitute marker, if attacked within the next 15 seconds the user will teleport to the location.
				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					..()
					M.canusejutsu = 0
					M.bodyreplacing = TRUE
					var/obj/marker/marker = new(M,location)
					M << "<b>Your marker has been set, if you are hit within the next 10 seconds you will escape to the marker without taking the damage.</b>"
					spawn(100)
						if(marker)
							M.bodyreplacing = FALSE
							M << "Body Replacement has timed out"
							del(marker)
					M.canusejutsu = 1
					Cooldown(J)

			CLONE_JUTSU
				name = "Clone Jutsu"
				icon_state = "Clone Jutsu"
				description = "A Ninjutsu that creates an intangible copy of one's own body, without any substance."
				jtype = "Ninjutsu"
				rank = "E"
//				description = ""
				chakracost = 65
				handsealtime = 35
				genknowledgegain = 0.15
				genmasterygain = 0.25
				cooldown = 50
			//	Creates a useless clone in the direction of where the user click.
				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object,location)
					..()
					M.canusejutsu = 0
					view() << "<b>[M.name]: Clone Jutsu!</b>"
					var/g = get_dir(M,location)
					if(g == NORTH)
						var/obj/FX/SMOKE_POOF/S = new()
						S.loc = M.loc
						S.step_x = M.step_x
						S.step_y = M.step_y+32
						spawn(2)
							var/obj/FX/CLONE/C = new(M)
							C.loc = S.loc
							C.step_x = S.step_x
							C.step_y = S.step_y
					if(g == SOUTH)
						var/obj/FX/SMOKE_POOF/S = new()
						S.loc = M.loc
						S.step_x = M.step_x
						S.step_y = M.step_y-32
						spawn(2)
							var/obj/FX/CLONE/C = new(M)
							C.loc = S.loc
							C.step_x = S.step_x
							C.step_y = S.step_y
					if(g == EAST)
						var/obj/FX/SMOKE_POOF/S = new()
						S.loc = M.loc
						S.step_x = M.step_x+32
						S.step_y = M.step_y
						spawn(2)
							var/obj/FX/CLONE/C = new(M)
							C.loc = S.loc
							C.step_x = S.step_x
							C.step_y = S.step_y
					if(g == WEST)
						var/obj/FX/SMOKE_POOF/S = new()
						S.loc = M.loc
						S.step_x = M.step_x-32
						S.step_y = M.step_y
						spawn(2)
							var/obj/FX/CLONE/C = new(M)
							C.loc = S.loc
							C.step_x = S.step_x
							C.step_y = S.step_y
					if(g == SOUTHWEST)
						var/obj/FX/SMOKE_POOF/S = new()
						S.loc = M.loc
						S.step_x = M.step_x-32
						S.step_y = M.step_y-32
						spawn(2)
							var/obj/FX/CLONE/C = new(M)
							C.loc = S.loc
							C.step_x = S.step_x
							C.step_y = S.step_y
					if(g == SOUTHEAST)
						var/obj/FX/SMOKE_POOF/S = new()
						S.loc = M.loc
						S.step_x = M.step_x+32
						S.step_y = M.step_y-32
						spawn(2)
							var/obj/FX/CLONE/C = new(M)
							C.loc = S.loc
							C.step_x = S.step_x
							C.step_y = S.step_y
					if(g == NORTHEAST)
						var/obj/FX/SMOKE_POOF/S = new()
						S.loc = M.loc
						S.step_x = M.step_x+32
						S.step_y = M.step_y+32
						spawn(2)
							var/obj/FX/CLONE/C = new(M)
							C.loc = S.loc
							C.step_x = S.step_x
							C.step_y = S.step_y
					if(g == NORTHWEST)
						var/obj/FX/SMOKE_POOF/S = new()
						S.loc = M.loc
						S.step_x = M.step_x-32
						S.step_y = M.step_y+32
						spawn(2)
							var/obj/FX/CLONE/C = new(M)
							C.loc = S.loc
							C.step_x = S.step_x
							C.step_y = S.step_y
					M.canusejutsu = 1
					M.IFRUN(M)
					Cooldown(J)

			//	TAIJUTSU
			DAZE_PUNCH
				name = "Dazing Punch"
				icon_state = "Dazing Punch"
				description = "With this technique, the user punches the enemy with such a force it dazes them and causes them to be unable to move for a short period of time."
				jtype = "Taijutsu"
				rank = "E"
				staminacost = 85
				cooldown = 330
			//	Punches in the direction you click and the punch causes a daze effect on whoever it hits causing them to not be able to run and be slowed down walking.
				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					..()
					M.canusejutsu = 0
					flick("punch 5", M)
					for(var/mob/Combative/target in bounds(M,24))
						if(target!=M)
							if(target.Busy.Find("Dead"))
								return 0
							if(get_dir(M,target) == M.dir)
								target.slowed = 2
								target.icon_state = "stunned"
								new /obj/FX/DAZEPUNCH/DAZEHIT(target)
								var/time
								var/damage
								switch(J.level)
									if(1)
										time = 15
										damage = round((((rand(10,30)+(M.Strength.Value + M.GetStatBonus("Strength"))*2)) - ((rand(1,10)+(target.Durability.Value + M.GetStatBonus("Durability")))/10))/3,0.5)
									if(2)
										time = 20
										damage = round((((rand(15,35)+(M.Strength.Value + M.GetStatBonus("Strength"))*2)) - ((rand(1,10)+(target.Durability.Value + M.GetStatBonus("Durability")))/10))/3,0.5)
									if(3)
										time = 25
										damage = round((((rand(20,40)+(M.Strength.Value + M.GetStatBonus("Strength"))*2)) - ((rand(1,10)+(target.Durability.Value + M.GetStatBonus("Durability")))/10))/3,0.5)
									if(4)
										time = 30
										damage = round((((rand(25,45)+(M.Strength.Value + M.GetStatBonus("Strength"))*2)) - ((rand(1,10)+(target.Durability.Value + M.GetStatBonus("Durability")))/10))/3,0.5)
									if(5)
										time = 35
										damage = round((((rand(30,50)+(M.Strength.Value + M.GetStatBonus("Strength"))*2)) - ((rand(1,10)+(target.Durability.Value + M.GetStatBonus("Durability")))/10))/3,0.5)
								new /obj/FX/DAZEPUNCH/DAZEFX(target, time)
								if(target.protected)
									damage = (damage*target.protected)
								target.ModHealth(damage, M, "00CC00", 0)
								spawn(time)
									target.slowed = 0
									target.icon_state = ""
					M.canusejutsu = 1
					M.IFRUN(M)
					Cooldown(J)

			//	KATON
			FIREBALL_JUTSU
				name = "Katon: Fireball Jutsu"
				icon_state = "Fireball Jutsu"
				jtype = "Katon"
				rank = "C"
				description = "A technique where chakra kneaded inside the body is converted into fire and expelled from the mouth as a massive orb of roaring flame."
				chakracost = 175
				cooldown = 300
			//
				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					..()

			//	SUITON
			WATER_CREATION
				name = "Suiton: Water Creation"
				icon_state = "Water Creation"
				jtype = "Suiton"
				rank = "C"
				description = "A technique where the user converts their chakra into water and begins to cover the terrain around them in water."
				chakracost = 150
				cooldown = 450
			//
				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					..()

			//	RAITON
			LIGHTNING_BALL
				name = "Raiton: Lightning Ball"
				icon_state = "Lightning Ball"
				jtype = "Raiton"
				rank = "C"
				description = "A simple technique where the user converts their chakra into a compressed lightning ball and hurls it towards their target."
				chakracost = 180
				cooldown = 400
			//
				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					..()

			//	DOTON
			ROCK_WALL
				name = "Doton: Rock Wall"
				icon_state = "Rock Wall"
				jtype = "Doton"
				rank = "C"
				description = "A technique where the user slams the ground seeping Earth natured chakra into the ground and causes the ground to form into a defensive wall."
				chakracost = 150
				cooldown = 250
			//
				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					..()

			//	FUUTON
			GALE_WIND_PALM
				name = "Fuuton: Gale Wind Palm"
				icon_state = "Gale Wind Palm"
				jtype = "Fuuton"
				rank = "C"
				description = "A simple technique whereby when the user clasps their hands together, wind is compressed and transformed into a powerful gale."
				chakracost = 150
				cooldown = 450
			//
				Activate(obj/GUI/JUTSU/J, mob/Combative/M, object, location)
					..()
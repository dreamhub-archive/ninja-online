mob
	QUEST
		NPC
			var
				list/Quests = list()

			Basic_Jutsu
				icon = 'NPCs.dmi'
				icon_state = "fire jutsu guy"
				bound_x = 23
				bound_width = 16
				bound_y = 23
				bound_height = 16
				Quests = list("")
				underlays = list('Shadow.dmi')
				Click()
					..()
					var/mob/Combative/Player/M = usr

					var/d = get_dist(src,M)
					if(d <= 4)
						var/obj/GUI/JUTSU/BODY_FLICKER_TECHNIQUE/b = /obj/GUI/JUTSU/BODY_FLICKER_TECHNIQUE
						var/obj/GUI/ITEMS/JUTSU_SCROLL/_1 = new /obj/GUI/ITEMS/JUTSU_SCROLL(M, "Ninjutsu", b)
						M.InventoryContents += _1
						_1.onmap = FALSE
						_1.ChangeIcon(_1)
						_1.loc = M

						var/obj/GUI/JUTSU/BODY_REPLACEMENT_JUTSU/br = /obj/GUI/JUTSU/BODY_REPLACEMENT_JUTSU
						var/obj/GUI/ITEMS/JUTSU_SCROLL/_2 = new /obj/GUI/ITEMS/JUTSU_SCROLL(M, "Ninjutsu", br)
						M.InventoryContents += _2
						_2.onmap = FALSE
						_2.ChangeIcon(_2)
						_2.loc = M

						var/obj/GUI/JUTSU/CLONE_JUTSU/c = /obj/GUI/JUTSU/CLONE_JUTSU
						var/obj/GUI/ITEMS/JUTSU_SCROLL/_3 = new /obj/GUI/ITEMS/JUTSU_SCROLL(M, "Ninjutsu", c)
						M.InventoryContents += _3
						_3.onmap = FALSE
						_3.ChangeIcon(_3)
						_3.loc = M

						var/obj/GUI/JUTSU/DAZE_PUNCH/dp = /obj/GUI/JUTSU/DAZE_PUNCH
						var/obj/GUI/ITEMS/JUTSU_SCROLL/_4 = new /obj/GUI/ITEMS/JUTSU_SCROLL(M, "Taijutsu", dp)
						M.InventoryContents += _4
						_4.onmap = FALSE
						_4.ChangeIcon(_4)
						_4.loc = M

						M << "You have recieved the basic E rank jutsu, please check your inventory."

			Taijutsu_Guy
				icon = 'NPCs.dmi'
				icon_state = "fire taijutsu guy"
				bound_x = 23
				bound_width = 16
				bound_y = 23
				bound_height = 16
				Quests = list("")
				underlays = list('Shadow.dmi')
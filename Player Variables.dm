var/worldexprate = 1
mob/Combative
	bound_x = 23
	bound_width = 16
	bound_y = 23
	bound_height = 16

mob
	Combative
		var
			clan = ""
			class = ""

			canmove = 1
			canusejutsu = 1

			dazingpunch = FALSE
			cantransform = FALSE
			bodyreplacing = FALSE

			charge = 0
			protected = 0

			substitution = null
			personalexprate = 1

			money = 0

			title = ""
			rank = ""

			// Skills

			tmp/skillselected
			list/Skills = list()

			tmp
				Power = 0
				slowed = 0	//	0: Not Slowed, 1: Slowed 2: Stunned
				bleeding = 0	//	0: Not Bleeding, 1: Slight Bleeding, 2: Constantly Bleeding
				bar_overlay
					health_bar
				incombat = 0

				list/itemselected = list()

				itemsname = ""
				itemsdesc = ""
				jname = ""
				jdesc = ""
				jmastery = ""

			list/InventoryContents = list()
			InvMax = 45

			Overlays
				weapon

				head
				headband
				face
				neck
				jacket
				chuunin_vest
				torso
				back
				l_arm
				r_arm
				hands
				waist
				legs
				l_leg
				r_leg
				feet

			muted = 0
			mutedperiod = 0

mob/Combative/Player/verb
	Hotslot(slot as num)
		var/obj/HUD/SKILLCARDS/SKILLCARD/B = Interface["[slot]"]
		if(B.Holding)
			var/obj/GUI/JUTSU/J = B.Holding
			J.Select(J,usr)


mob/verb/makeangles()
	var/icon/I=new(input(usr,"pick an icon")as icon)
	var/i=180
	while(i>=-180)
		var/angle=i
		var/icon/I2 = new(I)
		I2.Turn(angle)
		I.Insert(I2,"[i]")
		i-=10
	usr<<ftp(I,"[I.icon]")

mob
	Combative
		Player
			var
				tmp
					list/Interface = list()

obj
	DESCRIPTIONTEXT
		var
			client/client
		layer = MOB_LAYER+200
		appearance_flags = KEEP_TOGETHER
		New(client/c,px,py,t,mw,mh)
			..()
			maptext = "<b><font face = Calibri Light><font color = #FFFFFF><font size = 1>[t]"
			maptext_width = mw
			maptext_height = mh
			screen_loc = "[px],[py]:8"
			new/obj/OUTLINE(client, 1, 0, src)
			new/obj/OUTLINE(client, -1, 0, src)
			new/obj/OUTLINE(client, 0, 1, src)
			new/obj/OUTLINE(client, 0, -1, src)

		proc
			Update(t)
				underlays = null
				maptext = "<b><font face = Calibri Light><font color = #FFFFFF><font size = 1>[t]"
				new/obj/DESCRIPTIONOUTLINE(client, 1, 0, src)
				new/obj/DESCRIPTIONOUTLINE(client, -1, 0, src)
				new/obj/DESCRIPTIONOUTLINE(client, 0, 1, src)
				new/obj/DESCRIPTIONOUTLINE(client, 0, -1, src)

	DESCRIPTIONOUTLINE
		var
			client/client
		layer = 199
		New(client/c, px, py, obj/main)
			..()
			appearance = main.appearance
			alpha = 200
			pixel_x = px
			pixel_y = py
			color = rgb(0,0,0)
			main.underlays += src


	STAT_DISPLAY
		var
			client/client
		layer = 101
		appearance_flags = KEEP_TOGETHER
		New(client/c,px,py,t,mw)
			..()
			maptext = "<b><font face = Calibri Light><font color = #FFFFFF><font size = 1>[t]"
			maptext_width = mw
			screen_loc = "[px],[py]:8"
			new/obj/OUTLINE(client, 1, 0, src)
			new/obj/OUTLINE(client, -1, 0, src)
			new/obj/OUTLINE(client, 0, 1, src)
			new/obj/OUTLINE(client, 0, -1, src)

		proc
			Update(t)
				underlays = null
				maptext = "<b><font face = Calibri Light><font color = #FFFFFF><font size = 1>[t]"
				new/obj/OUTLINE(client, 1, 0, src)
				new/obj/OUTLINE(client, -1, 0, src)
				new/obj/OUTLINE(client, 0, 1, src)
				new/obj/OUTLINE(client, 0, -1, src)

	OUTLINE
		var
			client/client
		layer = 98
		New(client/c, px, py, obj/main)
			..()
			appearance = main.appearance
			alpha = 200
			pixel_x = px
			pixel_y = py
			color = rgb(0,0,0)
			main.underlays += src

	HUD
		var
			client/client
			mousefade = 0
			ppx
			ppy
		New(client/c,px,py,f, mob/Combative/Player/M)
			client = c
			screen_loc = "[px],[py]"
			client.screen += src
			ppx = px
			ppy = py

			if(f)
				alpha = 0
				mousefade = 1
				animate(src,alpha=200,10)

		MouseEntered(atom/a)
			..()
			a = src
			if(mousefade)
				if(istype(a,/obj/HUD/CHARACTER_INFO))
					return
				animate(a,alpha = 255,2)
		MouseExited(atom/a)
			..()
			a = src
			if(mousefade)
				if(istype(a,/obj/HUD/BARS/HEALTHBAR))
					animate(a,alpha = 200,2)
				else
					if(istype(a,/obj/HUD/CHARACTER_INFO))
						return
					else
						animate(a,alpha = 200,2)
		Click()
			var
				obj/HUD/H = src
				mob/Combative/Player/M = usr
			if(istype(H,/obj/HUD/MENUS/CHARACTER_INFO))
				M.CharacterInfo()
			if(istype(H,/obj/HUD/MENUS/QUESTS))
				M << "<center>open missions</center>"
				//	M.Quests()
			if(istype(H,/obj/HUD/MENUS/INVENTORY))
				M.Inventory()
			if(istype(H,/obj/HUD/MENUS/SKILLS))
				M.OpenJutsu()
			if(istype(H,/obj/HUD/MENUS/SOCIAL))
				M << "<center>open social</center>"
				//	M.Social()
			if(istype(H,/obj/HUD/MENUS/SETTINGS))
				M << "<center>open settings</center>"
				//	M.Settings()

			if(istype(H,/obj/HUD/CHATBOX/CHATBOX_ICONS))
				if(!H:selected)
					H.icon_state = H:click_state
					for(var/obj/HUD/CHATBOX/CHATBOX_ICONS/C in M.client.screen)
						if(C.selected)
							C.selected = FALSE
							C.icon_state = C.original_iconstate
					winset(M,"mainwindow.input1","command=[H:ccommand]")
					if(H:ccommand == "View")
						M << "<font color = #6699CC><b>Chat Info:</b><font color = #FFFFFF> You have changed your chat input to <font color = #99CCFF><b>View</b><font color = #FFFFFF>."
					if(H:ccommand == "WorldChat")
						M << "<font color = #6699CC><b>Chat Info:</b><font color = #FFFFFF> You have changed your chat input to <font color = #99CCFF><b>World</b><font color = #FFFFFF>."
					H:selected = TRUE

			if(istype(H,/obj/HUD/CHARACTER_INFO/BUTTONS/EXIT_BUTTON))
				M.CharacterInfo()
			if(istype(H,/obj/HUD/INVENTORY/EXIT_BUTTON))
				M.Inventory()
			if(istype(H,/obj/HUD/JUTSU/BUTTONS/EXIT_BUTTON))
				M.Jutsu()
			if(istype(H,/obj/HUD/JUTSU/DONE_BUTTON))
				M.jname = ""
				M.jdesc = ""
				var/obj/DESCRIPTIONTEXT/N = M.JutsuBox["Name"]
				N.Update("<font align = top><font align = left>Name:	[M.jname]")
				var/obj/DESCRIPTIONTEXT/D = M.JutsuBox["Description"]
				D.Update("<font align = top><font align = left>Description:	[M.jdesc]")
				M.Jutsu()

			if(istype(H,/obj/HUD/JUTSU/MASTERY_BUTTON))
				if(M.jname != "")
					for(var/obj/GUI/JUTSU/J in M.Skills)
						if(M.jname == J.name)
							J.CheckMastery(J, M)
				else
					M << "<font color = #99FFFF><b><center>Alert: You need to select a Jutsu.</center></b>"


			if(istype(H,/obj/HUD/CHARACTER_INFO/STATSBUTTONS))
				if(H.icon_state == "plus" && M.statpoints)
					M.StatUp("[H:stattype]", 1)
				else
					if(H.icon_state == "minus")
						M.StatLower("[H:stattype]")


// HUDs
		BARS
			icon = 'Bars.dmi'
			layer = EFFECTS_LAYER + 1
			proc
				Update(var/mob/Combative/M)

			BACKGROUND
				icon = 'Background.dmi'
				layer = EFFECTS_LAYER
			HEALTHBAR
				icon_state = "Health"
				New(client/c,px,py,f, mob/Combative/Player/M)
					M.HBar = src
					..(c,px,py,f, M)
				Update(var/mob/Combative/M)
					var/matrix/m = new
					var/PixelScale
					PixelScale = round(M.Health.Value/(M.Health.Max + M.Health.Bonus)*391)
					src.screen_loc = "WEST:[28+round(PixelScale/2)], NORTH:8"
					m.Scale(PixelScale, 1)
					src.transform = m
			MANABAR
				icon_state = "Mana"
				New(client/c,px,py,f, mob/Combative/Player/M)
					M.MBar = src
					..(c,px,py,f, M)
				Update(var/mob/Combative/M)
					var/matrix/m = new
					var/PixelScale
					PixelScale = round(M.Chakra.Value/(M.Chakra.Max + M.Chakra.Bonus)*391)
					src.screen_loc = "WEST:[28+round(PixelScale/2)], NORTH:-13"
					m.Scale(PixelScale, 1)
					src.transform = m
			STAMINABAR
				icon_state = "Stamina"
				New(client/c,px,py,f, mob/Combative/Player/M)
					M.SBar = src
					..(c,px,py,f, M)
				Update(var/mob/Combative/M)
					var/matrix/m = new
					var/PixelScale
					PixelScale = round(M.Stamina.Value/(M.Stamina.Max + M.Stamina.Bonus)*327)
					src.screen_loc = "WEST:[28+round(PixelScale/2)], NORTH:-33"
					m.Scale(PixelScale, 1)
					src.transform = m
			EXPBAR
				icon_state = "Exp"
				New(client/c,px,py,f, mob/Combative/Player/M)
					M.EBar = src
					..(c,px,py,f, M)
				Update(var/mob/Combative/M)
					var/matrix/m = new
					var/PixelScale
					PixelScale = round(M.Level.Exp/M.Level.ReqExp*327)
					src.screen_loc = "WEST:[28+round(PixelScale/2)], NORTH:-54"
					m.Scale(PixelScale, 1)
					src.transform = m

		WEAPON_SWITCH
			icon = 'Weapon_Switch.dmi'
			layer = MOB_LAYER + 100
			BLANK
				var
					number
					selected = FALSE
				icon_state = ""
				New(client/c,n,px,py)
					var
						ppx = px+1
						ppy = py+1
						pppy = py-1
						pppx = px-1
						nn = n+1
					client = c
					number = n
					screen_loc = "[px]:16,[py]"
					client.screen += src
					mousefade = 1
					alpha = 225
					if(number <= 3)
						if(number == 1)
							Select(src)
							new/obj/HUD/WEAPON_SWITCH/BLANK(client,nn,ppx,ppy)
						if(number == 2)
							new/obj/HUD/WEAPON_SWITCH/BLANK(client,nn,pppx,ppy)
						if(number == 3)
							new/obj/HUD/WEAPON_SWITCH/BLANK(client,nn,pppx,pppy)
						sleep(TICK)
				proc
					Select(obj/HUD/WEAPON_SWITCH/BLANK/S)
						if(S.selected == FALSE)
							S.icon_state = "selected"
							S.selected = TRUE
						else
							S.icon_state = ""
							S.selected = FALSE
			POINTER
				icon_state = "pointer"
				New(client/c,n,px,py)
					dir = SOUTH
					client = c
					screen_loc = "[px]:16,[py]"
					client.screen += src
					mousefade = 1
					alpha = 225
		HOTSLOT_BAR
			icon = 'Hotslot_Bar.dmi'
			layer = MOB_LAYER + 97

		SKILLCARDS
			SELECTED_SKILL
				icon = 'Selected.dmi'
				layer = MOB_LAYER + 100
				New(client/c,loc)
					..()
					client = c
					screen_loc = loc
					client.screen += src
			SKILLCARD
				icon = 'BlankSkill.dmi'
				layer = MOB_LAYER + 98
				var
					selected = FALSE
					number
					list/jutsulocked = list()
					obj/GUI/JUTSU/Holding
				New(client/c,n,px,py)
					..()
					var
						ppy = py-1
					var/mob/Combative/Player/P = c.mob
					client = c
					screen_loc = "[px],[py]"
					client.screen += src
					number = n
					mousefade = 1
					alpha = 175
					if(number <= 9)
						P.Interface["[n]"] = src
						new/obj/HUD/SKILLCARDS/SKILLCARD(client,n+1,px,ppy)
						sleep(TICK)

				MouseDrop(over_object)
					..()
					//var/mob/Combative/Player/M = usr
					if(istype(over_object, /obj/HUD/SKILLCARDS/SKILLCARD))
						if(over_object == src)
							return
						var/obj/HUD/SKILLCARDS/SKILLCARD/O = over_object
						var/obj/GUI/JUTSU/J = src.Holding
						if(O.Holding)
							src.overlays -= src.Holding
							src.Holding = O.Holding
							src.Holding.Held = src.number
							src.overlays += src.Holding
							O.overlays -= O.Holding
							O.Holding = J
							J.Held = O.number
							O.overlays += O.Holding
						else
							src.overlays -= src.Holding
							src.Holding = null
							O.Holding = J
							J.Held = O.number
							O.overlays += O.Holding
					else
						src.overlays -= src.Holding
						src.Holding.Held = null
						src.Holding = null

			NUMBERS
				icon = 'Numbers.dmi'
				layer = MOB_LAYER + 251
				var
					number
				New(client/c,n,px,py)
					..()
					var
						ppy = py-1
						nn = n+1
					client = c
					screen_loc = "[px],[py]"
					client.screen += src
					number = n
					icon_state = "[number]"
					if(number <= 9)
						new/obj/HUD/SKILLCARDS/NUMBERS(client,nn,px,ppy)
						sleep(TICK)
		POP_UP_BOX
			layer = MOB_LAYER + 101
			BOX
				icon = 'Pop-up_Box.dmi'
			BUTTONS
				var
					function = null
				icon = 'Pop-up_Buttons.dmi'
				YES
					icon_state = "yes"

					New(client/c,px,py,t,mw,f)
						..()
						function = f
					Click()
						..()
						var/mob/Combative/Player/M = usr

						if(!function)
							for(var/obj/HUD/POP_UP_BOX/B in client.screen)
								del(B)
						if(function == "Reset")
							var/refund
							for(var/i = 1, i <= M.SPBank.len, i ++)
								refund += M.SPBank["[M.SPBank[i]]"]
								var/obj/STAT_DISPLAY/O = M.CharacterInfo["[M.SPBank[i]]"]
								for(var/Stat/S in M.Stats)
									if(S.Name == "[M.SPBank[i]]")
										O.Update("<font align = left>    [S.Name]:    <font align = center><font color = #6699CC>[S.Level] <font color = #99CCFF>(+[S.Bonus])")
										S.Value = 0
							M.statpoints += refund
							M.SPBank = null
							var/obj/STAT_DISPLAY/O = M.CharacterInfo["StatPoints"]
							O.Update("<font align = center>Total Stat Points:    <font color = #6699CC>[M.statpoints]")

							for(var/obj/HUD/POP_UP_BOX/B in client.screen)
								del(B)
				NO
					icon_state = "no"
					Click()
						..()

						for(var/obj/HUD/POP_UP_BOX/BOX/B in client.screen)
							del(B)
						for(var/obj/HUD/POP_UP_BOX/BUTTONS/YES/Y in client.screen)
							del(Y)
						for(var/obj/HUD/POP_UP_BOX/BUTTONS/NO/N in client.screen)
							del(N)

		MENUS
			icon = 'Menu-icons.dmi'
			layer = MOB_LAYER + 100

			CHARACTER_INFO
				icon_state = "Character_Info"
			QUESTS
				icon_state = "Quests"
			INVENTORY
				icon_state = "Inventory"
			SKILLS
				icon_state = "Skills"
			SOCIAL
				icon_state = "Social"
			SETTINGS
				icon_state = "Settings"

		CHARACTER_INFO
			appearance_flags = KEEP_TOGETHER
			New(client/c,px,py,f, mob/Combative/Player/M)
				..(c,px,py,f, M)
				spawn()
					c.screen -= src
			CHARACTER_INFO_BACKGROUND
				icon = 'CI_Background.dmi'
				icon_state = ""
			CHARACTER_INFO_TOP
				icon = 'CI_Top.dmi'
			CHARACTER_INFO_FIELDS
				icon = 'CI_Fields.dmi'
				icon_state = ""
			DISPLAYS
				icon = 'CI_Buttons.dmi'
				HEALTH
					icon_state = "health"
				MANA
					icon_state = "mana"
				STAMINA
					icon_state = "stamina"
				STRENGTH
					icon_state = "strength"
				DURABILITY
					icon_state = "durability"
				FOCUS
					icon_state = "focus"
				WILLPOWER
					icon_state = "willpower"
				RESISTANCE
					icon_state = "resistance"
				INTELLIGENCE
					icon_state = "intelligence"
			STATSBUTTONS
				var
					stattype = ""
				icon = 'CI_Buttons.dmi'
				STR_MINUS
					icon_state = "minus"
					stattype = "Strength"
				STR_PLUS
					icon_state = "plus"
					stattype = "Strength"
				DUR_MINUS
					icon_state = "minus"
					stattype = "Durability"
				DUR_PLUS
					icon_state = "plus"
					stattype = "Durability"
				RES_MINUS
					icon_state = "minus"
					stattype = "Resistance"
				RES_PLUS
					icon_state = "plus"
					stattype = "Resistance"
				WIL_MINUS
					icon_state = "minus"
					stattype = "Capacity"
				WIL_PLUS
					icon_state = "plus"
					stattype = "Capacity"
				FOC_MINUS
					icon_state = "minus"
					stattype = "Control"
				FOC_PLUS
					icon_state = "plus"
					stattype = "Control"
				INT_MINUS
					icon_state = "minus"
					stattype = "Intelligence"
				INT_PLUS
					icon_state = "plus"
					stattype = "Intelligence"
			BUTTONS
				icon = 'CI_Buttons.dmi'
				EXIT_BUTTON
					icon_state = "exit"
					Click()
						var/mob/Combative/Player/M = usr
						if(M.SPBank)
							for(var/i = 1, i <= M.SPBank.len, i ++)
								var/obj/STAT_DISPLAY/O = M.CharacterInfo["[M.SPBank[i]]"]
								for(var/Stat/S in M.Stats)
									if(S.Name == "[M.SPBank[i]]")
										S.Level += S.Value
										O.Update("<font align = left>    [S.Name]:    <font align = center><font color = #6699CC>[S.Level] <font color = #99CCFF>(+[S.Bonus])")
										S.Value = 0
							M.SPBank = null
						..()
				DONE_BUTTON
					icon_state = "done"
					Click()
						var/mob/Combative/Player/M = usr
						if(M.SPBank)
							for(var/i = 1, i <= M.SPBank.len, i ++)
								var/obj/STAT_DISPLAY/O = M.CharacterInfo["[M.SPBank[i]]"]
								for(var/Stat/S in M.Stats)
									if(S.Name == "[M.SPBank[i]]")
										M.LevelStat(S.Name, S.Value)
										O.Update("<font align = left>    [S.Name]:    <font align = center><font color = #6699CC>[S.Level] <font color = #99CCFF>(+[S.Bonus])")
										S.Value = 0
							M.SPBank = null
				RESET_BUTTON
					icon_state = "reset"
					Click()
						var/mob/Combative/Player/M = usr
						if(M.SPBank)
							new/obj/HUD/POP_UP_BOX/BOX(client,"19","8:-10",1,M)
							new/obj/HUD/POP_UP_BOX/BUTTONS/NO(client,"21","8:-10",1,M)
							new/obj/HUD/POP_UP_BOX/BUTTONS/YES(client,"22","8:-10",1,M,"Reset")
			CLONE
				New(client/c)
					..()
					src.appearance = client.mob:appearance
					src.dir = SOUTH
					src.icon_state = ""

		INVENTORY
			layer = MOB_LAYER + 101
			appearance_flags = KEEP_TOGETHER
			New(client/c,px,py,f, mob/Combative/Player/M)
				..(c,px,py,f, M)
				spawn()
					c.screen -= src
			INVENTORY_BACKGROUND
				icon = 'IN_Field.dmi'
			INVENTORY_SLOTS

				var
					number
					taken = FALSE
				icon = 'IN_Slots.dmi'
				New(client/c,px,py,f, mob/Combative/Player/M, var/n)
					..()
					number = n

			EXIT_BUTTON
				icon = 'CI_Buttons.dmi'
				icon_state = "exit"

			BUTTONS
				layer = MOB_LAYER + 102
				var
					list/effect = list()
					eff = ""

				proc
					ChangeState(var/i = "")
						if(!i)
							icon_state = ""
							eff = ""
						icon_state = "[i]"
						eff = "[i]"
				BUTTON
					icon = 'IN_Buttons.dmi'
					icon_state = "use"

					Click()
						..()
						var/mob/Combative/M = usr
						if(!eff)
							return 0

						if(eff == "equip")
							for(var/obj/GUI/ITEMS/I in M.itemselected)
								M << "You equip [I.name]."

						if(eff == "use")
							for(var/obj/GUI/ITEMS/I in M.itemselected)
								I.Use(M, I)
				REPAIR
					icon = 'IN_Buttons.dmi'
					icon_state = "repair"

					Click()
						..()
						var/mob/Combative/M = usr
						if(!eff)
							return 0

						if(eff == "repair")
							for(var/obj/GUI/ITEMS/I in M.itemselected)
								M << "You repair [I.name]."
		JUTSU
			layer = MOB_LAYER + 150
			appearance_flags = KEEP_TOGETHER
			New(client/c,px,py,f, mob/Combative/Player/M)
				..(c,px,py,f, M)
				spawn()
					c.screen -= src
			JUTSU_BACKGROUND
				icon = 'JU_Field.dmi'
			JUTSU_SLOTS

				var
					number
					taken = FALSE
				icon = 'JU_Slot.dmi'
				New(client/c,px,py,f, mob/Combative/Player/M, var/n)
					..()
					number = n
			DONE_BUTTON
				icon = 'JU_DoneButton.dmi'
			MASTERY_BUTTON
				icon = 'JU_MasteryButton.dmi'
			BUTTONS
				icon = 'JU_Buttons.dmi'
				NEXT_PAGE
					icon_state = "next"
				BACK_PAGE
					icon_state = "back"
				EXIT_BUTTON
					icon = 'CI_Buttons.dmi'
					icon_state = "exit"
				PASSIVES
					var
						use = ""
					icon = 'JU_PassivesButtons.dmi'
					New(client/c,px,py,f, mob/Combative/Player/M, var/which = "")
						..()
						if(which)
							icon_state = which
							use = which
		BAR
			icon = 'Bottombar.dmi'
			layer = MOB_LAYER + 98
			var
				number
			New(client/c,n,px,py)
				..()
				var
					nn = n+1
					ppx = px+1
				client = c
				screen_loc = "[px],[py]"
				client.screen += src
				number = n
				alpha = 255
				mousefade = 0
				if(number <= 28)
					new/obj/HUD/BAR(client,nn,ppx,py)
					sleep(TICK)
		CHATBOX
			CHATBOX_BAR
				icon = 'Chatbox_Bar.dmi'
				layer = MOB_LAYER + 99
			BOX
				icon = 'Chatbox.dmi'
				layer = MOB_LAYER + 100
			CHATBOX_ICONS
				icon = 'Chatbox_Icons.dmi'
				layer = MOB_LAYER + 100
				var
					original_iconstate = ""
					click_state = ""
					selected = 0
					ccommand = ""
					owner
				VIEW
					icon_state = "say"
					original_iconstate = "say"
					click_state = "say_s"
					ccommand = "View"
					New(client/c)
						..()
						src.icon_state = src.click_state
						for(var/mob/M in src.owner)
							winset(c,"mainwindow.input1","command=[src.ccommand]")
						src.selected = TRUE
				WORLD
					icon_state = "wchat"
					original_iconstate = "wchat"
					click_state = "wchat_s"
					ccommand = "WorldChat"
			//	PARTY
			//		icon_state = "party"
			//		original_iconstate = "party"
			//		click_state = "party_s"
			//	GUILD
			//		icon_state = "guild"
			//		original_iconstate = "guild"
			//		click_state = "guild_s"
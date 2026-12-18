mob
	Combative
		verb
			MakeScroll(T as text)
				var/whatjutsu = input("Which Jutsu would you like to connect to the scroll?","Jutsu") in typesof(/obj/GUI/JUTSU) + list("Cancel")
				new /obj/GUI/ITEMS/JUTSU_SCROLL(usr, "[T]", whatjutsu)

client
	MouseDrag(object2drag)
		..()
		if((istype(object2drag,/obj/GUI/)))
			if((istype(object2drag,/obj/GUI/ITEMS/)))
				var/obj/GUI/ITEMS/I = object2drag
				if(I.onmap == TRUE)
					return
			mouse_pointer_icon = icon(object2drag:icon,object2drag:icon_state)

	MouseDrop(src_object,over_object)
		..()
		mouse_pointer_icon = icon('Cursor.dmi')
		if((istype(src_object,/obj/GUI/ITEMS/)))
			var/obj/GUI/ITEMS/I = src_object
			if((istype(over_object,/turf/)))
				if(I.onmap == TRUE)
					return
				I.Drop(mob, I)

obj
	var
		onmap = TRUE

	proc
		ChangeIcon(obj/GUI/ITEMS/J)
			if(J.onmap == FALSE)
				J.icon = 'Item-GUIs.dmi'
				J.density = 0
				J.layer = MOB_LAYER + 120
			if(istype(J,/obj/GUI/ITEMS/JUTSU_SCROLL/))
				var/obj/GUI/ITEMS/JUTSU_SCROLL/scroll = J
				if(scroll.onmap == TRUE)
					scroll.icon = 'Jutsu-Scrolls.dmi'
					scroll.icon_state = scroll.jtype
					J.density = 1
					J.layer = MOB_LAYER - 1

	GUI
		var
			Owner
			Slot = null
			Locked = FALSE
			descr = ""
			colorname = "<font color = #33FFFF><b></b></font>."
			consumable = FALSE
			candrop = TRUE

		ITEMS
			layer = MOB_LAYER + 50
			icon = 'Item-GUIs.dmi'

			proc
				Drop(mob/Combative/Player/M, obj/GUI/ITEMS/I)

					M.client.screen -= I
					M.Inventory = M.Inventory-I
					M.InventoryContents = M.InventoryContents-I
					for(var/obj/HUD/INVENTORY/INVENTORY_SLOTS/slot in M.client.screen)
						if(I.Slot == slot.number)
							slot.taken = FALSE
							slot.icon_state = ""
					I.onmap = TRUE
					ChangeIcon(I)
					I.Slot = null
					I.Locked = FALSE
					I.loc = M.loc

				Use(mob/Combative/Player/M, obj/GUI/ITEMS/I)
					M.itemsdesc = ""
					M.itemsname = ""
					M.itemselected = list()
					var/obj/DESCRIPTIONTEXT/D = M.Inventory["Description"]
					D.Update("<font align = top><font align = left>Description:	[M.itemsdesc]")
					var/obj/DESCRIPTIONTEXT/N = M.Inventory["Name"]
					N.Update("<font align = top><font align = left>Name:	[M.itemsname]")
					for(var/obj/HUD/INVENTORY/BUTTONS/BUTTON/U in M.Inventory)
						U.ChangeState("")
					animate(I, alpha = 0, 5)
					..()

				Select(mob/Combative/Player/M, obj/GUI/ITEMS/I)
					..()
					for(var/obj/GUI/ITEMS/item in M.itemselected)
						if(I == item)
							item.overlays = null
							M.itemsdesc = ""
							M.itemsname = ""
							M.itemselected = list()
							var/obj/DESCRIPTIONTEXT/D = M.Inventory["Description"]
							D.Update("<font align = top><font align = left>Description:	[M.itemsdesc]")

							var/obj/DESCRIPTIONTEXT/N = M.Inventory["Name"]
							N.Update("<font align = top><font align = left>Name:	[M.itemsname]")
							for(var/obj/HUD/INVENTORY/BUTTONS/BUTTON/U in M.Inventory)
								U.ChangeState("")
							return
						else
							item.overlays = null
							M.itemselected = list()

					I.overlays += image('Selected.dmi')
					M.itemsdesc = I.descr
					M.itemsname = I.colorname
					M.itemselected += I
					var/obj/DESCRIPTIONTEXT/D = M.Inventory["Description"]
					D.Update("<font align = top><font align = left>Description:	[M.itemsdesc]")
					M.itemsname = src.colorname
					var/obj/DESCRIPTIONTEXT/N = M.Inventory["Name"]
					N.Update("<font align = top><font align = left>Name:	[M.itemsname]")
					for(var/obj/HUD/INVENTORY/BUTTONS/BUTTON/U in M.Inventory)
						if(I.consumable == FALSE)
							for(var/obj/HUD/INVENTORY/BUTTONS/REPAIR/R in M.Inventory)
								R.ChangeState("repair")
							U.ChangeState("equip")
						else
							if(I.consumable == TRUE)
								for(var/obj/HUD/INVENTORY/BUTTONS/REPAIR/R in M.Inventory)
									R.ChangeState("")
								U.ChangeState("use")
							else
								U.ChangeState("")

			Click()
				var/mob/Combative/Player/M = usr
				if(onmap == TRUE)
					var/d = get_dist(src,M)
					if(d == 1)
						M.InventoryContents += src
						loc = M
						M << "You have picked up a [src.name]."
						onmap = FALSE
						ChangeIcon(src)
						layer = MOB_LAYER+110
						if(M.InventoryOpen == TRUE)
							for(var/obj/GUI/ITEMS/I in M.InventoryContents)
								M.AddItems(I)
					else
						return
				else
					Select(M, src)

			JUTSU_SCROLL
				var
					jtype
					list/HOLDING = list()

				consumable = TRUE

				New(mob/Combative/M, var/Type = "", var/obj/GUI/JUTSU/J)
					..()

					if(J)
						J = new J()
						HOLDING += J

					if(Type)
						jtype = Type

					name = "[J.name] Scroll"
					icon_state = "[jtype]"

					if(jtype == "Ninjutsu")
						descr = "A <font color = #3399CC><b>[jtype]</b></font> scroll that contains the <font color = #3399CC><b>[J.name]</b></font>."
						colorname = "<font color = #3399CC><b>[name]</b></font>"
					if(jtype == "Genjutsu")
						descr = "A <font color = #FF33FF><b>[jtype]</b></font> scroll that contains the <font color = #FF33FF><b>[J.name]</b></font>."
						colorname = "<font color = #FF33FF><b>[name]</b></font>"
					if(jtype == "Taijutsu")
						descr = "A <font color = #33FF33><b>[jtype]</b></font> scroll that contains the <font color = #33FF33><b>[J.name]</b></font>."
						colorname = "<font color = #33FF33><b>[name]</b></font>"

					ChangeIcon(src)
					Owner = M
					loc = M.loc

				Click()
					..()

				Use(mob/Combative/Player/M, obj/GUI/ITEMS/I)
					..()
					var/obj/GUI/ITEMS/JUTSU_SCROLL/scroll = I

					for(var/obj/GUI/JUTSU/J in scroll.HOLDING)
						M << "You open [scroll.name] and begin to learn [J.name]."
						spawn(1)
							M << "You have succeeded in learning [J.name]! "
							M.Skills += scroll.HOLDING
							scroll.HOLDING = null
							if(M.JutsuOpen == TRUE)
								for(var/obj/GUI/JUTSU/jutsu in M.Skills)
									M.AddJutsu(jutsu)
							spawn(TICK)
								for(var/obj/HUD/INVENTORY/INVENTORY_SLOTS/inv in M.client.screen)
									if(inv.number == scroll.Slot)
										inv.taken = FALSE
										inv.icon_state = ""
								del(scroll)
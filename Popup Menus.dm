mob
	Combative
		Player
			var
				tmp
					InfoOpen = FALSE
					InventoryOpen = FALSE
					JutsuOpen = FALSE
					list/CharacterInfo = list()
					list/Inventory = list()
					list/JutsuBox = list()
			verb
				OpenCharacterInfo()
					set instant = 1
					set hidden = 1
					src.CharacterInfo()

				OpenInventory()
					set instant = 1
					set hidden = 1

					src.Inventory()
					for(var/obj/GUI/ITEMS/I in src.InventoryContents)
						src.AddItems(I)
					for(var/obj/HUD/INVENTORY/BUTTONS/U in src.Inventory)
						U.ChangeState("")

				OpenJutsu()
					set instant = 1
					set hidden = 1

					src.Jutsu()
					for(var/obj/GUI/JUTSU/J in 		src.Skills)
						if(J)
							src.AddJutsu(J)

			proc
				AddItems(obj/GUI/ITEMS/I)
					for(var/obj/HUD/INVENTORY/INVENTORY_SLOTS/G in src.client.screen)
						if(I.Slot&&I.Slot == G.number)
							I.screen_loc = G.screen_loc
							src.Inventory += I
							I.alpha = 255
							continue
						else
							if(G.taken == FALSE&&I.Locked == FALSE)
								I.screen_loc = G.screen_loc ; src.client.screen+=I
								G.icon_state = "taken"
								I.Slot = G.number
								src.Inventory += I
								I.Locked = TRUE
								I.alpha = 255
								G.taken = TRUE ; return

				AddJutsu(obj/GUI/JUTSU/J)
					for(var/obj/HUD/JUTSU/JUTSU_SLOTS/G in src.client.screen)
						if(J.Slot&&J.Slot == G.number)
							J.screen_loc = G.screen_loc
							src.JutsuBox += J
							J.alpha = 255
							continue
						else
							if(G.taken == FALSE&&J.Locked == FALSE)
								J.screen_loc = G.screen_loc ; src.client.screen+=J
								G.icon_state = "taken"
								J.Slot = G.number
								src.JutsuBox += J
								J.Locked = TRUE
								J.alpha = 255
								G.taken = TRUE ; return

				BuildJutsu()
					JutsuBox = list(new/obj/HUD/JUTSU/JUTSU_BACKGROUND(src.client,3,7,1,src),
									new/obj/HUD/JUTSU/BUTTONS/EXIT_BUTTON(src.client,"16","17",null,src),
									new/obj/HUD/JUTSU/BUTTONS/PASSIVES(src.client,"4","16",null, src, "clan"),
									new/obj/HUD/JUTSU/BUTTONS/PASSIVES(src.client,"8","16",null, src, "basic"),
									new/obj/HUD/JUTSU/BUTTONS/PASSIVES(src.client,"12","16",null, src, "unique"),
									"Name" = new/obj/DESCRIPTIONTEXT(src.client,"3:16","8:44","<font align = top><font align = left>Name:	",384,27),
									"Description" = new/obj/DESCRIPTIONTEXT(src.client,"3:16","8:29","<font align = top><font align = left>Description:	",384,26),
									"Mastery" = new/obj/DESCRIPTIONTEXT(src.client,"3:16","8:3","<font align = top><font align = left>Mastery:	",384,26),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"4","14",null,src,1),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"5","14",null,src,2),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"6","14",null,src,3),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"7","14",null,src,4),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"8","14",null,src,5),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"9","14",null,src,6),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"10","14",null,src,7),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"11","14",null,src,8),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"12","14",null,src,9),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"13","14",null,src,10),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"14","14",null,src,11),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"15","14",null,src,12),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"4","13",null,src,13),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"5","13",null,src,14),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"6","13",null,src,15),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"7","13",null,src,16),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"8","13",null,src,17),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"9","13",null,src,18),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"10","13",null,src,19),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"11","13",null,src,20),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"12","13",null,src,21),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"13","13",null,src,22),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"14","13",null,src,23),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"15","13",null,src,24),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"4","12",null,src,25),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"5","12",null,src,26),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"6","12",null,src,27),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"7","12",null,src,28),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"8","12",null,src,29),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"9","12",null,src,30),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"10","12",null,src,31),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"11","12",null,src,32),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"12","12",null,src,33),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"13","12",null,src,34),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"14","12",null,src,35),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"15","12",null,src,36),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"4","11",null,src,37),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"5","11",null,src,38),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"6","11",null,src,39),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"7","11",null,src,40),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"8","11",null,src,41),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"9","11",null,src,42),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"10","11",null,src,43),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"11","11",null,src,44),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"12","11",null,src,45),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"13","11",null,src,46),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"14","11",null,src,47),
									new/obj/HUD/JUTSU/JUTSU_SLOTS(src.client,"15","11",null,src,48),
									new/obj/HUD/JUTSU/DONE_BUTTON(src.client,"14","8",null,src)
									)

				BuildInventory()
					Inventory = list(new/obj/HUD/INVENTORY/INVENTORY_BACKGROUND(src.client,19,8,1,src),
									"Name" = new/obj/DESCRIPTIONTEXT(src.client,"19:16","9:34","<font align = top><font align = left>Name:	[src.itemsname]",290,27),
									"Description" = new/obj/DESCRIPTIONTEXT(src.client,"19:16","9:20","<font align = top><font align = left>Description:	<font color = #6699CC>[src.itemsdesc]",290,26),
									"Money" = new/obj/DESCRIPTIONTEXT(src.client,"19:16","8:11","<font align = left>Money:			<font color = #6699CC>$[src.money]",200),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"19:16","15:16",null,src,1),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"20:16","15:16",null,src,2),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"21:16","15:16",null,src,3),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"22:16","15:16",null,src,4),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"23:16","15:16",null,src,5),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"24:16","15:16",null,src,6),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"25:16","15:16",null,src,7),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"26:16","15:16",null,src,8),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"27:16","15:16",null,src,9),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"19:16","14:16",null,src,10),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"20:16","14:16",null,src,11),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"21:16","14:16",null,src,12),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"22:16","14:16",null,src,13),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"23:16","14:16",null,src,14),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"24:16","14:16",null,src,15),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"25:16","14:16",null,src,16),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"26:16","14:16",null,src,17),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"27:16","14:16",null,src,18),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"19:16","13:16",null,src,19),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"20:16","13:16",null,src,20),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"21:16","13:16",null,src,21),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"22:16","13:16",null,src,22),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"23:16","13:16",null,src,23),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"24:16","13:16",null,src,24),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"25:16","13:16",null,src,25),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"26:16","13:16",null,src,26),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"27:16","13:16",null,src,27),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"19:16","12:16",null,src,28),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"20:16","12:16",null,src,29),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"21:16","12:16",null,src,30),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"22:16","12:16",null,src,31),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"23:16","12:16",null,src,32),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"24:16","12:16",null,src,33),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"25:16","12:16",null,src,34),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"26:16","12:16",null,src,35),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"27:16","12:16",null,src,36),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"19:16","11:16",null,src,37),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"20:16","11:16",null,src,38),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"21:16","11:16",null,src,39),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"22:16","11:16",null,src,40),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"23:16","11:16",null,src,41),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"24:16","11:16",null,src,42),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"25:16","11:16",null,src,43),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"26:16","11:16",null,src,44),
									new/obj/HUD/INVENTORY/INVENTORY_SLOTS(src.client,"27:16","11:16",null,src,45),
									new/obj/HUD/INVENTORY/BUTTONS/BUTTON(src.client,"27:1","8:16",null,src),
									new/obj/HUD/INVENTORY/BUTTONS/REPAIR(src.client,"23:1","8:15",null,src),
									new/obj/HUD/INVENTORY/EXIT_BUTTON(src.client,"28","17",null,src)
									)


				BuildCharacterInfo()
					CharacterInfo = list(new/obj/HUD/CHARACTER_INFO/CHARACTER_INFO_BACKGROUND(src.client,10,5,1,src),
										new/obj/HUD/CHARACTER_INFO/CHARACTER_INFO_TOP(src.client,10,5,0,src),
										new/obj/HUD/CHARACTER_INFO/CHARACTER_INFO_FIELDS(src.client,10,5,1,src),
										new/obj/HUD/CHARACTER_INFO/CLONE(src.client,11,14,1),
										"Name" = new/obj/STAT_DISPLAY(src.client,10,"16:-3","<font align = center><font size = 2><font color = #FFFFFF>[src.name]",128),
										"Level" = new/obj/STAT_DISPLAY(src.client,"10:-4","13:1","<font align = center>    Level:    <font color = #6699CC>[src.Level.Level]    <font color = #99CCFF>([src.Level.Exp]/[src.Level.ReqExp])",128),
										new/obj/STAT_DISPLAY(src.client,"10","12:-3","<font align = center><font color = #CCCCCC>Detailed Stats",128),
										"Clan" = new/obj/STAT_DISPLAY(src.client,"10:3","11:7","<font align = left>    Clan:    <font align = center><font color = #6699CC>[src.clan]",128),
										"Trait" = new/obj/STAT_DISPLAY(src.client,"10:3","11:-7","<font align = left>    Class:    <font align = center><font color = #6699CC>[src.class]",128),
										"" = new/obj/STAT_DISPLAY(src.client,"10:3","11:-22","<font align = left>    ",128),
										"CritDamage" = new/obj/STAT_DISPLAY(src.client,"10:3","10:-5","<font align = left>    Crit Damage:    <font align = center><font color = #6699CC>0",128),
										"AttackSpeed" = new/obj/STAT_DISPLAY(src.client,"10:3","10:-20","<font align = left>    Attack Speed:    <font align = center><font color = #6699CC>0",128),
										"MovementSpeed" = new/obj/STAT_DISPLAY(src.client,"10:2","10:-35","<font align = left>    Move Level:   <font align = center><font color = #6699CC>[src.runlevel]/20",128),
										"MagicPenetration" = new/obj/STAT_DISPLAY(src.client,"10:2","9:-18","<font align = left>    Magic Penetration:    <font align = center><font color = #6699CC>0",128),
										new/obj/STAT_DISPLAY(src.client,"14","16:-3","<font align = center><font color = #CCCCCC>Vital Stats",192),
										new/obj/HUD/CHARACTER_INFO/DISPLAYS/HEALTH(src.client,"14","15:4",null),
										"Health" = new/obj/STAT_DISPLAY(src.client,"15:-4","15:5","<font align = left>    Health:    <font align = center><font color = #6699CC>[src.Health.Value]/[src.Health.Max] <font color = #99CCFF>([round(src.Health.Regen+src.Health.RegenBonus)])",192),
										new/obj/HUD/CHARACTER_INFO/DISPLAYS/MANA(src.client,"14","15:-13",null),
										"Chakra" = new/obj/STAT_DISPLAY(src.client,"15:-4","15:-12","<font align = left>    Chakra:    <font align = center><font color = #6699CC>[src.Chakra.Value]/[src.Chakra.Max] <font color = #99CCFF>([round(src.Chakra.Regen+src.Chakra.RegenBonus)])",192),
										new/obj/HUD/CHARACTER_INFO/DISPLAYS/STAMINA(src.client,"14","15:-30",null),
										"Stamina" = new/obj/STAT_DISPLAY(src.client,"15:-4","14:3","<font align = left>    Stamina:    <font align = center><font color = #6699CC>[src.Stamina.Value]/[src.Stamina.Max] <font color = #99CCFF>([round(src.Stamina.Regen+src.Stamina.RegenBonus)])",192),
										new/obj/STAT_DISPLAY(src.client,"14","13:-3","<font align = center><font color = #CCCCCC>Combat Stats",192),
										new/obj/HUD/CHARACTER_INFO/DISPLAYS/STRENGTH(src.client,"14","12:4",null),
										"Strength" = new/obj/STAT_DISPLAY(src.client,"15:-4","12:4","<font align = left>    Strength:    <font align = center><font color = #6699CC>[src.Strength.Level] <font color = #99CCFF>(+[src.Strength.Bonus])",192),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/STR_PLUS(src.client,"18:16","12:3",null),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/STR_MINUS(src.client,"19:-8","12:3",null),
										new/obj/HUD/CHARACTER_INFO/DISPLAYS/DURABILITY(src.client,"14","12:-16",null),
										"Durability" = new/obj/STAT_DISPLAY(src.client,"15:-4","12:-15","<font align = left>    Durability:    <font align = center><font color = #6699CC>[src.Durability.Level] <font color = #99CCFF>(+[src.Durability.Bonus])",192),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/DUR_PLUS(src.client,"18:16","12:-17",null),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/DUR_MINUS(src.client,"19:-8","12:-17",null),
										new/obj/HUD/CHARACTER_INFO/DISPLAYS/FOCUS(src.client,"14","12:-36",null),
										"Control" = new/obj/STAT_DISPLAY(src.client,"15:-4","11:-3","<font align = left>    Control:    <font align = center><font color = #6699CC>[src.Control.Level] <font color = #99CCFF>(+[src.Control.Bonus])",192),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/FOC_PLUS(src.client,"18:16","12:-37",null),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/FOC_MINUS(src.client,"19:-8","12:-37",null),
										new/obj/HUD/CHARACTER_INFO/DISPLAYS/WILLPOWER(src.client,"14","12:-56",null),
										"Capacity" = new/obj/STAT_DISPLAY(src.client,"15:-4","11:-23","<font align = left>    Capacity:    <font align = center><font color = #6699CC>[src.Capacity.Level] <font color = #99CCFF>(+[src.Capacity.Bonus])",192),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/WIL_PLUS(src.client,"18:16","10:7",null),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/WIL_MINUS(src.client,"19:-8","10:7",null),
										new/obj/HUD/CHARACTER_INFO/DISPLAYS/INTELLIGENCE(src.client,"14","12:-76",null),
										"Intelligence" = new/obj/STAT_DISPLAY(src.client,"15:-4","10:-11","<font align = left>    Intelligence:    <font align = center><font color = #6699CC>[src.Intelligence.Level] <font color = #99CCFF>(+[src.Intelligence.Bonus])",192),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/INT_PLUS(src.client,"18:16","10:-13",null),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/INT_MINUS(src.client,"19:-8","10:-13",null),
										new/obj/HUD/CHARACTER_INFO/DISPLAYS/RESISTANCE(src.client,"14","12:-96",null),
										"Resistance" = new/obj/STAT_DISPLAY(src.client,"15:-4","10:-30","<font align = left>    Resistance:    <font align = center><font color = #6699CC>[src.Resistance.Level] <font color = #99CCFF>(+[src.Resistance.Bonus])",192),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/RES_PLUS(src.client,"18:16","10:-33",null),
										new/obj/HUD/CHARACTER_INFO/STATSBUTTONS/RES_MINUS(src.client,"19:-8","10:-33",null),
										"StatPoints" = new/obj/STAT_DISPLAY(src.client,"14","8:6","<font align = center>Total Stat Points:    <font color = #6699CC>[src.statpoints]",192),
										new/obj/HUD/CHARACTER_INFO/BUTTONS/RESET_BUTTON(src.client,"16","7:6",null),
										new/obj/HUD/CHARACTER_INFO/BUTTONS/EXIT_BUTTON(src.client,19,17,null),
										new/obj/HUD/CHARACTER_INFO/BUTTONS/DONE_BUTTON(src.client,"17","7:6",null))

				CharacterInfo()
					if(src.InfoOpen)
						src.InfoOpen = FALSE

						var/mob/Combative/Player/M = usr
						if(M.SPBank)
							for(var/i = 1, i <= M.SPBank.len, i ++)
								var/obj/STAT_DISPLAY/O = M.CharacterInfo["[M.SPBank[i]]"]
								for(var/Stat/S in M.Stats)
									if(S.Name == "[M.SPBank[i]]")
										M.LevelStat(S.Name, S.Value)
										O.Update("<font align = left>    [S.Name]:    <font align = center><font color = #6699CC>[S.Level]    <font color = #99CCFF>(+[S.Bonus])")
										S.Value = 0
							M.SPBank = null

						var/list/AStats = list(src.CharacterInfo["Name"],src.CharacterInfo["Level"],src.CharacterInfo["Trait"],src.CharacterInfo["Clan"],src.CharacterInfo["Health"],src.CharacterInfo["Chakra"],src.CharacterInfo["Stamina"],src.CharacterInfo["Strength"], src.CharacterInfo["Durability"], src.CharacterInfo["Control"], src.CharacterInfo["Capacity"], src.CharacterInfo["Intelligence"], src.CharacterInfo["Resistance"], src.CharacterInfo["StatPoints"])
						for(var/obj/C in src.CharacterInfo + AStats)
							animate(C, alpha = 0, 5)
						spawn(4)
							for(var/O in src.CharacterInfo + AStats)
								src.client.screen -= O
					else
						src.InfoOpen = TRUE
						var/list/AStats = list(src.CharacterInfo["Name"],src.CharacterInfo["Level"],src.CharacterInfo["Trait"],src.CharacterInfo["Clan"],src.CharacterInfo["Health"],src.CharacterInfo["Chakra"],src.CharacterInfo["Stamina"],src.CharacterInfo["Strength"], src.CharacterInfo["Durability"], src.CharacterInfo["Control"], src.CharacterInfo["Capacity"], src.CharacterInfo["Intelligence"], src.CharacterInfo["Resistance"], src.CharacterInfo["StatPoints"])
						for(var/obj/O in src.CharacterInfo + AStats)
							animate(O, alpha = 200, 5)
							src.client.screen += O

				Inventory()
					if(src.InventoryOpen)
						src.InventoryOpen = FALSE
						//var/mob/Combative/Player/M = usr
						var/list/Descr = list(src.Inventory["Name"],src.Inventory["Description"],src.Inventory["Money"])
						for(var/obj/C in src.Inventory + Descr)
							animate(C, alpha = 0, 5)
						spawn(4)
							for(var/O in src.Inventory + Descr)
								src.client.screen -= O
					else
						src.InventoryOpen = TRUE
						var/list/Descr = list(src.Inventory["Name"],src.Inventory["Description"],src.Inventory["Money"])
						for(var/obj/O in src.Inventory + Descr)
							animate(O, alpha = 200, 5)
							src.client.screen += O

				Jutsu()
					var/mob/Combative/Player/M = usr

					if(src.JutsuOpen)
						src.JutsuOpen = FALSE
						var/list/Descr = list(M.JutsuBox["Name"],M.JutsuBox["Description"],M.JutsuBox["Mastery"])
						M.jname = ""
						M.jdesc = ""
						var/obj/DESCRIPTIONTEXT/N = M.JutsuBox["Name"]
						N.Update("<font align = top><font align = left>Name:")
						var/obj/DESCRIPTIONTEXT/D = M.JutsuBox["Description"]
						D.Update("<font align = top><font align = left>Description:	")
						var/obj/DESCRIPTIONTEXT/MA = M.JutsuBox["Mastery"]
						MA.Update("<font align = top><font align = left>Mastery:	")
						for(var/obj/C in M.JutsuBox + Descr)
							animate(C, alpha = 0, 5)
						spawn(4)
							for(var/O in src.JutsuBox + Descr)
								M.client.screen -= O
					else
						src.JutsuOpen = TRUE
						var/list/Descr = list(M.JutsuBox["Name"],M.JutsuBox["Description"],M.JutsuBox["Mastery"])
						for(var/obj/O in M.JutsuBox + Descr)
							animate(O, alpha = 200, 5)
							M.client.screen += O
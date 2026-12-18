#define DEBUG
#define VersionNumber  "0.00"

world
	fps = 20
	hub = "Gold94.NinjaOnline"
	view = "29x20"
	mob = /mob/Combative/Player

	New()
		..()
		name = "Ninja Online v[VersionNumber]"
		Movement()

	Del()
		for(var/mob/Combative/Player/P in world)
			del P

var
	list/MovingMobs = list()
	list/Players = list()
	list/RegenList = list()

proc
	Movement()
		set waitfor = 0
		var/i, d, len
		var/mob/Combative/M
		for()
			if(length(MovingMobs))
				len = MovingMobs.len
				for(i = 1, i<= len, i++)
					M = MovingMobs[i]
					if(!M || !(d = M.KeyDir))
						MovingMobs.Cut(i, i+1)
						i--; len--; continue
					if(!M.Busy.len)
						if((d & 3) == 3)
							d &= ~3
						if((d & 12) == 12)
							d &= ~12
						if(d)
							if(M.slowed == 1&&M.Running==TRUE)
								M.step_size = M.step_size/2
							if(M.canmove)
								step(M, d, M.step_size)
			sleep(TICK)
	Regeneration()

client
	fps = 100
	mouse_pointer_icon = 'Cursor.dmi'

mob
	Combative
		Player
			Login()
				..()
				src << "<center>\[Server Info] <b>Loading, Please Wait..."
				src.canmove = 0
				src.icon = 'M_White.dmi'
				src.underlays += 'Shadow.dmi'
				src.overlays += 'Shorts-Navy.dmi'

				src.loc = locate(76,74,1)
		/*		var
					NewName

				name = ""
				while(length(name) <= 0)
					NewName = input("What would you like your name to be?","",src.name)as text
					if(length(NewName))
						name = NewName
*/
				world << "<center>\[Server Info] <b>[src.name]</b> has logged on.</center>"
				spawn(1)
					src << "<font color = #6699CC><b><u>Controls</u></b>:</br><b>W,A,S,D</b><font color = #FFFFFF> - Movement</br><b><font color = #6699CC>Shift + W,A,S,D</b><font color = #FFFFFF> - Run</br><b><font color = #6699CC>Spacebar</b><font color = #FFFFFF> - Dash</br><b><font color = #6699CC>Right Click + Spacebar</b><font color = #FFFFFF> - Backdash</br><b><font color = #6699CC>Right Click</b><font color = #FFFFFF> - Guard</br><b><font color = #6699CC>Left Click</b><font color = #FFFFFF> - Primary Attack / Jutsu Activate"
					world << "<center>\[Server Info] <b>[src.name]</b> has logged on.</center>"
				BuildHUD()

				BuildCharacterInfo()
				BuildInventory()
				BuildJutsu()

				Health_Regen(src)
				Chakra_Regen(src)
				Stamina_Regen(src)
				spawn(10)
					src << "<center>\[Server Info] <b>Loading Complete."
					src.canmove = 1


			Logout()
				del src
				..()

obj
	var
		frontstand = 0
	New()
		..()
		Moved()
	ACADEMY
		icon = 'Fire_Academy.dmi'
		BUILDING
			icon_state = ""
			bound_x = 40
			bound_y = 98
			bound_height = 386
			bound_width = 603
			layer = 4
			standing = 1
		ROOF_FENCE
			icon_state = "roof-fence"
			bound_x = 40
			bound_y = 98
			bound_height = 386
			bound_width = 603
			layer = 5
			standing = 1
		ROOF_BUILDING
			icon_state = "roof-building"
			bound_y = 98
			bound_height = 386
			bound_width = 603
			layer = 5
			standing = 1
		SHADOW
			icon_state = "shadow"
			layer = MOB_LAYER -1
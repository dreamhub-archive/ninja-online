/*
Notes:
*/

client
	New()
		..()

	North()
	South()
	East()
	West()
	Northeast()
	Northwest()
	Southeast()
	Southwest()

atom
	movable
		step_size = 4
		var
			Running = FALSE
			runlevel = 1
			Dashing = FALSE
			SelfDense = 0
			tmp
				list/CrossedBounds = list()
				move_disabled = FALSE
				SpeedSlow = 0
				KeyDir = 0
				moveloop = 0

		Cross(atom/movable/O)
			. = !(density && O.SelfDense)
		proc
			Run()
				if(icon_state == "handseals")
					icon_state = "handseals"
				else
					icon_state = "run"

				step_size = (runlevel+8)

		verb
			KeyDir(dirs as num, pressed as num)
				set instant = 1
				set hidden = 1
				if(dirs & (dirs-1))
					return
				if(pressed)
					KeyDir |= dirs
					MovingMobs[src] = 1
				else
					KeyDir &= ~dirs

			RunToggle(pressed as num)
				set instant = 1
				set hidden = 1
				if(!src:Busy.len)
					if(pressed)
						Running=TRUE
						Run()
					else
						Running=FALSE
						icon_state = ""
						step_size = 4

			Dash(pressed as num)
				set instant = 1
				set hidden = 1
				var/mob/Combative/Player/P = src
				if(istype(P, /mob/Combative/)&&P.Busy.len)
					if(P.Busy.Find("Block"))
						if(pressed&&Dashing==FALSE)
							var/dist = 0
							var/dashcost = 15
							if(P.Stamina.Value >= dashcost)
								Dashing = TRUE
								P.ModStamina(dashcost, null, 0, 1)
								P.Busy += "Dash"
								P.dir = turn(P.dir, -180)
								while(dist <= 8)
									icon_state = "backdash"
									var/obj/effects/dashfx/d = new(P)
									d.dir = src.dir
									var/obj/afterimage/a = new(P)
									a.dir = P.dir
									step(P, P.dir, Cardinal.Find(P.dir) ? 16+P.runlevel : 12+P.runlevel)
									dist += 1
									sleep(TICK)
								P.Busy -= "Dash"
								P.dir = turn(P.dir, -180)
								P.Block(P,0)
								spawn(10)
									P.Dashing = FALSE

						else
							if(P.Running==TRUE)
								Run()
							else
								P.icon_state = ""
								P.step_size = 4
					else
						return
				if(pressed&&Dashing==FALSE)
					var/dist = 0
					var/dashcost = 15
					if(P.Stamina.Value >= dashcost)
						Dashing = TRUE
						P.ModStamina(dashcost, null, 0, 1)
						P.Busy += "Dash"
						while(dist <= 8)
							icon_state = "dash"
							var/obj/effects/dashfx/d = new(P)
							d.dir = P.dir
							var/obj/afterimage/a = new(P)
							a.dir = P.dir
							step(P, P.dir, Cardinal.Find(P.dir) ? 16+P.runlevel : 12+P.runlevel)
							dist += 1
							sleep(TICK)
						P.Busy -= "Dash"
						if(Running==TRUE)
							Run()
						else
							P.icon_state = ""
							P.step_size = 4
						spawn(10)
							P.Dashing = FALSE
				else
					if(P.Running==TRUE)
						Run()
					else
						P.icon_state = ""
						P.step_size = 4
obj
	afterimage
		New(mob/m)
			..()
			if(m.dir == SOUTH||m.dir == EAST||m.dir == WEST||m.dir == SOUTHEAST||m.dir == SOUTHWEST)
				src.layer = MOB_LAYER-10
			if(m.dir == NORTH||m.dir == NORTHEAST||m.dir == NORTHWEST)
				src.layer = MOB_LAYER+10
		//	src.appearance = m.appearance
			src.underlays -= 'Shadow.dmi'
			src.loc = m.loc
			src.step_x = m.step_x
			src.step_y = m.step_y
			animate(src, alpha = 5, 5)
			spawn(5)
				src.loc = null

	effects
		dashfx
			icon = 'Dash1.dmi'
			pixel_x = 22
			pixel_y = 13
			New(mob/m)
				..()
				src.layer = m.layer + (m.dir == NORTH || m.dir == SOUTH ? -0.0001 : 0.0001)
				if(m.dir == NORTH || m.dir == SOUTH)
					src.pixel_x -= 3
				src.loc = m.loc
				src.step_x = m.step_x
				src.step_y = m.step_y
				animate(src, alpha = 5, 5)
				spawn(5)
					src.loc = null




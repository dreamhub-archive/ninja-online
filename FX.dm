mob
	Combative
		Replacement(mob/Combative/P)
			for(var/obj/marker/M in world)
				if(M.oowner == P)
					var/obj/FX/SMOKE_POOF/S = new()
					S.loc = P.loc
					S.layer = P.layer+=1
					S.step_x = P.step_x
					S.step_y = P.step_y
					S.pixel_x = -16
					S.pixel_y = -16
					spawn(3)
						var/obj/FX/LOG/L = new(P)
						L.loc = S.loc
						L.step_x = S.step_x
						L.step_y = S.step_y
						P.loc = M.loc
						P.canmove = 1
						P.bodyreplacing = FALSE
						del(M)
						return 0
obj
	FX
		COMBAT_DAMAGE
			layer = MOB_LAYER+1000
			New(mob/Combative/M, var/lloc, var/damage, var/color)
				..()
				loc = lloc
				maptext_width = 80
				maptext = "<font size = 2><font face = Arial><font color = #[color]>[damage]"
				new/obj/FX/OUTLINE(1, 0, src)
				new/obj/FX/OUTLINE(-1, 0, src)
				new/obj/FX/OUTLINE(0, 1, src)
				new/obj/FX/OUTLINE(0, -1, src)
				step_x = M.step_x+40
				step_y = M.step_y+40
				animate(src,alpha = 0, 7)
				spawn(1)
					step_y += 1
					spawn(1)
						step_y += 1
						spawn(1)
							step_y += 1
							spawn(1)
								step_y += 1
								spawn(1)
									step_y += 1
									spawn(2)
										del(src)
		OUTLINE
			layer = MOB_LAYER+999
			New(px,py,obj/FX/main)
				..()
				appearance = main.appearance
				color = rgb(0,0,0)

				pixel_x = px
				pixel_y = py
				main.underlays += src
				animate(src,alpha = 0, 6)

		HIT
			icon = 'Hit.dmi'
			layer = MOB_LAYER+900
			New(mob/Combative/M)
				..()
				loc = M.loc
				step_x = M.step_x
				step_y = M.step_y
				pixel_x = rand(-4,4)
				pixel_y = rand(-4,4)
				spawn(5)
					del(src)

		CRIT_HIT
			icon = 'CritHit.dmi'
			layer = MOB_LAYER+900
			New(mob/Combative/M)
				..()
				loc = M.loc
				step_x = M.step_x
				step_y = M.step_y
				pixel_x = rand(-4,4)
				pixel_y = rand(-4,4)
				spawn(5)
					del(src)

		CLONE
			density = 1

			New(mob/Combative/M)
				..()
				spawn(3)
					appearance = M.appearance
					bound_x = M.bound_x
					bound_y = M.bound_y
					bound_width = M.bound_width
					bound_height = M.bound_height
					dir = M.dir
					layer = M.layer
					spawn(10)
						icon_state = ""
					spawn(200)
						var/obj/FX/SMOKE_POOF/S = new()
						S.loc = src.loc
						S.step_x = src.step_x
						S.step_y = src.step_y
						spawn(2.5)
							del(src)

		SMOKE_POOF
			icon = 'Replacement_Smoke.dmi'
			layer = MOB_LAYER+100
			New()
				..()
				pixel_x = -16
				pixel_y = -16
				spawn(8)
					del(src)

		LOG
			icon = 'Replacements.dmi'
			icon_state = ""
			density = 1
			bound_x = 17
			bound_y = 7
			bound_width = 32
			bound_height = 14
			New(mob/Combative/M)
				..()
				if(M.substitution == null)
					icon_state = "log"
				spawn(1)
					step_y = -1
					spawn(1)
						step_y = -2
						spawn(1)
							step_y = -3
							spawn(1)
								if(M.substitution == null)
									icon_state = "log_f"
				spawn(200)
					animate(src,alpha=0,8)
					spawn(8)
						del(src)

		DAZEPUNCH
			DAZEFX
				icon = 'DazeFX.dmi'
				layer = MOB_LAYER+101
				New(mob/Combative/M, var/timer)
					..()
					loc = M.loc
					step_x = M.step_x
					step_y = M.step_y
					spawn(timer)
						del(src)
			DAZEHIT
				icon = 'DazeHit.dmi'
				layer = MOB_LAYER+100
				New(mob/Combative/M)
					..()
					loc = M.loc
					step_x = M.step_x
					step_y = M.step_y
					spawn(6)
						del(src)



mob
	proc
		Replacement(mob/Combative/Player/P)
		call_fade_in(cr, cg, cb,time2delay)
		call_fade_out(cr, cg, cb,time2delay)
		darkoverlay()
		removedark()
	call_fade_in(cr, cg, cb,time2delay)
		var/obj/fade_obj/fade = new()
		fade.owner = src
		fade.set_color(cr,cg,cb)
		src.client.screen.Add(fade)
		for(fade in client.screen) fade.fade_in(time2delay)

	call_fade_out(cr, cg, cb,time2delay)
		var/obj/fade_obj/fade = new()
		fade.owner = src
		fade.set_color(cr,cg,cb)
		src.client.screen.Add(fade)
		for(fade in client.screen) fade.fade_out(time2delay)
	darkoverlay()
		var/obj/DarkOverlay/d = new()
		d.owner = src
		src.client.screen.Add(d)
	removedark()
		for(var/obj/DarkOverlay/d in client.screen)
			del(d)
obj
	DarkOverlay
		icon = 'darkness.dmi'
		screen_loc = "SOUTHWEST to NORTHEAST"
		var/mob/owner
		proc
			add_to_screen()

		add_to_screen()
			for(src in owner.client.screen)
				del src
			owner.client.screen.Add(src)

obj/fade_obj
	icon = 'fade.dmi'
	screen_loc = "SOUTHWEST to NORTHEAST"
	var/mob/owner
	proc
		set_color(cr, cg, cb)
		fade_in()
		fade_out()
		add_to_screen()

	fade_in(time_delay)
		if(owner.client)
			src.alpha = 0 ; animate(src,alpha = 255,time = time_delay)
			spawn(time_delay) del(src)

	fade_out(time_delay)
		if(owner.client)
			src.alpha = 255 ; animate(src,alpha = 0,time = time_delay)
			spawn(time_delay) del(src)

	set_color(cr, cg, cb)
		color = rgb(cr, cg, cb)

	add_to_screen()
		for(src in owner.client.screen)
			del src
		owner.client.screen.Add(src)

mob/verb
	fade()
		src.call_fade_out(1,1,1,20)
		//src.call_fade_out(245,90,90,20)
	fade_in()
		src.call_fade_in(1,1,1,20)
		//src.call_fade_in(245,90,90,20)
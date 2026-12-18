atom
	movable
		var
			standing = 0
			tmp
				old_layer
				old_standing_layer

		proc
			Moved()
				if(standing)
					if(layer!=old_layer-old_standing_layer)
						old_layer = layer
					old_standing_layer = ((src.y-1)*TILE_SIZE+step_y+bound_y)/(world.maxy*TILE_SIZE-1)
					layer = old_layer-old_standing_layer
					//if(istype(src, /mob/))
					//	var/mob/M = src
					//	if(M.NameTag)
					//		M.NameTag.layer = M.layer

		New()
			. = ..()
			if(standing)
				if(istype(src, /obj/) && !src:frontstand)
					old_standing_layer = ((src.y-1)*TILE_SIZE+step_y+bound_y+(bound_height-2))/(world.maxy*TILE_SIZE-1)
				else
					old_standing_layer = ((src.y-1)*TILE_SIZE+step_y+bound_y)/(world.maxy*TILE_SIZE)
					old_layer = layer
					layer -= old_standing_layer

		Move()
			. = ..()
			if(.)
				Moved()

mob
	standing = 1
	New()
		..()
		spawn()
			if(!client)
				var/lastloc = src.loc
				var/laststep = src.step_x
				density = 0
				src.loc = null
				src.Move(lastloc)
				src.step_x = laststep
				src.density = 1
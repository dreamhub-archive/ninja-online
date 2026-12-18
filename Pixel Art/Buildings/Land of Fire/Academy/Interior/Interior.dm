area
	WARPS
		LAND_OF_FIRE
			ACADEMY
				Entrance
					Entered(mob/M)
						if(istype(M,/mob/Combative/Player))
							var/mob/Combative/Player/user = M
							user.canmove = 0
							user.call_fade_in(1,1,1,16)
							sleep(8)
							user.loc=locate(49,42,2)
							user.Moved()
							user.call_fade_out(1,1,1,16)
							user.canmove = 1
							return ..()
				Exit
					Entered(mob/M)
						if(istype(M,/mob/Combative/Player))
							var/mob/Combative/Player/user = M
							user.canmove = 0
							user.call_fade_in(1,1,1,16)
							sleep(8)
							user.loc=locate(69,81,1)
							user.Moved()
							user.call_fade_out(1,1,1,16)
							user.canmove = 1
							return ..()
			Classrooms
				Room_1
					Entrance
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(3,64,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
					Exit
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(41,59,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
				Room_2
					Entrance
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(3,36,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
					Exit
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(47,59,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
				Room_3
					Entrance
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(34,27,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
					Exit
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(52,59,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
				Room_4
					Entrance
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(67,26,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
					Exit
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(58,59,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()

				Room_5
					Entrance
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(86,56,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
					Exit
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(64,65,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()

				Room_6
					Entrance
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(100,88,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
					Exit
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(68,65,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()

				Room_7
					Entrance
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(92,118 ,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
					Exit
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(72,65,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()

				Room_8
					Entrance
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(50,128,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
					Exit
						Entered(mob/M)
							if(istype(M,/mob/Combative/Player))
								var/mob/Combative/Player/user = M
								user.canmove = 0
								user.call_fade_in(1,1,1,16)
								sleep(8)
								user.loc=locate(76,65,2)
								user.Moved()
								user.call_fade_out(1,1,1,16)
								user.canmove = 1
								return ..()
turf
	DARK
		icon = 'darkness.dmi'
		opacity = 1
		density = 1
turf
	ACADEMY
		INTERIOR
			Flooring
				icon = 'Flooring.dmi'
				floor
					icon_state = ""
				stairs
					icon_state = "stairs"
			Doorway
				icon = 'Door.dmi'
			Entrance
				icon = 'Entrance.dmi'
			WallShadow
				icon = 'WallShadow.dmi'
obj
	ACADEMY
		INTERIOR
			FireSymbol
				icon = 'Fire_Symbol.dmi'
				layer = 5
			Bookshelf
				icon = 'Bookshelf.dmi'
				standing = 1
				layer = 4
				bound_y = 8
			BookshelfNorth
				icon = 'Bookshelf.dmi'
				icon_state = "back"
				standing = 1
				layer = 4
				bound_y = 8
			Scrollshelves
				icon = 'Bookshelf.dmi'
				standing = 1
				layer = 4
				bound_y = 12
				Ninjutsu
					icon_state = "ninjutsu"
				Genjutsu
					icon_state = "genjutsu"
				Taijutsu
					icon_state = "taijutsu"
				Katon
					icon_state = "katon"
				Suiton
					icon_state = "suiton"
				Raiton
					icon_state = "raiton"
				Doton
					icon_state = "doton"
				Fuuton
					icon_state = "fuuton"

				NinjutsuBack
					icon_state = "ninback"
				GenjutsuBack
					icon_state = "genback"
				TaijutsuBack
					icon_state = "taiback"
				KatonBack
					icon_state = "katback"
				SuitonBack
					icon_state = "suiback"
				RaitonBack
					icon_state = "raiback"
				DotonBack
					icon_state = "dotback"
				FuutonBack
					icon_state = "fuuback"
			Chalkboard
				icon = 'Chalkboard.dmi'
				layer = 5
			Chairs
				icon = 'Chairs.dmi'
				North
					icon_state = "back"
					standing = 1
					layer = 4
					bound_y = 18
					bound_height = 41
				South
					icon_state = "front"
					standing = 1
					layer = 4
					bound_y = 25
					bound_height = 41
			Walls
				icon = 'Walls.dmi'
				standing = 1
				layer = 4
				_1
					icon_state = "1"
					bound_y = 29
					bound_height = 70
				_2
					icon_state = "2"
					bound_y = 29
					bound_height = 70
				_3
					icon_state = "3"
					bound_y = 29
					bound_height = 70
				_4
					icon_state = "4"
					layer = 5
				_5
					icon_state = "5"
					layer = 5
				_6
					icon_state = "6"
					layer = 5
				_7
					icon_state = "7"
					layer = 5
				_8
					icon_state = "8"
					layer = 5
				_9
					icon_state = "9"
					layer = 5
				_10
					icon_state = "10"
					layer = 5
				_11
					icon_state = "11"
					layer = 5
				_12
					icon_state = "12"
					layer = 5
				_13
					icon_state = "13"
					layer = 5
				_14
					icon_state = "14"
					layer = 5
				_15
					icon_state = "15"
					layer = 5
				_16
					icon_state = "16"
					bound_y = 29
					bound_height = 70
				_17
					icon_state = "17"
					bound_y = 50
					bound_height = 70
			Desks
				standing = 1
				layer = 4
				Student
					icon = 'Desk.dmi'
					bound_y = 4
					bound_height = 35
				Teacher
					icon = 'Teacher_Desk.dmi'
					bound_y = 80
					bound_height = 63
				TeacherNorth
					icon = 'Teacher_Desk.dmi'
					icon_state = "north"
					bound_y = 80
					bound_height = 63
			TeacherSHADOW
				icon = 'Teacher_Desk.dmi'
				icon_state = "shadow"
mob
	Combative
		Player
			var/hpdecrease = 0
			verb
				Mute(mob/Combative/Player/m in world, n as num, t as text)
					var/a
					if(n == 1)
						a = "minute"
					else
						a = "minutes"
					if(m)
						m.muted = 1
						m.mutedperiod = n
						world << "[m] has been muted by [usr] for [n] [a] for [t]."
						MuteCheck(m)

				View(t as text)
					if(src.muted)
						src << "<center><b>You are muted</b> ([src.mutedperiod] mins remaining)"
						return
					else
						view() << "\[<u>View</u>] <b>[src]</b>: [t]"

				WorldChat(t as text)
					if(src.muted)
						src << "<center><b>You are muted</b> ([src.mutedperiod] mins remaining)"
						return
					else
						world << "\[<u>World</u>] <b>[src]</b>: [t]"

				Self_Level_Up()
					LevelUp(src, "Level")

			proc
				MuteCheck(mob/Combative/Player/m)
					if(m&&m.muted)
						if(m.mutedperiod >= 1)
							m.mutedperiod -= 1
							spawn(600)
								MuteCheck(m)
						else
							if(m.mutedperiod == 0)
								m.mutedperiod = 0
								m.muted = 0
								world << "[m] has been automatically unmuted."


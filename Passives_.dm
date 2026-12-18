/*
Notes:

Nin/Tai/Gen:
	Knowledge Passives - Are used to help learn new Jutsu and techniques related to the type of knowledge.
	Mastery Passives - Are used to increase the power of said jutsu.


*/

Passive
	var
		Level
		Max
		Name

		Probability
		SelfLevel = FALSE

	New(l, m, n, p)
		if(l)
			Level = l
		if(m)
			Max = m
		if(n)
			Name = "[n]"
		if(p)
			Probability = p
		if(!p)
			SelfLevel = TRUE

mob
	Combative
		var
			list/Passives = list()
			Passive
				//CLANS

				//	UCHIHA
				SharinganMastery = new(1, 100, "Sharingan Mastery", 50)


				//	HYUUGA
				ByakuganMastery = new(1, 100, "Byakugan Mastery", 50)


				//	TAIJUTSU
				TaiKnowledge = new(1, 100000, "Taijutsu Knowledge", 60)
				TaiMastery = new(1, 100, "Taijutsu Mastery", 40)

				Swift = new(1, 10, "Swift Strike", 20)
				CriticalStrike = new(1, 30, "Critical Strike", 15)
				DoubleStrike = new(1,25, "Double Strike", 25)

				PumpUp = new(1, 50, "Pump Up", 70)
				GuardStr = new(1, 10, "Guard Strength", 45)
				Pierce = new(1, 5, "Armor Pierce", 30)

				//	NINJUTSU
				NinKnowledge = new(1, 100000, "Ninjutsu Knowledge", 60)
				NinMastery = new(1, 100, "Ninjutsu Mastery", 40)

				ChakraControl = new(1, 50, "Chakra Control", 30)
				WaterWalk = new(1, 20, "Water Walk", 45)
				ChakraIntensity = new(1, 10, "Chakra Intensity", 25)

				NinjutsuEfficiency = new(1, 50, "Ninjutsu Efficiency", 30)
				HandsealMastery = new(1, 10, "Handseal Mastery", 40)

				//	GENJUTSU
				GenKnowledge = new(1, 100000, "Genjutsu Knowledge", 60)
				GenMastery = new(1, 100, "Genjutsu Mastery", 40)


				//	KENJUTSU
				KenKnowledge = new(1, 100000, "Kenjutsu Knowledge", 60)
				KenMastery = new(1, 100, "Kenjutsu Mastery", 40)


		New()
			..()
			if(!src.Passives.len)
				src.Passives.Add(src.TaiKnowledge,
								src.TaiMastery,
								src.GuardStr,
								src.Pierce,
								src.PumpUp,
								src.CriticalStrike,
								src.Swift,

								src.NinKnowledge,
								src.NinMastery,
								src.GenKnowledge,
								src.GenMastery,
								src.KenKnowledge,
								src.KenMastery
								)
		proc
			Increase_Passive(mob/Combative/M, Passive, Value, Max)
				for(var/Passive/P in M.Passives)
					if(P.Name == "[Passive]")
						if(P.Level != P.Max)
							P.Level += Value
							if(Max)
								P.Level = P.Max
							if(P.Level >= P.Max)
								P.Level = P.Max

			Decrease_Passive(mob/Combative/M, Passive, Value, Wipe)
				for(var/Passive/P in M.Passives)
					if(P.Name == "[Passive]")
						if(Wipe)
							P.Level = 1
						if(P.Level != 1)
							P.Level -= Value
							if(P.Level <= 1)
								P.Level = 1


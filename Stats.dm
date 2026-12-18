
#define LevelCap 200

Stat
	var
		Exp = 0
		ReqExp = 20
		Level = 1
		Max = 0
		Value = 0
		Name = ""
		Regen = 0
		tmp
			Bonus = 0
			RegenBonus = 0

	New(l, m, n, r)
		if(l)
			Level = l
		if(m)
			Value = m
			Max = m
		if(n)
			Name = "[n]"
		if(r)
			Regen = r

mob
	Combative
		var
			list/Stats = list()
			Stat
				Level    = new(1, null, "Level", null)
				Health   = new(null, 200, "Health", 15)
				Chakra   = new(null, 150, "Chakra", 10)
				Stamina   = new(null, 100, "Stamina", 8.5)
				Strength = new(5, null, "Strength", null)
				Durability = new(5, null, "Durability", null)
				Control = new(5, null, "Control", null)
				Capacity  = new(5, null, "Capacity", null)
				Intelligence = new(5, null, "Intelligence", null)
				Resistance  = new(5, null, "Resistance", null)

		New()
			..()
			if(!src.Stats.len)
				src.Stats.Add(src.Strength,
							src.Durability,
							src.Capacity,
							src.Control,
							src.Resistance,
							src.Intelligence)

		Player
			var
				list/SPBank
				statpoints = 800
			proc
				LevelCheck()
					if(src.Level.Level >= LevelCap)
						src.Level.Level = LevelCap
						return
/*
NOTES:
-----

Every 2 levels the player will recieve 1 Passive Point to distribute among Basic Passives - 100 PP by level 200 from levelling.
Every 4 levels the player will recieve 1 Element Point to distribute among Elemental Passives - 50 EP by level 200 from levelling.
Unique Passives are unlocked via activities, quests and other unique methods.
*/

Passive
	var
		Level
		Max
		Number
		Name
		LvReq
		Description

		is_unique = FALSE

	New(n, na, d, l, m, r, i)
		if(n)
			Number = n
		if(na)
			Name = "[na]"
		if(d)
			Description = "[d]"
		if(l)
			Level = l
		if(m)
			Max = m
		if(r)
			LvReq = r
		if(i)
			is_unique = TRUE

mob
	Combative
		var
			list/Passives = list()
			Passive
			//	Melee Passives
				Acceleration = new(1, "Acceleration", "Increasing this passive will increase the users running speed.", 1, 10, 1, null)
				Swift = new(2, "Swift Strikes", "Increasing this passive increases the users punching speed.", 1, 5, 5, null)
				Critical = new(3, "Critical Strikes", "Increasing this passive increases the users chance of getting critical hits with Melee.", 1, 5, 10, null)
				Pierce = new(4, "Armor Pierce", "Increasing this passive decreases the amount the opponents Durability negates from Melee damage.", 1, 5, 20, null)
				Youth = new(5, "Power of Youth", "Increasing this passive increases the users maximum Stamina.", 1, 10, 45, null)
				Guard = new(6, "Guard Strength", "Increasing this passive increases the amount of strength you have to guard with.", 1, 10, 5, null)

			//	Magic Passives

			//	Illusion Passives

			//	Fire Passives

			//	Water Passives

			//	Lightning Passives

			//	Earth Passives

			//	Wind Passives

			//	Unique Passives
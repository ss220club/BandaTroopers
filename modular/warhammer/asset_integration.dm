/datum/asset/spritesheet/gun_lineart/proc/insert_warhammer_gun_art()
	// The source PR predates the mandatory stats spritesheet. Use each imported gun's own artwork.
	var/list/weapon_states = list("boltpistol", "imperial_launcher", "lasgun", "laspistol", "laspistol_heretic", "lasgun_heretic", "hellgun", "volleygun", "volleygun_hell", "meltagun", "plasmagun", "plasmapistol")
	for(var/weapon_state in weapon_states)
		if(!sprites[weapon_state])
			Insert(weapon_state, icon('icons/obj/items/weapons/guns/guns_by_faction/uscm.dmi', weapon_state))

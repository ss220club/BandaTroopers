/datum/dima_bot/proc/ensure_fire_guards()
	if(!bot || QDELETED(bot))
		return
	for(var/obj/item/item in owned_items())
		if(!isgun(item) || (item in guarded_guns))
			continue
		guarded_guns += item
		RegisterSignal(item, COMSIG_GUN_BEFORE_FIRE, PROC_REF(before_fire))

/datum/dima_bot/proc/before_fire(datum/source, obj/projectile/projectile, atom/target, mob/shooter)
	SIGNAL_HANDLER
	if(shooter != bot || bot.client)
		return
	if(carried_wounded && bot.grab_level == GRAB_CARRY && !istype(source, /obj/item/weapon/gun/pistol) && !istype(source, /obj/item/weapon/gun/revolver))
		return COMPONENT_HARD_CANCEL_GUN_BEFORE_FIRE
	if(working || (haul_target && bot.pulling == haul_target) || (casualty && bot.pulling == casualty) || !safe_firing_line(get_turf(bot), target, TRUE))
		return COMPONENT_HARD_CANCEL_GUN_BEFORE_FIRE

/datum/dima_bot/proc/safe_firing_line(turf/origin, atom/target, projectile_path = FALSE)
	var/turf/destination = get_turf(target)
	if(!origin || !destination || origin.z != destination.z || get_dist(origin, destination) > (projectile_path ? 31 : brain.view_distance + 1))
		return FALSE
	var/list/line = get_line(origin, destination, include_start_atom = FALSE)
	if(length(line) > (projectile_path ? 32 : 12))
		return FALSE
	var/index = 0
	for(var/turf/tile in line)
		index++
		if(tile.density || tile.opacity)
			return projectile_path
		var/list/check_tiles = list(tile)
		if(index > 2)
			for(var/turf/nearby in range(1, tile))
				check_tiles |= nearby
		for(var/turf/check in check_tiles)
			for(var/mob/living/friendly in check)
				if(friendly != bot && friendly.stat != DEAD && (friendly == commander || brain.faction_check(friendly)))
					return FALSE
	return TRUE

/datum/dima_bot/proc/flank(atom/target)
	if(order == "hold" || !target || !bot)
		return FALSE
	var/direction = get_dir(bot, target)
	var/turf/origin = get_turf(bot)
	for(var/distance in 1 to 3)
		for(var/side in list(90, -90))
			var/turf/candidate = origin
			for(var/step in 1 to distance)
				candidate = get_step(candidate, turn(direction, side))
				if(!candidate)
					break
			if(!istype(candidate, /turf/open) || candidate.density || istype(candidate, /turf/open/space))
				continue
			if(order == "guard" && (!guard_center || get_dist(candidate, guard_center) > 5))
				continue
			if(safe_firing_line(candidate, target))
				return move_for_order(candidate)
	return FALSE

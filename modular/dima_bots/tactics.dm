/datum/dima_bot
	var/list/visible_threats = list()
	var/next_threat_scan = 0
	var/last_threat_seen = 0
	var/turf/retreat_origin
	var/retreat_active = FALSE
	var/retreat_severity = 0
	var/next_retreat_step = 0
	var/next_retreat_line = 0
	var/orders_blocked = FALSE
	var/wait_reason

/datum/dima_bot/proc/scan_visible_threats()
	if(world.time < next_threat_scan)
		return visible_threats
	next_threat_scan = world.time + 0.5 SECONDS
	visible_threats.Cut()
	for(var/mob/living/enemy in view(brain.view_distance, bot))
		if(enemy == bot || enemy.stat != CONSCIOUS || enemy.invisibility > bot.see_invisible || brain.faction_check(enemy))
			continue
		if(HAS_TRAIT(enemy, TRAIT_CLOAKED) && get_dist(bot, enemy) > brain.cloak_visible_range)
			continue
		visible_threats += enemy
		if(length(visible_threats) >= 32)
			break
	if(length(visible_threats))
		last_threat_seen = world.time
	return visible_threats

/datum/dima_bot/proc/reset_tactics()
	retreat_origin = null
	retreat_active = FALSE
	retreat_severity = 0
	next_retreat_step = 0
	orders_blocked = FALSE
	wait_reason = null

/datum/dima_bot/proc/tactical_movement_needed()
	if(!bot || QDELETED(bot) || bot.client || bot.stat != CONSCIOUS || working || orders_blocked)
		return FALSE
	var/count = length(scan_visible_threats())
	if(order == "hold" && count <= 6)
		return FALSE
	return count > 0 || retreat_active

/datum/dima_bot/proc/tactical_tile_valid(turf/tile)
	if(!istype(tile, /turf/open) || tile.density || istype(tile, /turf/open/space) || !within_orders(tile) || fire_at(tile))
		return FALSE
	var/turf/leash = commander ? get_turf(commander) : retreat_origin
	if(leash && (leash.z != tile.z || get_dist(tile, leash) > 6))
		return FALSE
	for(var/atom/movable/obstacle in tile)
		if(obstacle != bot && (ismob(obstacle) || (obstacle.density && !(obstacle.flags_atom & ON_BORDER))))
			return FALSE
	return TRUE

/datum/dima_bot/proc/retreat_destination()
	var/turf/current = get_turf(bot)
	var/nearest_now = INFINITY
	for(var/mob/living/enemy in visible_threats)
		nearest_now = min(nearest_now, get_dist(current, enemy))
	var/turf/best
	var/best_score = -INFINITY
	for(var/turf/tile in orange(1, current))
		if(!tactical_tile_valid(tile))
			continue
		var/nearest = INFINITY
		var/total = 0
		for(var/mob/living/enemy in visible_threats)
			nearest = min(nearest, get_dist(tile, enemy))
			total += get_dist(tile, enemy)
		if(nearest < nearest_now)
			continue
		var/score = nearest * 20 + total
		if(commander)
			score -= get_dist(tile, commander)
		if(score > best_score)
			best = tile
			best_score = score
	return best

/datum/dima_bot/proc/tactical_return_destination()
	if(tactical_tile_valid(retreat_origin))
		return retreat_origin
	var/turf/best
	var/distance = INFINITY
	var/atom/anchor = commander || bot
	for(var/turf/tile in range(6, anchor))
		if(tactical_tile_valid(tile) && get_dist(tile, retreat_origin) < distance)
			best = tile
			distance = get_dist(tile, retreat_origin)
	return best

/datum/dima_bot/proc/tactical_step()
	if(!tactical_movement_needed())
		return
	var/count = length(visible_threats)
	if(order == "hold" && count > 6)
		order_generation++
		order = commander ? "follow" : "standby"
		brain.hold_position = FALSE
		brain.clear_navigation_path()
		reset_order_navigation()
	if(count >= 3)
		if(!retreat_active)
			retreat_origin = get_turf(bot)
			retreat_active = TRUE
		var/severity = count >= 5 ? 2 : 1
		if(world.time >= next_retreat_line || severity > retreat_severity)
			say_bank(severity == 2 ? "panic" : "retreat")
			next_retreat_line = world.time + 15 SECONDS
		retreat_severity = severity
		wait_reason = "Отхожу от превосходящих сил противника."
		if(world.time < next_retreat_step)
			return
		next_retreat_step = world.time + (severity == 2 ? 0.5 SECONDS : 1.5 SECONDS)
		var/turf/destination = retreat_destination()
		if(destination)
			var/mob/living/enemy = visible_threats[1]
			move_for_order(destination)
			bot.face_atom(enemy)
		else
			order_blocked("Путь отхода перекрыт. Держу позицию и жду приказа.")
		return
	if(count)
		if(brain.current_target && !safe_firing_line(get_turf(bot), brain.current_target))
			flank(brain.current_target)
		wait_reason = "Держу позицию, противник в поле зрения."
		return
	if(retreat_active && world.time - last_threat_seen >= 20 SECONDS)
		var/turf/destination = tactical_return_destination()
		if(!destination)
			order_blocked()
			return
		if(get_dist(bot, destination) <= 1)
			retreat_active = FALSE
			retreat_origin = null
			retreat_severity = 0
			wait_reason = null
			reset_order_navigation()
		else
			wait_reason = "Возвращаюсь на прежнюю позицию."
			move_for_order(destination)

/datum/ai_action/dima_tactics
	name = "Dima Bot Tactical Withdrawal"
	action_flags = ACTION_USING_LEGS

/datum/ai_action/dima_tactics/get_weight(datum/human_ai_brain/brain)
	var/datum/dima_bot/controller = brain.dima_controller
	if(!controller?.tactical_movement_needed())
		return 0
	// Hold against one enemy must not starve casualty rescue (weight 9).
	return length(controller.visible_threats) <= 2 && !controller.retreat_active ? 8 : 12

/datum/ai_action/dima_tactics/trigger_action()
	brain?.dima_controller?.tactical_step()
	return ONGOING_ACTION_COMPLETED

/datum/ai_action/dima_cargo_hands
	name = "Dima Bot Cargo Grip"
	action_flags = ACTION_USING_HANDS

/datum/ai_action/dima_cargo_hands/get_weight(datum/human_ai_brain/brain)
	var/datum/dima_bot/controller = brain.dima_controller
	return ((controller?.haul_target && controller.bot.pulling == controller.haul_target) || (controller?.casualty && controller.bot.pulling == controller.casualty)) ? 100 : 0

/datum/ai_action/dima_cargo_hands/trigger_action()
	return get_weight(brain) ? ONGOING_ACTION_UNFINISHED : ONGOING_ACTION_COMPLETED

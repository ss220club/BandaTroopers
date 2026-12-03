/datum/dima_bot
	var/turf/navigation_position
	var/turf/navigation_goal
	var/navigation_progress_time = 0
	var/navigation_generation = -1
	var/list/navigation_visits = list()

/datum/dima_bot/proc/reset_order_navigation()
	navigation_position = null
	navigation_goal = null
	navigation_progress_time = world.time
	navigation_generation = order_generation
	navigation_visits.Cut()

/datum/dima_bot/proc/order_blocked(reason)
	if(!bot || QDELETED(bot) || order == "hold")
		return FALSE
	orders_blocked = TRUE
	wait_reason = reason || "Путь заблокирован. Жду нового приказа."
	if(reason)
		bot.say(reason)
	else
		say_bank("blocked")
	order_generation++
	bot.resisting = TRUE
	clear_rescue()
	clear_logistics()
	finish_work(null)
	reset_order_navigation()
	return FALSE

/// The stock pathfinder may return TRUE while still calculating; measure progress.
/datum/dima_bot/proc/move_for_order(turf/destination)
	if(!bot || QDELETED(bot) || !destination || destination.z != bot.z)
		return order_blocked("Не могу добраться до цели на этом уровне. Жду нового приказа.")
	if(order == "hold")
		return FALSE
	if(navigation_generation != order_generation)
		reset_order_navigation()
	if(navigation_goal != destination)
		navigation_visits.Cut()
	var/turf/current = get_turf(bot)
	if(current != navigation_position)
		navigation_position = current
		navigation_progress_time = world.time
		var/key = REF(current)
		navigation_visits[key] = (navigation_visits[key] || 0) + 1
		if(navigation_visits[key] >= 5)
			return order_blocked()
		if(length(navigation_visits) > 64)
			navigation_visits.Cut(1, 2)
	navigation_goal = destination
	if(world.time - navigation_progress_time >= 12 SECONDS)
		return order_blocked()
	if(locate(/obj/flamer_fire) in range(6, bot))
		return safe_fire_route(destination)
	return brain.move_to_next_turf(destination)

/datum/dima_bot/proc/fire_at(turf/tile)
	for(var/obj/flamer_fire/fire in tile)
		if(fire.firelevel > 0 && fire.burnlevel > 0)
			return TRUE
	return FALSE

/// Bounded local detour, retaining native collision, door interactions and move delays.
/datum/dima_bot/proc/safe_fire_route(turf/destination)
	var/turf/start = get_turf(bot)
	var/list/queue = list(start)
	var/list/seen = list()
	seen[REF(start)] = TRUE
	var/list/first_steps = list()
	var/turf/best
	var/best_distance = get_dist(start, destination)
	var/index = 1
	while(index <= length(queue) && index <= 169)
		var/turf/current = queue[index++]
		for(var/direction in GLOB.cardinals)
			var/turf/next = get_step(current, direction)
			if(!next || seen[REF(next)] || get_dist(start, next) > 6)
				continue
			seen[REF(next)] = TRUE
			if(!istype(next, /turf/open) || next.density || istype(next, /turf/open/space) || fire_at(next) || !within_orders(next))
				continue
			var/list/blockers = LinkBlocked(bot, current, next, list(bot), TRUE)
			blockers += SSpathfinding.check_special_blockers(bot, next)
			var/blocked = FALSE
			for(var/atom/obstacle as anything in blockers)
				if(obstacle.human_ai_obstacle(bot, brain, direction) == INFINITY)
					blocked = TRUE
					break
			if(blocked)
				continue
			first_steps[REF(next)] = current == start ? next : first_steps[REF(current)]
			if(length(queue) < 169)
				queue += next
			var/distance = get_dist(next, destination)
			if(distance < best_distance)
				best_distance = distance
				best = next
	if(!best)
		return FALSE
	return brain.complete_adjacent_move_to_turf(first_steps[REF(best)])

/datum/ai_action/dima_escape_fire
	name = "Dima Bot Fire Escape"
	action_flags = ACTION_USING_LEGS|ACTION_USING_HANDS

/datum/ai_action/dima_escape_fire/get_weight(datum/human_ai_brain/brain)
	var/datum/dima_bot/controller = brain.dima_controller
	return controller && controller.fire_at(get_turf(controller.bot)) ? 200 : 0

/datum/ai_action/dima_escape_fire/trigger_action()
	var/datum/dima_bot/controller = brain?.dima_controller
	if(!controller || !controller.fire_at(get_turf(controller.bot)))
		return ONGOING_ACTION_COMPLETED
	controller.bot.resisting = TRUE
	for(var/direction in GLOB.cardinals)
		var/turf/next = get_step(controller.bot, direction)
		if(istype(next, /turf/open) && !istype(next, /turf/open/space) && !controller.fire_at(next))
			if(brain.complete_adjacent_move_to_turf(next))
				break
	return ONGOING_ACTION_COMPLETED

/datum/dima_bot
	var/turf/last_hostile_turf
	var/turf/defense_origin
	var/list/reinforcement_targets = list()
	var/reinforcement_index = 1
	var/defense_phase
	var/obj/item/defenses/handheld/sentry/planned_sentry
	var/turf/sentry_stand
	var/turf/sentry_tile
	var/sentry_direction = NORTH

/datum/dima_bot/proc/clear_position_defense()
	defense_origin = null
	reinforcement_targets.Cut()
	reinforcement_index = 1
	defense_phase = null
	planned_sentry = null
	sentry_stand = null
	sentry_tile = null

/datum/dima_bot/proc/remember_visible_hostile()
	var/mob/living/enemy = brain.current_target
	if(enemy && enemy.stat != DEAD && !brain.faction_check(enemy) && (enemy in view(brain.view_distance, bot)))
		last_hostile_turf = get_turf(enemy)

/datum/dima_bot/proc/defense_facing(turf/place)
	if(!last_hostile_turf || place.z != last_hostile_turf.z || place == last_hostile_turf)
		return NORTH
	var/direction = get_dir(place, last_hostile_turf)
	if(direction & NORTH)
		return NORTH
	if(direction & SOUTH)
		return SOUTH
	return direction & EAST ? EAST : WEST

/datum/dima_bot/proc/begin_position_defense()
	clear_position_defense()
	defense_origin = get_turf(bot)
	defense_phase = "wire"
	for(var/obj/structure/barricade/cade in view(5, defense_origin))
		if(cade.can_wire && !cade.is_wired && !istype(cade, /obj/structure/barricade/plasteel))
			reinforcement_targets += cade
			if(length(reinforcement_targets) >= 20)
				break

/datum/dima_bot/proc/sentry_place_clear(turf/open/tile)
	if(!istype(tile, /turf/open) || tile.density || istype(tile, /turf/open/space) || !tile.allow_construction || !within_orders(tile))
		return FALSE
	for(var/atom/movable/obstacle in tile)
		if(obstacle != bot && (ismob(obstacle) || obstacle.density))
			return FALSE
	return TRUE

/datum/dima_bot/proc/plan_sentry_deployment()
	planned_sentry = locate(/obj/item/defenses/handheld/sentry) in owned_items()
	if(!planned_sentry)
		return FALSE
	var/list/candidates = list(get_step(defense_origin, defense_facing(defense_origin)), defense_origin)
	for(var/turf/tile in range(2, defense_origin))
		candidates |= tile
	for(var/turf/tile as anything in candidates)
		if(!sentry_place_clear(tile))
			continue
		var/direction = defense_facing(tile)
		var/turf/stand = get_step(tile, turn(direction, 180))
		if(sentry_place_clear(stand) && get_dist(stand, defense_origin) <= 3)
			sentry_tile = tile
			sentry_stand = stand
			sentry_direction = direction
			return TRUE
	return FALSE

/datum/dima_bot/proc/position_defense_step()
	set waitfor = FALSE
	if(working || role != "technician" || !(order in list("build", "reinforce")) || brain.in_combat || brain.current_target)
		return
	if(!defense_phase)
		begin_position_defense()
	if(defense_phase == "wire")
		var/obj/item/stack/barbed_wire/wire = locate() in owned_items()
		if(!wire || wire.amount <= 0 || reinforcement_index > length(reinforcement_targets))
			defense_phase = "sentry"
			return
		var/obj/structure/barricade/cade = reinforcement_targets[reinforcement_index]
		if(QDELETED(cade) || !cade.can_wire || cade.is_wired || get_dist(cade, defense_origin) > 5)
			reinforcement_index++
			return
		if(!bot.Adjacent(cade))
			move_for_order(get_turf(cade))
			return
		working = TRUE
		pause_hand_actions()
		if(hold_medical_item(wire))
			cade.attackby(wire, bot)
			return_medical_item(wire)
		reinforcement_index++
		working = FALSE
		return
	if(!sentry_tile || !planned_sentry || QDELETED(planned_sentry) || sentry_direction != defense_facing(sentry_tile))
		if(!plan_sentry_deployment())
			finish_work(planned_sentry ? "Нет свободного места для установки турели. Жду нового приказа." : "Укрепление закончено. Переносной турели в снаряжении нет.")
			return
	if(get_turf(bot) != sentry_stand)
		move_for_order(sentry_stand)
		return
	if(!sentry_place_clear(sentry_tile))
		order_blocked("Место для турели занято. Жду нового приказа.")
		return
	working = TRUE
	pause_hand_actions()
	var/generation = order_generation
	var/obj/item/defenses/handheld/sentry/handheld = planned_sentry
	if(hold_medical_item(handheld) && generation == order_generation)
		bot.setDir(sentry_direction)
		handheld.deploy_handheld(bot)
		if(bot && !QDELETED(bot) && !QDELETED(handheld) && generation == order_generation && !handheld.dropped && handheld.TR.placed)
			if(!handheld.TR.turned_on)
				handheld.TR.attack_hand(bot)
			finish_work(handheld.TR.turned_on ? "Турель установлена, позиция укреплена." : "Турель установлена, но включить её не удалось. Проверьте позицию.")
		else if(!QDELETED(handheld) && handheld.dropped)
			return_medical_item(handheld)
			if(generation == order_generation)
				order_blocked("Не удалось установить турель. Жду нового приказа.")
	working = FALSE

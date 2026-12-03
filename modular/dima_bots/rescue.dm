/datum/dima_bot
	var/next_pain_line = 0
	var/next_rescue_scan = 0
	var/next_medical_call = 0
	var/mob/living/carbon/human/casualty
	var/turf/casualty_origin
	var/turf/evacuation_goal
	var/mob/living/carbon/human/nearby_medic
	var/rescue_stage
	var/rescue_deadline = 0
	var/next_aid_attempt = 0

/datum/dima_bot/proc/on_hurt(datum/source, list/damage_data, damage_type)
	SIGNAL_HANDLER
	if(damage_data["damage"] <= 0 || bot.stat != CONSCIOUS || bot.client || world.time < next_pain_line)
		return
	next_pain_line = world.time + 4 SECONDS
	INVOKE_ASYNC(src, PROC_REF(pain_line))

/datum/dima_bot/proc/pain_line()
	if(bot && !QDELETED(bot) && bot.stat == CONSCIOUS)
		var/list/pain_lines = list("Сука!", "Агх!", "Меня задело!", "Сученышь!", "Ааа!") + GLOB.dima_voice_lines["pain_extra"]
		bot.say(pick(pain_lines))

/datum/dima_bot/proc/is_ally(mob/living/carbon/human/human)
	return human && (human.faction == FACTION_MARINE || (human.faction in brain.friendly_factions))

/datum/dima_bot/proc/within_orders(atom/destination)
	if(!destination || bot.z != destination.z)
		return FALSE
	if(order == "hold")
		return get_turf(bot) == get_turf(destination)
	if(order == "reinforce")
		return defense_origin && defense_origin.z == destination.z && get_dist(destination, defense_origin) <= 5
	if(order == "resupply")
		return resupply_center && resupply_center.z == destination.z && get_dist(destination, resupply_center) <= 5
	if(order == "repair")
		return repair_center && repair_center.z == destination.z && get_dist(destination, repair_center) <= 10
	return order != "guard" || (guard_center && guard_center.z == destination.z && get_dist(destination, guard_center) <= 5)

/datum/dima_bot/proc/find_medic(mob/living/carbon/human/patient)
	var/mob/living/carbon/human/nearest
	var/best_distance = 8
	for(var/mob/living/carbon/human/human in view(7, patient))
		if(human == patient || human == bot || human.stat != CONSCIOUS || human.body_position != STANDING_UP || !is_ally(human) || !skillcheck(human, SKILL_MEDICAL, SKILL_MEDICAL_MEDIC))
			continue
		if(get_dist(bot, human) < best_distance && (human in view(brain.view_distance, bot)))
			nearest = human
			best_distance = get_dist(bot, human)
	return nearest

/datum/dima_bot/proc/clear_rescue()
	if(bot && !QDELETED(bot) && bot.pulling == casualty)
		bot.stop_pulling()
	casualty = null
	casualty_origin = null
	evacuation_goal = null
	nearby_medic = null
	rescue_stage = null

/datum/dima_bot/proc/medical_call(list/lines, radio = FALSE)
	if(world.time < next_medical_call)
		return
	next_medical_call = world.time + 10 SECONDS
	var/line = pick(lines)
	bot.say(radio ? ";[line]" : line)

/// Slow, bounded local perception. Healthy soldiers do not scan the entire world.
/datum/dima_bot/proc/update_rescue()
	if(world.time < next_rescue_scan || working || carried_wounded || (order in list("haul", "resupply", "reinforce", "carry_wounded")))
		return
	next_rescue_scan = world.time + 2 SECONDS
	if(casualty && (QDELETED(casualty) || casualty.stat == DEAD || !needs_treatment(casualty) || casualty.z != bot.z || world.time > rescue_deadline))
		clear_rescue()
	if(casualty)
		return
	if(needs_treatment(bot))
		nearby_medic = find_medic(bot)
		if(nearby_medic && (within_orders(nearby_medic) || bot.Adjacent(nearby_medic)))
			rescue_stage = "seek_medic"
			return
	rescue_stage = null
	var/best_distance = brain.view_distance + 1
	for(var/mob/living/carbon/human/human in view(brain.view_distance, bot))
		if(human == bot || human.stat == DEAD || !is_ally(human) || !needs_treatment(human) || (human.stat == CONSCIOUS && human.body_position == STANDING_UP))
			continue
		if(!within_orders(human) && !(order == "hold" && bot.Adjacent(human)))
			continue
		if(get_dist(bot, human) < best_distance)
			casualty = human
			best_distance = get_dist(bot, human)
	if(casualty)
		casualty_origin = get_turf(casualty)
		rescue_deadline = world.time + 45 SECONDS
		rescue_stage = "approach"

/// Pick an actual walkable refuge five tiles from the casualty's incident position.
/// Edges, occupied cells and enemy firing lines are rejected; never forceMove a casualty.
/datum/dima_bot/proc/pick_evacuation_goal()
	var/turf/best
	var/best_score = -INFINITY
	for(var/turf/open/tile in orange(6, casualty_origin))
		if(get_dist(tile, casualty_origin) != 6 || tile.density || istype(tile, /turf/open/space) || !within_orders(tile))
			continue
		var/blocked = FALSE
		for(var/atom/movable/obstacle in tile)
			if(obstacle.density && !(obstacle.flags_atom & ON_BORDER))
				blocked = TRUE
				break
		if(blocked)
			continue
		var/score = -get_dist(bot, tile)
		if(brain.current_target)
			score += get_dist(tile, brain.current_target) * 2
			if(!(tile in view(brain.view_distance, brain.current_target)))
				score += 10
		if(score > best_score)
			best = tile
			best_score = score
	return best

/datum/dima_bot/proc/rescue_step()
	if(rescue_stage == "seek_medic")
		if(!nearby_medic || QDELETED(nearby_medic) || nearby_medic.stat != CONSCIOUS || (!within_orders(nearby_medic) && !bot.Adjacent(nearby_medic)))
			rescue_stage = null
			return
		if(bot.Adjacent(nearby_medic))
			medical_call(list("Санитар я ранен!", "Врач помоги.", "Мне требуется медицинская помощь.", "Меня бы подлатать."))
		else
			move_for_order(get_turf(nearby_medic))
		return
	if(!casualty || QDELETED(casualty) || casualty.stat == DEAD)
		clear_rescue()
		return
	nearby_medic = find_medic(casualty)
	if(nearby_medic && role != "medic")
		if(bot.pulling == casualty)
			bot.stop_pulling()
		medical_call(list("Медик сюда!", "У нас раненный.", "У меня трех сотник,нужен медик!", "Прикрываю лечи."))
		if(!bot.Adjacent(casualty) && order != "hold")
			move_for_order(get_turf(casualty))
		return
	if(!bot.Adjacent(casualty))
		if(order != "hold" && within_orders(casualty))
			move_for_order(get_turf(casualty))
		return
	if(role != "medic" && rescue_stage != "treat")
		medical_call(list("У меня ранненый!", "Мне нужен санитар!", "Врача ко мне!"), TRUE)
		if(!evacuation_goal)
			evacuation_goal = pick_evacuation_goal()
		if(order != "hold" && evacuation_goal && get_dist(casualty, casualty_origin) < 5)
			if(bot.pulling != casualty && !casualty.pulledby)
				pause_hand_actions()
				brain.clear_main_hand()
				bot.start_pulling(casualty)
			if(bot.pulling == casualty)
				move_for_order(evacuation_goal)
				return
		if(bot.pulling == casualty)
			bot.stop_pulling()
		rescue_stage = "treat"
	if(!working && world.time >= next_aid_attempt)
		rescue_treatment()

/datum/dima_bot/proc/rescue_treatment()
	set waitfor = FALSE
	working = TRUE
	var/generation = order_generation
	var/success = treat_patient(casualty, generation, role != "medic")
	working = FALSE
	if(!success)
		next_aid_attempt = world.time + 5 SECONDS

/datum/ai_action/dima_rescue
	name = "Dima Bot Casualty Rescue"
	action_flags = ACTION_USING_LEGS

/datum/ai_action/dima_rescue/get_weight(datum/human_ai_brain/brain)
	var/datum/dima_bot/controller = brain.dima_controller
	if(!controller || controller.working)
		return 0
	controller.update_rescue()
	return controller.rescue_stage ? 9 : 0

/datum/ai_action/dima_rescue/trigger_action()
	var/datum/dima_bot/controller = brain?.dima_controller
	if(!controller?.rescue_stage)
		return ONGOING_ACTION_COMPLETED
	controller.rescue_step()
	return ONGOING_ACTION_COMPLETED

/datum/ai_action/dima_medical_lock
	name = "Dima Bot Medical Hands"
	action_flags = ACTION_USING_LEGS|ACTION_USING_HANDS

/datum/ai_action/dima_medical_lock/get_weight(datum/human_ai_brain/brain)
	var/datum/dima_bot/controller = brain.dima_controller
	return controller?.working ? 100 : 0

/datum/ai_action/dima_medical_lock/trigger_action()
	var/datum/dima_bot/controller = brain?.dima_controller
	return controller?.working ? ONGOING_ACTION_UNFINISHED : ONGOING_ACTION_COMPLETED

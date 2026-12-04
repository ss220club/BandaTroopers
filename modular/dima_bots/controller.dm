GLOBAL_LIST_EMPTY(dima_bots)
GLOBAL_DATUM(dima_bot_registry, /datum/dima_bot_registry)

/datum/modpack/dima_bots
	name = "Dima's Bot"
	desc = "Player-commanded human AI specialists."
	author = "BandaTroopers"

/datum/modpack/dima_bots/post_initialize()
	GLOB.dima_bot_registry = new

/datum/dima_bot_registry/New()
	. = ..()
	load_equipment_templates()
	RegisterSignal(SSdcs, COMSIG_GLOB_MOB_LOGGED_IN, PROC_REF(bind_player))
	for(var/client/player in GLOB.clients)
		bind_player(null, player.mob)

/datum/dima_bot_registry/proc/bind_player(datum/source, mob/player)
	SIGNAL_HANDLER
	if(ishuman(player) && player.client)
		player.AddComponent(/datum/component/dima_bot_controls)

/datum/dima_bot_registry/proc/spawn_bot(turf/place, role)
	if(!(role in list("rifleman", "medic", "technician")) || !istype(place, /turf/open) || istype(place, /turf/open/space) || place.density || !SSticker.mode)
		return
	for(var/atom/movable/obstacle in place)
		if(obstacle.density && !(obstacle.flags_atom & ON_BORDER))
			return
	var/preset = /datum/equipment_preset/uscm/private_equipped
	if(role == "medic")
		preset = /datum/equipment_preset/uscm/medic_equipped
	else if(role == "technician")
		preset = /datum/equipment_preset/uscm/engineer_equipped
	var/mob/living/carbon/human/dima_bot/bot = new(place)
	arm_equipment(bot, preset, TRUE, FALSE)
	var/datum/component/human_ai/ai = bot.GetComponent(/datum/component/human_ai)
	if(!ai)
		ai = bot.AddComponent(/datum/component/human_ai)
	if(!ai?.ai_brain)
		qdel(bot)
		return
	var/datum/human_ai_brain/old_brain = ai.ai_brain
	ai.ai_brain = null
	qdel(old_brain)
	ai.ai_brain = new /datum/human_ai_brain/dima(bot)
	var/datum/dima_bot/controller = new(bot, ai.ai_brain, role)
	if(istype(bot.back, /obj/item/storage))
		var/obj/item/storage/supply_pack = bot.back
		// Reserve finite capacity for ammo alongside specialist tools/medicine.
		supply_pack.max_storage_space = max(supply_pack.max_storage_space, 60)
		if(!isnull(supply_pack.storage_slots))
			supply_pack.storage_slots = max(supply_pack.storage_slots, 16)
	if(role == "technician" && istype(bot.back, /obj/item/storage))
		// Finite construction stock, stored inside the carried pack rather than conjured on demand.
		var/obj/item/storage/pack = bot.back
		pack.max_storage_space = max(pack.max_storage_space, 60)
		for(var/i in 1 to 2)
			var/obj/item/stack/sheet/metal/metal = new(pack)
			metal.amount = 50
			metal.update_icon()
	if(istype(bot.back, /obj/item/storage))
		var/obj/item/storage/medical_pack = bot.back
		if(!(locate(/obj/item/device/healthanalyzer) in controller.owned_items()))
			new /obj/item/device/healthanalyzer(medical_pack)
		if(role == "technician" && !(locate(/obj/item/tool/weldingtool) in controller.owned_items()))
			new /obj/item/tool/weldingtool(medical_pack)
		if(role != "medic")
			new /obj/item/stack/medical/advanced/bruise_pack(medical_pack)
			new /obj/item/stack/medical/advanced/ointment(medical_pack)
			new /obj/item/stack/medical/splint(medical_pack)
			new /obj/item/reagent_container/hypospray/autoinjector/bicaridine(medical_pack)
			new /obj/item/reagent_container/hypospray/autoinjector/kelotane(medical_pack)
	ai.ai_brain.appraise_inventory()
	controller.select_initial_weapon()
	return controller

/datum/human_ai_brain
	var/datum/dima_bot/dima_controller

/datum/dima_bot
	var/mob/living/carbon/human/bot
	var/datum/human_ai_brain/brain
	var/mob/living/carbon/human/commander
	var/role
	var/order = "standby"
	var/turf/guard_center
	var/turf/patrol_goal
	var/next_patrol = 0
	var/order_generation = 0
	var/working = FALSE
	var/scanned_patient = FALSE
	var/list/build_plan = list()
	var/build_index = 1
	var/build_failures = 0
	var/mob/panel_user
	var/list/guarded_guns = list()
	var/next_notice = 0

/datum/dima_bot/New(mob/living/carbon/human/owner, datum/human_ai_brain/owner_brain, bot_role)
	. = ..()
	bot = owner
	brain = owner_brain
	role = bot_role
	brain.dima_controller = src
	brain.can_assign_squad = FALSE
	brain.hold_position = FALSE
	brain.grenading_allowed = FALSE
	brain.action_whitelist = null
	brain.action_blacklist = GLOB.AI_actions.Copy() - list(/datum/ai_action/fire_at_target/dima, /datum/ai_action/dima_launcher, /datum/ai_action/select_primary, /datum/ai_action/reload, /datum/ai_action/resist_burning, /datum/ai_action/dima_orders, /datum/ai_action/dima_awareness, /datum/ai_action/dima_rescue, /datum/ai_action/dima_medical_lock, /datum/ai_action/dima_repairs, /datum/ai_action/dima_tactics, /datum/ai_action/dima_cargo_hands, /datum/ai_action/dima_escape_fire)
	RegisterSignal(bot, COMSIG_PARENT_QDELETING, PROC_REF(on_bot_deleted))
	RegisterSignal(bot, COMSIG_MOB_DEATH, PROC_REF(on_bot_death))
	RegisterSignal(bot, COMSIG_MOVABLE_PRE_MOVE, PROC_REF(check_move))
	RegisterSignal(bot, COMSIG_HUMAN_TAKE_DAMAGE, PROC_REF(on_hurt))
	RegisterSignal(brain, COMSIG_PARENT_QDELETING, PROC_REF(on_bot_deleted))
	GLOB.dima_bots += src
	initialize_social()
	ensure_fire_guards()

/datum/dima_bot/Destroy()
	close_panel()
	cleanup_social()
	clear_rescue()
	clear_commander()
	GLOB.dima_bots -= src
	if(bot)
		UnregisterSignal(bot, list(COMSIG_PARENT_QDELETING, COMSIG_MOB_DEATH, COMSIG_MOVABLE_PRE_MOVE, COMSIG_HUMAN_TAKE_DAMAGE))
	if(brain && !QDELETED(brain))
		brain.dima_controller = null
	for(var/obj/item/weapon/gun/gun in guarded_guns)
		UnregisterSignal(gun, COMSIG_GUN_BEFORE_FIRE)
	guarded_guns.Cut()
	bot = null
	brain = null
	return ..()

/datum/dima_bot/proc/on_bot_deleted()
	SIGNAL_HANDLER
	qdel(src)

/datum/dima_bot/proc/on_bot_death()
	SIGNAL_HANDLER
	clear_rescue()
	order_generation++
	order = "hold"
	close_panel()
	clear_commander()

/datum/dima_bot/proc/clear_commander()
	clear_wounded_carry()
	clear_logistics()
	clear_position_defense()
	if(commander)
		UnregisterSignal(commander, list(COMSIG_PARENT_QDELETING, COMSIG_MOB_DEATH, COMSIG_MOB_LOGOUT))
		var/datum/component/dima_bot_controls/controls = commander.GetComponent(/datum/component/dima_bot_controls)
		if(controls?.selected == src)
			controls.selected = null
		if(controls?.pending_transfer == src)
			controls.pending_transfer = null
	commander = null

/datum/dima_bot/proc/on_commander_lost()
	SIGNAL_HANDLER
	order_generation++
	order = "hold"
	brain.hold_position = TRUE
	brain.clear_navigation_path()
	close_panel()
	clear_commander()

/datum/dima_bot/proc/can_see_commander(mob/living/carbon/human/player)
	return bot && !QDELETED(bot) && bot.stat == CONSCIOUS && player && !QDELETED(player) && player.stat == CONSCIOUS && bot.z == player.z && get_dist(bot, player) <= brain.view_distance && player.invisibility <= bot.see_invisible && (player in view(brain.view_distance, bot))

/datum/dima_bot/proc/can_take_command(mob/living/carbon/human/player)
	return istype(player) && player != bot && !player.is_mob_incapacitated() && skillcheck(player, SKILL_LEADERSHIP, SKILL_LEAD_TRAINED) && can_see_commander(player)

/datum/dima_bot/proc/claim(mob/living/carbon/human/player, delegated = FALSE, announce = TRUE)
	if(!can_take_command(player) || (!delegated && !can_claim(player)))
		return FALSE
	close_panel()
	clear_rescue()
	clear_logistics()
	clear_position_defense()
	repair_target = null
	repair_center = null
	bot.resisting = TRUE
	clear_commander()
	commander = player
	reset_tactics()
	RegisterSignal(player, COMSIG_PARENT_QDELETING, PROC_REF(on_commander_lost))
	RegisterSignal(player, COMSIG_MOB_DEATH, PROC_REF(on_commander_lost))
	RegisterSignal(player, COMSIG_MOB_LOGOUT, PROC_REF(on_commander_lost))
	order_generation++
	order = "hold"
	brain.reset_ai()
	bot.faction = FACTION_MARINE
	bot.faction_group = FACTION_LIST_UA
	var/obj/item/card/id/tags = bot.get_idcard()
	if(tags)
		tags.faction = bot.faction
		tags.faction_group = FACTION_LIST_UA
	brain.appraise_inventory()
	configure_voice()
	select_initial_weapon()
	brain.hold_position = TRUE
	brain.action_whitelist = null
	brain.action_blacklist = GLOB.AI_actions.Copy() - list(/datum/ai_action/fire_at_target/dima, /datum/ai_action/dima_launcher, /datum/ai_action/select_primary, /datum/ai_action/reload, /datum/ai_action/resist_burning, /datum/ai_action/dima_orders, /datum/ai_action/dima_support, /datum/ai_action/dima_rescue, /datum/ai_action/dima_medical_lock, /datum/ai_action/dima_awareness, /datum/ai_action/dima_repairs, /datum/ai_action/dima_tactics, /datum/ai_action/dima_cargo_hands, /datum/ai_action/dima_escape_fire)
	bot.face_atom(player)
	if(announce)
		bot.say(pick("Перехожу под ваше командование.", "Что от меня требуется.", "А?", "Слушаю сэр."))
	return TRUE

/datum/dima_bot/proc/select_initial_weapon()
	if(brain.primary_weapon)
		return
	var/datum/ai_action/select_primary/selection = new(brain)
	selection.decide_primary_weapon()
	qdel(selection)

/datum/dima_bot/proc/issue_order(mob/living/carbon/human/player, new_order)
	if(player != commander || !can_take_command(player))
		to_chat(player, SPAN_WARNING("Бот должен видеть вас; для приказов нужен Leadership 1."))
		return FALSE
	if(!(new_order in list("follow", "hold", "guard", "heal", "build", "share_ammo", "repair", "transfer", "reinforce", "resupply", "haul", "status", "drop_cargo", "carry_wounded", "drop_wounded")) || (new_order == "heal" && role != "medic") || ((new_order in list("build", "repair", "reinforce")) && role != "technician"))
		return FALSE
	if(new_order == "drop_wounded")
		return drop_wounded()
	if(new_order == "status")
		return report_status()
	if(new_order == "drop_cargo")
		return drop_cargo()
	if(new_order == "transfer")
		return request_transfer(player)
	var/datum/component/dima_bot_controls/controls = player.GetComponent(/datum/component/dima_bot_controls)
	if(controls?.pending_transfer == src)
		controls.pending_transfer = null
	if(new_order == "share_ammo")
		close_panel()
		return share_ammo()
	if(carried_wounded && !(new_order in list("follow", "hold", "carry_wounded")))
		clear_wounded_carry()
	clear_rescue()
	clear_logistics()
	clear_position_defense()
	repair_target = null
	repair_center = null
	bot.resisting = TRUE
	order_generation++
	order = new_order
	if(istype(brain, /datum/human_ai_brain/dima))
		var/datum/human_ai_brain/dima/dima_brain = brain
		dima_brain.resume_posture = order != "hold"
		if(dima_brain.resume_posture)
			dima_brain.resume_standing()
	reset_tactics()
	reset_order_navigation()
	brain.hold_position = order == "hold"
	brain.clear_navigation_path()
	patrol_goal = null
	scanned_patient = FALSE
	build_plan.Cut()
	build_index = 1
	build_failures = 0
	if(order == "resupply")
		resupply_center = get_turf(bot)
		say_bank("resupply")
		arm_logistics_point("resupply")
	else if(order == "haul")
		arm_logistics_point("haul")
	else if(order == "carry_wounded")
		arm_logistics_point("carry_wounded")
	else if(order == "reinforce")
		begin_position_defense()
		bot.say("Укрепляю позицию и готовлю турель.")
	else if(order == "follow")
		say_bank("follow")
	else if(order == "repair")
		repair_center = get_turf(bot)
		next_repair_scan = 0
		say_bank("repair")
		next_repair_line = world.time + 10 SECONDS
	else if(order == "guard")
		guard_center = get_turf(bot)
		bot.say(pick("Так точно.", "Выполняю.", "Хорошо буду тут.", "Охраняю территорию."))
	else if(order == "build")
		build_plan = plan_fortifications(get_turf(player), player.dir)
		bot.say(pick("Начинаю постройку.", "Опять строить?", "Сейчас сделаю оборону.", "Сейчас сделаю.", "Так точно!"))
	else
		bot.say("Так точно.")
	close_panel()
	return TRUE

/datum/dima_bot/proc/check_move(datum/source, atom/new_location)
	SIGNAL_HANDLER
	if(bot.client)
		return
	if(fire_at(get_turf(new_location)))
		return COMPONENT_CANCEL_MOVE
	if(fire_at(get_turf(bot)) || (bot.pulledby && bot.pulledby.grab_level == GRAB_CARRY))
		return
	if(order == "hold")
		return COMPONENT_CANCEL_MOVE
	var/turf/limit_center = order == "guard" ? guard_center : order == "repair" ? repair_center : order == "resupply" ? resupply_center : order == "reinforce" ? defense_origin : null
	var/radius = order == "repair" ? 10 : 5
	if(limit_center)
		var/turf/next = get_turf(new_location)
		if(!next || next.z != limit_center.z)
			return COMPONENT_CANCEL_MOVE
		var/current_distance = get_dist(bot, limit_center)
		if(get_dist(next, limit_center) > radius && get_dist(next, limit_center) >= current_distance)
			return COMPONENT_CANCEL_MOVE

/datum/dima_bot/proc/owned_items()
	var/list/result = list()
	var/list/queue = bot?.contents.Copy() || list()
	var/index = 1
	while(index <= length(queue) && index <= 256)
		var/obj/item/item = queue[index++]
		if(!istype(item) || QDELETED(item) || (item in result))
			continue
		result += item
		// Armor pockets and uniform webbing are internal storage, not backpack children.
		if(istype(item, /obj/item/clothing) && length(queue) < 256)
			var/obj/item/clothing/clothing = item
			var/obj/item/storage/pockets = clothing.get_pockets()
			if(pockets)
				queue |= pockets
		if(istype(item, /obj/item/storage) && length(queue) < 256)
			for(var/obj/item/child in item.contents)
				if(length(queue) >= 256)
					break
				queue += child
	return result

/datum/dima_bot/proc/finish_work(message)
	clear_logistics()
	clear_position_defense()
	if(message && bot && world.time >= next_notice)
		bot.say(message)
		next_notice = world.time + 3 SECONDS
	order = "hold"
	brain.hold_position = TRUE
	brain.clear_navigation_path()

/datum/ai_action/dima_orders
	name = "Dima Bot Orders"
	action_flags = ACTION_USING_LEGS

/datum/ai_action/dima_orders/get_weight(datum/human_ai_brain/brain)
	var/datum/dima_bot/controller = brain.dima_controller
	if(!controller)
		return 0
	controller.ensure_fire_guards()
	if(controller.working || !controller.commander || controller.order == "hold")
		return 0
	if(brain.current_target && !controller.safe_firing_line(get_turf(brain.tied_human), brain.current_target))
		return 5
	return (controller.order in list("follow", "guard", "haul", "carry_wounded")) ? 3 : 0

/datum/ai_action/dima_orders/trigger_action()
	var/datum/dima_bot/controller = brain?.dima_controller
	if(!controller || !controller.commander || controller.order == "hold")
		return ONGOING_ACTION_COMPLETED
	if(controller.order == "carry_wounded")
		controller.wounded_carry_step()
		return ONGOING_ACTION_COMPLETED
	if(controller.order == "haul")
		controller.haul_step()
		return ONGOING_ACTION_COMPLETED
	if(brain.current_target && !controller.safe_firing_line(get_turf(brain.tied_human), brain.current_target))
		controller.flank(brain.current_target)
		return ONGOING_ACTION_COMPLETED
	if(controller.order == "follow")
		if(controller.commander.stat == DEAD || controller.commander.z != controller.bot.z)
			controller.finish_work("Ожидаю новых приказов.")
		else if(get_dist(controller.bot, controller.commander) > 2)
			controller.move_for_order(get_turf(controller.commander))
	else if(controller.order == "guard")
		controller.patrol()
	return ONGOING_ACTION_COMPLETED

/datum/dima_bot/proc/patrol()
	if(!guard_center || bot.z != guard_center.z)
		return
	if(get_dist(bot, guard_center) > 5)
		move_for_order(guard_center)
		return
	if(brain.current_target)
		return
	if(!patrol_goal || get_dist(bot, patrol_goal) <= 1 || world.time >= next_patrol)
		patrol_goal = null
		next_patrol = world.time + 5 SECONDS
		for(var/i in 1 to 8)
			var/turf/candidate = locate(guard_center.x + rand(-5, 5), guard_center.y + rand(-5, 5), guard_center.z)
			if(istype(candidate, /turf/open) && !candidate.density && !istype(candidate, /turf/open/space) && get_dist(candidate, guard_center) <= 5)
				patrol_goal = candidate
				break
	if(patrol_goal)
		move_for_order(patrol_goal)

/datum/ai_action/dima_support
	name = "Dima Bot Specialist Work"
	action_flags = ACTION_USING_LEGS|ACTION_USING_HANDS

/datum/ai_action/dima_support/get_weight(datum/human_ai_brain/brain)
	var/datum/dima_bot/controller = brain.dima_controller
	if(!controller || !controller.commander || brain.current_target || brain.in_combat || !(controller.order in list("heal", "build", "reinforce", "resupply")))
		return 0
	return 6

/datum/ai_action/dima_support/trigger_action()
	var/datum/dima_bot/controller = brain?.dima_controller
	if(!controller || !(controller.order in list("heal", "build", "reinforce", "resupply")))
		return ONGOING_ACTION_COMPLETED
	if(brain.current_target || brain.in_combat)
		return ONGOING_ACTION_COMPLETED
	if(!controller.working)
		if(controller.order == "heal")
			controller.medical_step()
		else if(controller.order == "resupply")
			controller.resupply_step()
		else if(controller.order == "reinforce")
			controller.position_defense_step()
		else
			controller.construction_step()
	return ONGOING_ACTION_COMPLETED

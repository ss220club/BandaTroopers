/datum/dima_bot
	var/turf/repair_center
	var/obj/structure/barricade/repair_target
	var/repair_in_progress = FALSE
	var/next_repair_scan = 0
	var/repair_deadline = 0
	var/next_repair_line = 0

/datum/dima_bot/proc/repair_supplies(obj/structure/barricade/cade, list/items)
	if(!cade || QDELETED(cade) || cade.health <= 0)
		return
	if(istype(cade, /obj/structure/barricade/sandbags))
		var/obj/structure/barricade/sandbags/sand_cade = cade
		if(sand_cade.build_stage < BARRICADE_SANDBAG_5)
			for(var/obj/item/stack/sandbags/bags in items)
				if(bags.amount > 0)
					return list("tool" = bags)
		return
	if(cade.health >= cade.maxhealth)
		return
	for(var/obj/item/tool/weldingtool/welder in items)
		if(welder.get_fuel() >= 2 && cade.can_weld(welder, bot, TRUE))
			return list("tool" = welder)
	// Heavily damaged barricades need the same nailgun/sheet repair players use.
	for(var/obj/item/weapon/gun/smg/nailgun/nailgun in items)
		if(!nailgun.in_chamber || nailgun.current_mag?.current_rounds < 3)
			continue
		for(var/obj/item/stack/sheet/material in items)
			if(material.amount >= nailgun.material_per_repair && LAZYACCESS(cade.repair_materials, material.sheettype))
				return list("tool" = nailgun, "material" = material)

/datum/dima_bot/proc/repair_available()
	if(carried_wounded || role != "technician" || working || brain.in_combat || brain.current_target || casualty || rescue_stage || (order in list("build", "heal", "reinforce", "resupply", "haul")))
		return FALSE
	if(order != "repair" && order == "follow" && commander && get_dist(bot, commander) > 3)
		return FALSE
	if(repair_target && (QDELETED(repair_target) || world.time >= repair_deadline || get_dist(repair_target, repair_center) > (order == "repair" ? 10 : 5) || (!within_orders(repair_target) && !(order == "hold" && bot.Adjacent(repair_target)))))
		repair_target = null
	var/list/items = owned_items()
	if(repair_target && repair_supplies(repair_target, items))
		return TRUE
	if(world.time < next_repair_scan)
		return FALSE
	next_repair_scan = world.time + 3 SECONDS
	if(order != "repair" || !repair_center)
		repair_center = get_turf(bot)
	var/radius = order == "repair" ? 10 : 5
	var/best_distance = INFINITY
	repair_target = null
	for(var/obj/structure/barricade/cade in view(radius, repair_center))
		if(get_dist(cade, repair_center) > radius || (!within_orders(cade) && !(order == "hold" && bot.Adjacent(cade))) || !repair_supplies(cade, items))
			continue
		if(get_dist(bot, cade) < best_distance)
			repair_target = cade
			best_distance = get_dist(bot, cade)
	if(repair_target)
		repair_deadline = world.time + 30 SECONDS
		return TRUE
	if(order == "repair")
		finish_work("Доступных для ремонта баррикад нет или закончились материалы.")
	return FALSE

/datum/dima_bot/proc/repair_step()
	set waitfor = FALSE
	if(!repair_available())
		return
	var/obj/structure/barricade/cade = repair_target
	if(!bot.Adjacent(cade))
		if(order != "hold")
			move_for_order(get_turf(cade))
		return
	var/list/supplies = repair_supplies(cade, owned_items())
	if(!supplies)
		return
	working = TRUE
	if(world.time >= next_repair_line)
		say_bank("repair")
		next_repair_line = world.time + 10 SECONDS
	repair_in_progress = TRUE
	pause_hand_actions()
	bot.a_intent_change(INTENT_HELP)
	var/obj/item/tool = supplies["tool"]
	var/obj/item/stack/sheet/material = supplies["material"]
	var/before = cade.health
	if(hold_medical_item(tool))
		if(istype(tool, /obj/item/tool/weldingtool))
			var/obj/item/tool/weldingtool/welder = tool
			if(!welder.isOn())
				welder.attack_self(bot)
			cade.try_weld_cade(welder, bot, repeat = FALSE)
			if(welder.isOn())
				welder.attack_self(bot)
		else if(istype(tool, /obj/item/stack/sandbags))
			cade.attackby(tool, bot)
		else if(material)
			if(istype(material.loc, /obj/item/storage))
				var/obj/item/storage/container = material.loc
				container.remove_from_storage(material, bot)
			if(bot.put_in_inactive_hand(material))
				cade.try_nailgun_usage(tool, bot)
			return_medical_item(material)
		return_medical_item(tool)
	if(!QDELETED(cade) && cade.health <= before)
		repair_target = null
		next_repair_scan = world.time + 10 SECONDS
	repair_in_progress = FALSE
	working = FALSE

/datum/ai_action/dima_repairs
	name = "Dima Bot Barricade Repair"
	action_flags = ACTION_USING_LEGS|ACTION_USING_HANDS

/datum/ai_action/dima_repairs/get_weight(datum/human_ai_brain/brain)
	var/datum/dima_bot/controller = brain.dima_controller
	return controller?.repair_available() ? (controller.order == "repair" ? 7 : 4) : 0

/datum/ai_action/dima_repairs/trigger_action()
	brain?.dima_controller?.repair_step()
	return ONGOING_ACTION_COMPLETED

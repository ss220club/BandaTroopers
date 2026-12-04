/datum/dima_bot
	var/turf/resupply_center
	var/atom/resupply_source
	var/resupply_taken = 0
	var/atom/movable/haul_target
	var/haul_started = FALSE

/datum/component/dima_bot_controls
	var/datum/dima_bot/pending_logistics
	var/logistics_mode
	var/logistics_expires = 0

/datum/dima_bot/proc/clear_logistics()
	if(bot && !QDELETED(bot) && haul_target && bot.pulling == haul_target)
		bot.stop_pulling()
	haul_target = null
	haul_started = FALSE
	resupply_center = null
	resupply_source = null
	resupply_taken = 0
	var/datum/component/dima_bot_controls/controls = commander?.GetComponent(/datum/component/dima_bot_controls)
	if(controls?.pending_logistics == src)
		controls.pending_logistics = null
		controls.logistics_mode = null

/datum/dima_bot/proc/arm_logistics_point(mode)
	var/datum/component/dima_bot_controls/controls = commander.AddComponent(/datum/component/dima_bot_controls)
	controls.pending_logistics = src
	controls.logistics_mode = mode
	controls.logistics_expires = world.time + 30 SECONDS
	to_chat(commander, SPAN_NOTICE(mode == "haul" ? "Укажите на ящик в течение 30 секунд." : "Ищу боеприпасы в пяти тайлах. Можно указать на другую коробку или место в течение 30 секунд."))

/datum/dima_bot/proc/valid_cargo(atom/movable/cargo)
	return cargo && !QDELETED(cargo) && isturf(cargo.loc) && !cargo.anchored && (!cargo.pulledby || cargo.pulledby == bot) && (istype(cargo, /obj/structure/closet/crate) || istype(cargo, /obj/item/storage/box) || istype(cargo, /obj/item/ammo_box))

/datum/dima_bot/proc/set_logistics_target(mob/living/carbon/human/player, atom/target, mode)
	if(player != commander || !can_take_command(player) || order != mode || !(target in view(player)) || !(target in view(brain.view_distance, bot)))
		return FALSE
	if(mode == "carry_wounded")
		if(!valid_wounded(target))
			return FALSE
		carried_wounded = target
	else if(mode == "haul")
		if(!ismovable(target) || !valid_cargo(target))
			return order_blocked("Этот ящик закреплён, занят другим человеком или недоступен. Жду нового приказа.")
		haul_target = target
	else if(mode == "resupply")
		if(!isturf(target) && !valid_supply_source(target))
			return FALSE
		resupply_center = get_turf(target)
		resupply_source = isturf(target) ? null : target
	else
		return FALSE
	reset_order_navigation()
	return TRUE

/datum/component/dima_bot_controls/proc/logistics_point(atom/target)
	if(!pending_logistics)
		return FALSE
	var/datum/dima_bot/controller = pending_logistics
	var/mode = logistics_mode
	pending_logistics = null
	logistics_mode = null
	if(world.time > logistics_expires || QDELETED(controller) || !controller.set_logistics_target(player, target, mode))
		to_chat(player, SPAN_WARNING("Источник или ящик недоступен: бот должен видеть командира и указанную цель."))
	return TRUE

/datum/dima_bot/proc/compatible_magazine(obj/item/ammo_magazine/magazine)
	return magazine && !QDELETED(magazine) && magazine.current_rounds > 0 && magazine.gun_type && brain.primary_weapon && istype(brain.primary_weapon, magazine.gun_type)

/datum/dima_bot/proc/spare_magazine_count()
	var/count = 0
	for(var/obj/item/ammo_magazine/magazine in owned_items())
		if(compatible_magazine(magazine))
			count++
	return count

/datum/dima_bot/proc/valid_supply_source(atom/source)
	if(!source || QDELETED(source) || !isturf(source.loc))
		return FALSE
	if(istype(source, /obj/structure/magazine_box))
		var/obj/structure/magazine_box/box = source
		if(box.holds_grenades)
			return !box.burning && box.boom_box && !box.boom_box.burning
		return !box.burning && box.item_box && !box.item_box.handfuls
	if(istype(source, /obj/item/ammo_box/magazine))
		var/obj/item/ammo_box/magazine/box = source
		return !box.burning && !box.handfuls
	if(istype(source, /obj/structure/closet/crate))
		var/obj/structure/closet/crate/crate = source
		return crate.opened
	return istype(source, /obj/item/storage/box)

/datum/dima_bot/proc/supply_contents(atom/source)
	if(!valid_supply_source(source))
		return list()
	if(istype(source, /obj/structure/magazine_box))
		var/obj/structure/magazine_box/box = source
		return box.holds_grenades ? box.boom_box.contents.Copy() : box.item_box.contents.Copy()
	return source.contents.Copy()

/datum/dima_bot/proc/find_resupply()
	var/list/best
	var/distance = INFINITY
	var/checked = 0
	for(var/obj/object in range(5, resupply_center))
		if(++checked > 512)
			break
		if(resupply_source && object != resupply_source)
			continue
		if(istype(object, /obj/item) && isturf(object.loc) && !resupply_source)
			if(compatible_supply(object) && get_dist(bot, object) < distance)
				best = list("magazine" = object, "source" = object)
				distance = get_dist(bot, object)
		else if(valid_supply_source(object))
			var/list/items = supply_contents(object)
			for(var/obj/item/magazine in items)
				if(compatible_supply(magazine) && get_dist(bot, object) < distance)
					best = list("magazine" = magazine, "source" = object)
					distance = get_dist(bot, object)
	return best

/datum/dima_bot/proc/resupply_step()
	set waitfor = FALSE
	if(working || order != "resupply" || brain.in_combat || brain.current_target)
		return
	if(!brain.primary_weapon)
		finish_work("Нет оружия, для которого можно подобрать магазины.")
		return
	if(resupply_taken >= 10 || (spare_magazine_count() >= 6 && (!launcher() || grenade_stock() >= 4)))
		finish_work("Боеприпасы пополнены.")
		return
	if(!resupply_center)
		resupply_center = get_turf(bot)
	var/list/candidate = find_resupply()
	if(!candidate)
		var/datum/component/dima_bot_controls/controls = commander?.GetComponent(/datum/component/dima_bot_controls)
		if(controls?.pending_logistics == src && world.time <= controls.logistics_expires)
			return
		finish_work(resupply_taken ? "Боеприпасы собраны, больше подходящих магазинов нет." : "Подходящих боеприпасов поблизости нет.")
		return
	var/obj/item/magazine = candidate["magazine"]
	var/obj/source = candidate["source"]
	if(!bot.Adjacent(source))
		move_for_order(get_turf(source))
		return
	var/obj/item/storage/destination
	for(var/obj/item/storage/storage in owned_items())
		if(storage.can_be_inserted(magazine, bot, TRUE))
			destination = storage
			break
	if(!destination)
		finish_work("Для дополнительных магазинов нет места.")
		return
	working = TRUE
	pause_hand_actions()
	var/generation = order_generation
	if(do_after(bot, 0.5 SECONDS, INTERRUPT_ALL, BUSY_ICON_FRIENDLY, source) && bot && !QDELETED(bot) && generation == order_generation && order == "resupply" && !brain.in_combat && !brain.current_target && bot.Adjacent(source) && compatible_supply(magazine) && destination.can_be_inserted(magazine, bot, TRUE))
		var/present = source == magazine ? isturf(magazine.loc) : (magazine in supply_contents(source))
		if(present)
			if(istype(magazine.loc, /obj/item/storage))
				var/obj/item/storage/previous = magazine.loc
				previous.remove_from_storage(magazine, get_turf(bot))
			if(destination.handle_item_insertion(magazine, TRUE, bot))
				resupply_taken++
				if(source != magazine)
					source.update_icon()
				brain.appraise_inventory()
	working = FALSE

/datum/dima_bot/proc/haul_step()
	if(order != "haul" || working || brain.in_combat || brain.current_target)
		return
	if(!haul_target)
		var/datum/component/dima_bot_controls/controls = commander?.GetComponent(/datum/component/dima_bot_controls)
		if(!controls || controls.pending_logistics != src || world.time > controls.logistics_expires)
			finish_work("Ящик не указан. Жду нового приказа.")
		return
	if(!valid_cargo(haul_target))
		order_blocked("Не могу тащить этот ящик: он закреплён, занят или больше недоступен.")
		return
	if(!bot.Adjacent(haul_target))
		if(haul_started)
			order_blocked("Я потерял захват ящика. Жду нового приказа.")
		else
			move_for_order(get_turf(haul_target))
		return
	if(bot.pulling != haul_target)
		pause_hand_actions()
		brain.clear_main_hand()
		bot.start_pulling(haul_target)
		if(bot.pulling != haul_target)
			order_blocked("Не могу взять ящик в захват. Жду нового приказа.")
			return
		if(!haul_started)
			say_bank("cargo")
			haul_started = TRUE
	if(commander && commander.z == bot.z && get_dist(bot, commander) > 2)
		move_for_order(get_turf(commander))

/datum/dima_bot/proc/drop_cargo()
	close_panel()
	if(!haul_target || bot.pulling != haul_target)
		return FALSE
	bot.stop_pulling()
	say_bank("cargo_drop")
	finish_work(null)
	return TRUE

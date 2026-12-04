/datum/dima_bot
	var/next_food_check = 0

/// Storage.open is a client UI proc. NPCs use the same MRE's real open state,
/// sound and contents, without opening a screen on a nonexistent client.
/datum/dima_bot/proc/open_carried_ration(obj/item/item, generation)
	var/atom/container = item
	for(var/depth in 1 to 12)
		if(!container || container == bot)
			break
		if(istype(container, /obj/item/storage/box/mre))
			var/obj/item/storage/box/mre/ration = container
			if(!ration.isopened)
				if(!do_after(bot, 1 SECONDS, INTERRUPT_NO_NEEDHAND, BUSY_ICON_FRIENDLY) || generation != order_generation || brain.in_combat || brain.current_target)
					return FALSE
				ration.update_icon()
				playsound(ration, "rip", 15, TRUE)
				bot.visible_message(SPAN_NOTICE("[bot] открывает [ration]."))
		container = container.loc
	return bot && !QDELETED(bot) && generation == order_generation && bot.stat == CONSCIOUS

/datum/dima_bot/proc/eat_ration()
	set waitfor = FALSE
	if(working || world.time < next_food_check)
		return
	next_food_check = world.time + 5 SECONDS
	var/obj/item/food_item
	for(var/obj/item/item in owned_items())
		if(istype(item, /obj/item/reagent_container/food/snacks) || istype(item, /obj/item/mre_food_packet))
			food_item = item
			break
	if(!food_item)
		next_food_check = world.time + 30 SECONDS
		return
	working = TRUE
	self_care_kind = "eat"
	var/generation = order_generation
	pause_hand_actions()
	bot.a_intent_change(INTENT_HELP)
	if(open_carried_ration(food_item, generation) && hold_medical_item(food_item))
		if(istype(food_item, /obj/item/mre_food_packet))
			food_item.attack_self(bot)
			food_item = bot.get_active_hand()
		if(istype(food_item, /obj/item/reagent_container/food/snacks) && generation == order_generation && !brain.in_combat && !brain.current_target)
			food_item.attack(bot, bot)
		return_medical_item(food_item)
	self_care_kind = null
	working = FALSE

/datum/dima_bot/proc/pause_hand_actions()
	for(var/datum/ai_action/action as anything in brain.ongoing_actions.Copy())
		if(action.action_flags & ACTION_USING_HANDS)
			qdel(action)
	brain.primary_weapon?.set_target(null)

/datum/dima_bot/proc/find_smoking_light(list/items)
	var/obj/item/tool/lighter/lighter = locate() in items
	if(lighter)
		return lighter
	for(var/obj/item/tool/match/match in items)
		if(!match.burnt)
			return match

/datum/dima_bot/proc/equip_smoking_cigarette(obj/item/clothing/mask/cigarette/cigarette)
	if(bot.wear_mask == cigarette)
		return TRUE
	var/obj/item/old_mask = bot.wear_mask
	var/obj/item/storage/mask_storage
	if(old_mask)
		for(var/obj/item/storage/storage in owned_items())
			if(storage.can_be_inserted(old_mask, bot, TRUE))
				mask_storage = storage
				break
		if(!mask_storage || !mask_storage.handle_item_insertion(old_mask, TRUE, bot))
			return FALSE
	var/obj/item/storage/cigarette_container = cigarette.loc
	if(istype(cigarette_container))
		cigarette_container.remove_from_storage(cigarette, bot)
	if(bot.equip_to_slot_if_possible(cigarette, WEAR_FACE, disable_warning = TRUE))
		return TRUE
	if(istype(cigarette_container))
		cigarette_container.handle_item_insertion(cigarette, TRUE, bot)
	if(old_mask)
		mask_storage.remove_from_storage(old_mask, bot)
		bot.equip_to_slot_if_possible(old_mask, WEAR_FACE, disable_warning = TRUE)
	return FALSE

/datum/dima_bot/proc/smoke_break()
	set waitfor = FALSE
	if(working)
		return
	next_smoke = world.time + rand(30 MINUTES, 40 MINUTES)
	smoke_gift_pending = FALSE
	if(istype(bot.wear_mask, /obj/item/clothing/mask/cigarette) && bot.wear_mask.heat_source)
		return
	var/list/items = owned_items()
	var/obj/item/clothing/mask/cigarette/cigarette
	if(gifted_cigarettes && !QDELETED(gifted_cigarettes) && (gifted_cigarettes in items))
		cigarette = locate() in gifted_cigarettes
	if(!cigarette)
		cigarette = locate() in items
	var/obj/item/igniter = find_smoking_light(items)
	if(!cigarette || !igniter)
		wants_smoke = TRUE
		say_bank(cigarette ? "no_light" : "no_smokes")
		return
	working = TRUE
	self_care_kind = "smoke"
	var/generation = order_generation
	pause_hand_actions()
	bot.a_intent_change(INTENT_HELP)
	var/was_requested = wants_smoke
	var/success = FALSE
	if(open_carried_ration(cigarette, generation) && open_carried_ration(igniter, generation) && equip_smoking_cigarette(cigarette))
		var/obj/item/storage/fancy/cigar/matchbook/book
		if(istype(igniter.loc, /obj/item/storage/fancy/cigar/matchbook))
			book = igniter.loc
		if(hold_medical_item(igniter))
			if(istype(igniter, /obj/item/tool/lighter))
				if(!igniter.heat_source)
					igniter.attack_self(bot)
			else if(istype(igniter, /obj/item/tool/match))
				if(book)
					book.attackby(igniter, bot)
				else if(bot.shoes)
					igniter.afterattack(bot.shoes, bot, TRUE)
			if(!QDELETED(igniter) && igniter.heat_source && generation == order_generation && !brain.in_combat && !brain.current_target)
				cigarette.attackby(igniter, bot)
				success = !QDELETED(cigarette) && !!cigarette.heat_source
			if(istype(igniter, /obj/item/tool/lighter))
				var/obj/item/tool/lighter/lighter = igniter
				lighter.turn_off(bot)
			if(istype(igniter, /obj/item/tool/match))
				bot.drop_held_item(igniter)
			else
				return_medical_item(igniter)
	if(success)
		wants_smoke = FALSE
		say_bank(was_requested ? "smoke_thanks" : "smoke")
		if(gifted_cigarettes && !QDELETED(gifted_cigarettes))
			if(istype(gifted_cigarettes.loc, /obj/item/storage))
				var/obj/item/storage/storage = gifted_cigarettes.loc
				storage.remove_from_storage(gifted_cigarettes, get_turf(bot))
			else if(gifted_cigarettes.loc == bot)
				bot.drop_inv_item_on_ground(gifted_cigarettes)
			gifted_cigarettes = null
	else
		wants_smoke = TRUE
		next_smoke = world.time + 1 MINUTES
	self_care_kind = null
	working = FALSE
	if(brain && !QDELETED(brain) && bot && !QDELETED(bot))
		brain.appraise_inventory()

/datum/dima_bot/proc/notice_smoking_gift(obj/item/item)
	if(!wants_smoke)
		return
	if(istype(item, /obj/item/storage/fancy/cigarettes))
		gifted_cigarettes = item
		smoke_gift_pending = TRUE
	else if(istype(item, /obj/item/tool/lighter) || istype(item, /obj/item/clothing/mask/cigarette) || istype(item, /obj/item/storage/fancy/cigar/matchbook) || istype(item, /obj/item/tool/match))
		smoke_gift_pending = TRUE

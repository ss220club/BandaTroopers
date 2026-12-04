/// Only this new mob subtype overrides the game's normal Give interaction.
/// No change to receive_from or autonomous looting on existing humans/AI.
/mob/living/carbon/human/dima_bot/receive_from(mob/living/carbon/giver)
	var/datum/dima_bot/controller = get_ai_brain()?.dima_controller
	if(controller)
		return controller.receive_offer(giver)
	return ..()

/datum/dima_bot/proc/offer_reply(accepted)
	if(accepted)
		bot.say(pick("Спасибо сэр!", "Это может пригодится.", "Ох спасибо.", "Спасибо командир!"))
	else
		bot.say(pick("Ох... я бы взял но места нету.", "Командир я и так загружен под зовязку!", "спасибо сэр но места нету.", "Места нету сэр!"))
	return accepted

/datum/dima_bot/proc/offered_slot(obj/item/item)
	if(istype(item, /obj/item/clothing/suit))
		return WEAR_JACKET
	if(istype(item, /obj/item/storage/backpack) && (item.flags_equip_slot & SLOT_BACK))
		return WEAR_BACK
	if(istype(item, /obj/item/storage/belt))
		return WEAR_WAIST
	if(istype(item, /obj/item/storage/pouch))
		return !bot.l_store ? WEAR_L_STORE : !bot.r_store ? WEAR_R_STORE : WEAR_L_STORE

/datum/dima_bot/proc/rollback_contents(obj/item/storage/old_container, obj/item/storage/new_container, list/transferred)
	for(var/obj/item/item in transferred)
		if(item.loc != new_container)
			continue
		new_container.remove_from_storage(item, get_turf(bot))
		old_container.handle_item_insertion(item, TRUE, bot)

/datum/dima_bot/proc/receive_offer(mob/living/carbon/human/giver)
	if(!istype(giver) || giver == bot || !bot.Adjacent(giver) || giver.is_mob_incapacitated() || bot.stat != CONSCIOUS || bot.client || working)
		return FALSE
	var/obj/item/item = giver.get_active_hand()
	if(!item || (item.flags_item & (DELONDROP|NODROP|ITEM_ABSTRACT)))
		return FALSE
	var/slot = offered_slot(item)
	if(slot)
		var/obj/item/old_item = bot.get_item_by_slot(slot)
		var/list/transferred = list()
		var/obj/item/storage/old_container = old_item
		var/obj/item/storage/new_container = item
		// Stage the actual contents with actual container capacity/whitelist checks.
		// No sleeps: either the whole swap commits, or every staged item is restored.
		if(istype(old_container) && istype(new_container))
			for(var/obj/item/content in old_container.contents.Copy())
				if(!new_container.can_be_inserted(content, bot, TRUE))
					rollback_contents(old_container, new_container, transferred)
					return offer_reply(FALSE)
				old_container.remove_from_storage(content, get_turf(bot))
				new_container.handle_item_insertion(content, TRUE, bot)
				transferred += content
		if(old_item && !bot.drop_inv_item_on_ground(old_item))
			rollback_contents(old_container, new_container, transferred)
			return offer_reply(FALSE)
		if(!giver.drop_held_item(item) || !bot.equip_to_slot_if_possible(item, slot, disable_warning = TRUE))
			rollback_contents(old_container, new_container, transferred)
			if(old_item)
				bot.equip_to_slot_if_possible(old_item, slot, disable_warning = TRUE)
			if(item.loc != giver)
				giver.put_in_hands(item)
			return offer_reply(FALSE)
	else
		var/obj/item/storage/destination
		for(var/obj/item/storage/storage in owned_items())
			if(storage.can_be_inserted(item, bot, TRUE))
				destination = storage
				break
		if(!destination && bot.r_hand && bot.l_hand)
			return offer_reply(FALSE)
		if(!giver.drop_held_item(item))
			return FALSE
		if(destination)
			destination.handle_item_insertion(item, TRUE, bot)
		else if(!bot.put_in_hands(item))
			giver.put_in_hands(item)
			return offer_reply(FALSE)
	brain.appraise_inventory()
	ensure_fire_guards()
	notice_smoking_gift(item)
	bot.visible_message(SPAN_NOTICE("[giver] передаёт [item] боту [bot]."))
	return offer_reply(TRUE)

/datum/dima_bot/proc/share_ammo()
	if(working || !brain.primary_weapon)
		bot.say("Сейчас не могу поделиться боеприпасами.")
		return FALSE
	var/list/spares = list()
	for(var/obj/item/ammo_magazine/magazine in owned_items())
		if(magazine.current_rounds > 0 && magazine.gun_type && istype(brain.primary_weapon, magazine.gun_type))
			spares += magazine
	if(length(spares) < 2)
		bot.say("Не могу поделиться: осталось меньше двух запасных магазинов.")
		return FALSE
	var/obj/item/ammo_magazine/gift = spares[1]
	if(istype(gift.loc, /obj/item/storage))
		var/obj/item/storage/container = gift.loc
		container.remove_from_storage(gift, get_turf(bot))
	else if(!bot.drop_held_item(gift))
		return FALSE
	gift.AddComponent(/datum/component/dima_donated_ammo)
	brain.appraise_inventory()
	bot.say(pick("Держи боеприпасы!", "Конечно, держи.", "У меня тут не много,но тебе хватит.", "Так точно сэр!", "Хорошо,сейчас."))
	return TRUE

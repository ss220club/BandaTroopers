/datum/dima_bot_registry
	var/list/saved_loadouts = list()

/datum/dima_bot_registry/proc/load_equipment_templates()
	if(!fexists("data/dima_bot_loadouts.sav"))
		return
	var/savefile/file = new("data/dima_bot_loadouts.sav")
	var/list/records
	file["loadouts"] >> records
	if(islist(records) && length(records) <= 100)
		saved_loadouts = records

/datum/dima_bot_registry/proc/save_equipment_templates()
	var/savefile/file = new("data/dima_bot_loadouts.sav")
	file["loadouts"] << saved_loadouts

/datum/dima_bot_registry/proc/equipment_slots()
	return list(WEAR_BODY, WEAR_FEET, WEAR_HANDS, WEAR_HEAD, WEAR_JACKET, WEAR_BACK, WEAR_WAIST, WEAR_L_EAR, WEAR_R_EAR, WEAR_FACE, WEAR_EYES, WEAR_J_STORE, WEAR_L_STORE, WEAR_R_STORE, WEAR_L_HAND, WEAR_R_HAND)

/// Save a bounded tree of types and resource quantities, never live atoms/references.
/datum/dima_bot_registry/proc/item_record(obj/item/item, depth = 0, list/budget)
	if(!item || QDELETED(item) || depth > 10 || istype(item, /obj/item/grab) || istype(item, /obj/item/weapon/twohanded/offhand))
		return null
	if(!budget)
		budget = list("count" = 0)
	if(++budget["count"] > 256)
		return null
	if(istype(item, /obj/item/explosive/grenade))
		var/obj/item/explosive/grenade/grenade = item
		if(grenade.active)
			return null
	var/list/record = list("type" = "[item.type]")
	var/list/state = list()
	for(var/field in list("name", "desc", "isopened", "opened", "used", "charge", "uses_left", "color", "max_storage_space", "storage_slots", "max_w_class"))
		if(!(field in item.vars))
			continue
		var/value = item.vars[field]
		if(isnum(value) || istext(value))
			state[field] = value
	if(item.flags_item & WIELDED)
		state["name"] = replacetext(item.name, " (Wielded)", "")
	record["state"] = state
	if(istype(item, /obj/item/stack))
		var/obj/item/stack/stack = item
		record["amount"] = stack.amount
	if(istype(item, /obj/item/ammo_magazine))
		var/obj/item/ammo_magazine/magazine = item
		record["rounds"] = magazine.current_rounds
	if(item.reagents)
		var/list/chemicals = list()
		for(var/datum/reagent/reagent in item.reagents.reagent_list)
			chemicals[reagent.id] = reagent.volume
		record["reagents"] = chemicals
	if(istype(item, /obj/item/storage))
		var/list/children = list()
		for(var/obj/item/child in item.contents)
			var/list/child_record = item_record(child, depth + 1, budget)
			if(!child_record)
				return null
			children += list(child_record)
		record["contents"] = children
	if(istype(item, /obj/item/clothing))
		var/obj/item/clothing/clothing = item
		var/list/accessories = list()
		for(var/obj/item/clothing/accessory/accessory in clothing.accessories)
			var/list/accessory_record = item_record(accessory, depth + 1, budget)
			if(!accessory_record)
				return null
			accessories += list(accessory_record)
		record["accessories"] = accessories
		var/obj/item/storage/internal/pockets = own_pockets(clothing)
		if(istype(pockets))
			record["pockets"] = item_record(pockets, depth + 1, budget)
	if(istype(item, /obj/item/attachable/attached_gun/grenade))
		var/obj/item/attachable/attached_gun/grenade/launcher = item
		var/list/rounds = list()
		for(var/obj/item/explosive/grenade/grenade in launcher.loaded_grenades)
			rounds += list(item_record(grenade, depth + 1, budget))
		record["launcher_rounds"] = rounds
		if(launcher.in_chamber)
			record["launcher_chamber"] = item_record(launcher.in_chamber, depth + 1, budget)
		record["breech_open"] = launcher.breech_open
		record["cocked"] = launcher.cocked
	if(isgun(item))
		var/obj/item/weapon/gun/gun = item
		if(gun.current_mag)
			record["magazine"] = item_record(gun.current_mag, depth + 1, budget)
		record["chambered"] = !!gun.in_chamber
		var/list/attachments = list()
		for(var/slot in gun.attachments)
			var/obj/item/attachable/attachment = gun.attachments[slot]
			if(attachment)
				var/list/attachment_record = item_record(attachment, depth + 1, budget)
				if(!attachment_record)
					return null
				attachments += list(attachment_record)
		record["attachments"] = attachments
	return record

/datum/dima_bot_registry/proc/restore_item(list/record, atom/location, mob/living/carbon/human/user, depth = 0)
	var/path = text2path(record?["type"])
	if(!ispath(path, /obj/item) || depth > 10)
		return null
	var/obj/item/item = new path(location)
	if(istype(item, /obj/item/stack) && isnum(record["amount"]))
		var/obj/item/stack/stack = item
		stack.amount = clamp(record["amount"], 1, stack.max_amount)
	if(istype(item, /obj/item/ammo_magazine) && isnum(record["rounds"]))
		var/obj/item/ammo_magazine/magazine = item
		magazine.current_rounds = clamp(record["rounds"], 0, magazine.max_rounds)
	if(item.reagents && islist(record["reagents"]))
		item.reagents.clear_reagents()
		for(var/id in record["reagents"])
			item.reagents.add_reagent(id, record["reagents"][id])
	if(istype(item, /obj/item/storage))
		for(var/obj/item/default_item in item.contents.Copy())
			qdel(default_item)
		var/list/children = record["contents"]
		if(length(children) <= 256)
			for(var/list/child as anything in children)
				restore_item(child, item, user, depth + 1)
	if(istype(item, /obj/item/clothing))
		var/obj/item/clothing/clothing = item
		for(var/obj/item/clothing/accessory/default_accessory in clothing.accessories?.Copy())
			clothing.remove_accessory(user, default_accessory)
			qdel(default_accessory)
		for(var/list/accessory_record as anything in record["accessories"])
			var/obj/item/clothing/accessory/accessory = restore_item(accessory_record, get_turf(location), user, depth + 1)
			if(accessory)
				clothing.attach_accessory(user, accessory, TRUE)
		var/obj/item/storage/internal/pockets = own_pockets(clothing)
		if(istype(pockets) && islist(record["pockets"]))
			for(var/obj/item/default_content in pockets.contents.Copy())
				qdel(default_content)
			var/list/pocket_record = record["pockets"]
			for(var/list/child as anything in pocket_record["contents"])
				restore_item(child, pockets, user, depth + 1)
	if(istype(item, /obj/item/attachable/attached_gun/grenade))
		var/obj/item/attachable/attached_gun/grenade/launcher = item
		for(var/obj/item/explosive/grenade/default_round in launcher.contents.Copy())
			qdel(default_round)
		launcher.loaded_grenades = list()
		launcher.in_chamber = null
		for(var/list/round_record as anything in record["launcher_rounds"])
			var/obj/item/explosive/grenade/round = restore_item(round_record, launcher, user, depth + 1)
			if(round)
				launcher.loaded_grenades += round
		launcher.current_rounds = length(launcher.loaded_grenades)
		if(islist(record["launcher_chamber"]))
			launcher.in_chamber = restore_item(record["launcher_chamber"], launcher, user, depth + 1)
		launcher.breech_open = !!record["breech_open"]
		launcher.cocked = !!record["cocked"]
	if(isgun(item))
		var/obj/item/weapon/gun/gun = item
		for(var/slot in gun.attachments.Copy())
			var/obj/item/attachable/default_attachment = gun.attachments[slot]
			if(default_attachment)
				default_attachment.Detach(user, gun)
				qdel(default_attachment)
		for(var/list/attachment_record as anything in record["attachments"])
			var/obj/item/attachable/attachment = restore_item(attachment_record, get_turf(location), user, depth + 1)
			if(attachment)
				attachment.Attach(gun)
		QDEL_NULL(gun.current_mag)
		QDEL_NULL(gun.in_chamber)
		if(islist(record["magazine"]))
			gun.current_mag = restore_item(record["magazine"], gun, user, depth + 1)
			gun.ammo = GLOB.ammo_list[gun.current_mag.default_ammo]
			if(record["chambered"])
				gun.current_mag.current_rounds++
				gun.ready_in_chamber()
	var/list/state = record["state"]
	for(var/field in list("name", "desc", "isopened", "opened", "used", "charge", "uses_left", "color", "max_storage_space", "storage_slots", "max_w_class"))
		if((field in item.vars) && (field in state) && (isnum(state[field]) || istext(state[field])))
			item.vars[field] = state[field]
	item.update_icon()
	return item

/datum/dima_bot_registry/proc/snapshot_equipment(datum/dima_bot/controller)
	var/list/records = list()
	var/list/budget = list("count" = 0)
	for(var/slot in equipment_slots())
		var/obj/item/item = controller.bot.get_item_by_slot(slot)
		if(!item || istype(item, /obj/item/weapon/twohanded/offhand))
			continue
		var/list/record = item_record(item, 0, budget)
		if(!record)
			return null
		records[slot] = record
	return records

/datum/dima_bot/proc/clear_equipment_for_template()
	order_generation++
	clear_rescue()
	clear_wounded_carry()
	clear_logistics()
	pause_hand_actions()
	brain.set_primary_weapon(null)
	for(var/slot in GLOB.dima_bot_registry.equipment_slots())
		var/obj/item/item = bot.get_item_by_slot(slot)
		if(item)
			bot.drop_inv_item_on_ground(item)
			qdel(item)

/datum/dima_bot/proc/apply_equipment_template(kind, name)
	var/list/records = kind == "custom" ? GLOB.dima_bot_registry.saved_loadouts[name] : null
	var/datum/equipment_preset/preset = kind == "preset" ? GLOB.gear_name_presets_list[name] : null
	if(!preset && !islist(records))
		return FALSE
	working = TRUE
	clear_equipment_for_template()
	if(preset)
		preset.load_gear(bot)
	else
		for(var/slot in GLOB.dima_bot_registry.equipment_slots())
			if(!islist(records[slot]))
				continue
			var/obj/item/item = GLOB.dima_bot_registry.restore_item(records[slot], get_turf(bot), bot)
			if(item && !bot.equip_to_slot_if_possible(item, slot, disable_warning = TRUE))
				item.forceMove(get_turf(bot))
	brain.appraise_inventory()
	select_initial_weapon()
	guarded_guns.Cut()
	ensure_fire_guards()
	bot.faction = FACTION_MARINE
	working = FALSE
	finish_work(null)
	return TRUE

/datum/dima_bot_registry/proc/own_pockets(obj/item/item)
	var/obj/item/storage/internal/pockets
	if("pockets" in item.vars)
		pockets = item.vars["pockets"]
	else if("hold" in item.vars)
		pockets = item.vars["hold"]
	return istype(pockets) ? pockets : null

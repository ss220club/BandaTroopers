/// Shared by every Dima medic, attached to the patient (not the administering bot).
/// Ingested medicines spend ten seconds in a delayed vessel outside the bloodstream.
/datum/component/dima_patient_doses
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/list/reservations = list()
	var/serial = 0

/datum/component/dima_patient_doses/Initialize()
	if(!ishuman(parent))
		return COMPONENT_INCOMPATIBLE

/datum/component/dima_patient_doses/proc/pending_amount(id)
	var/total = 0
	for(var/key in reservations.Copy())
		var/list/entry = reservations[key]
		var/list/doses = entry["doses"]
		total += doses[id] || 0
	return total

/datum/component/dima_patient_doses/proc/reserve(datum/reagents/holder, amount)
	var/list/doses = list()
	for(var/datum/reagent/reagent in holder.reagent_list)
		doses[reagent.id] = reagent.volume * min(1, amount / holder.total_volume)
	var/key = "[serial++]"
	reservations[key] = list("doses" = doses)
	return key

/// The reservation lives as long as the native delayed vessel, including timer lag.
/datum/reagents/vessel/dima_dose
	var/datum/weakref/patient_ledger
	var/reservation_key

/datum/reagents/vessel/dima_dose/Destroy()
	var/datum/component/dima_patient_doses/ledger = patient_ledger?.resolve()
	if(ledger)
		ledger.reservations -= reservation_key
	patient_ledger = null
	return ..()

/datum/dima_bot/proc/ingest_reserved_dose(mob/living/carbon/human/patient, datum/reagents/medicine, amount)
	if(!patient?.reagents || !medicine || issynth(patient))
		return FALSE
	amount = min(amount, medicine.total_volume, patient.reagents.maximum_volume - patient.reagents.total_volume)
	if(amount <= 0)
		return FALSE
	var/datum/reagents/vessel/dima_dose/vessel = new(1000)
	medicine.trans_to_datum(vessel, amount, reaction = FALSE)
	for(var/datum/reagent/reagent in vessel.reagent_list.Copy())
		if(reagent.flags & REAGENT_NOT_INGESTIBLE)
			vessel.del_reagent(reagent.id)
	if(vessel.total_volume <= 0)
		qdel(vessel)
		return FALSE
	var/datum/component/dima_patient_doses/ledger = patient.AddComponent(/datum/component/dima_patient_doses)
	vessel.patient_ledger = WEAKREF(ledger)
	vessel.reservation_key = ledger.reserve(vessel, vessel.total_volume)
	to_chat(patient, SPAN_NOTICE("You taste [pick(vessel.reagent_list)]."))
	addtimer(CALLBACK(vessel, TYPE_PROC_REF(/datum/reagents/vessel, inject_vessel), patient, INGEST, TRUE, 0.5 SECONDS), 9.5 SECONDS)
	return TRUE

/datum/dima_bot
	var/mob/living/carbon/human/last_scanned_patient
	var/scan_valid_until = 0

/datum/dima_bot/proc/needs_treatment(mob/living/carbon/human/patient)
	return patient && !QDELETED(patient) && patient.stat != DEAD && !issynth(patient) && (patient.getBruteLoss() > 5 || patient.getFireLoss() > 5 || patient.getToxLoss() > 5 || patient.getOxyLoss() > 5 || patient.is_bleeding() || patient.has_broken_limbs())

/datum/dima_bot/proc/treatment_valid(mob/living/carbon/human/patient, generation)
	return bot && !QDELETED(bot) && bot.stat == CONSCIOUS && !bot.client && generation == order_generation && patient && !QDELETED(patient) && patient.stat != DEAD && bot.Adjacent(patient) && brain.faction_check(patient)

/datum/dima_bot/proc/hold_medical_item(obj/item/item)
	if(item == bot.get_active_hand())
		return TRUE
	brain.clear_main_hand()
	if(istype(item.loc, /obj/item/storage))
		var/obj/item/storage/storage = item.loc
		storage.remove_from_storage(item, bot)
	return item == bot.get_active_hand() || bot.put_in_active_hand(item)

/datum/dima_bot/proc/return_medical_item(obj/item/item)
	if(!item || QDELETED(item) || !bot || QDELETED(bot))
		return
	// Use current physical containers: legacy cached original locations can be stale
	// after NPC hand operations and would silently drop a still-needed tool.
	if(istype(bot.back, /obj/item/storage))
		var/obj/item/storage/backpack = bot.back
		if(item.loc == backpack)
			return
		if((item in owned_items()) && backpack.can_be_inserted(item, bot, TRUE))
			if(istype(item.loc, /obj/item/storage))
				var/obj/item/storage/previous = item.loc
				previous.remove_from_storage(item, get_turf(bot))
			if(backpack.handle_item_insertion(item, TRUE, bot))
				brain.appraise_inventory()
				return
	if(item.loc == bot && bot.is_holding(item))
		for(var/obj/item/storage/storage in owned_items())
			if(storage != item && storage.can_be_inserted(item, bot, TRUE) && storage.handle_item_insertion(item, TRUE, bot))
				break
	brain.appraise_inventory()

/// Pure preflight and final check, including every ingredient of mixed medicines.
/datum/dima_bot/proc/safe_dose(mob/living/carbon/human/patient, datum/reagents/medicine, amount)
	if(!patient?.reagents || !medicine || medicine.total_volume <= 0 || amount <= 0)
		return FALSE
	var/datum/component/dima_patient_doses/ledger = patient.AddComponent(/datum/component/dima_patient_doses)
	var/list/allowed = list("bicaridine", "meralyne", "kelotane", "dermaline", "anti_toxin", "dexalin", "dexalinp", "tricordrazine", "tramadol")
	for(var/datum/reagent/reagent in medicine.reagent_list)
		if(!(reagent.id in allowed))
			return FALSE
		var/current = patient.reagents.get_reagent_amount(reagent.id) + ledger.pending_amount(reagent.id)
		var/dose = reagent.volume * min(1, amount / medicine.total_volume)
		// Existing medicine can work first. This also prevents repeated small doses.
		if(current >= 1)
			return FALSE
		if((reagent.overdose > 0 && current + dose >= reagent.overdose) || (reagent.overdose_critical > 0 && current + dose >= reagent.overdose_critical))
			return FALSE
	return TRUE

/datum/dima_bot/proc/appropriate_medicine(mob/living/carbon/human/patient, datum/reagents/medicine)
	if(!medicine)
		return FALSE
	for(var/datum/reagent/reagent in medicine.reagent_list)
		switch(reagent.id)
			if("bicaridine", "meralyne")
				if(patient.getBruteLoss() > 5)
					return TRUE
			if("kelotane", "dermaline")
				if(patient.getFireLoss() > 5)
					return TRUE
			if("anti_toxin")
				if(patient.getToxLoss() > 5)
					return TRUE
			if("dexalin", "dexalinp")
				if(patient.getOxyLoss() > 5)
					return TRUE
			if("tramadol")
				if(patient.pain.get_pain_percentage() > 20)
					return TRUE
			if("tricordrazine")
				if(patient.getBruteLoss() + patient.getFireLoss() + patient.getToxLoss() + patient.getOxyLoss() > 10)
					return TRUE
	return FALSE

/// Exactly one real treatment action. Scan -> wound dressings -> splints -> drugs.
/// Caller owns working flag; never call shared AI's unbounded start_healing routine.
/datum/dima_bot/proc/treat_patient(mob/living/carbon/human/patient, generation, injectors_only = FALSE)
	if(!treatment_valid(patient, generation) || !needs_treatment(patient))
		return FALSE
	for(var/datum/ai_action/action as anything in brain.ongoing_actions.Copy())
		if(action.action_flags & ACTION_USING_HANDS)
			qdel(action)
	brain.primary_weapon?.set_target(null)
	bot.a_intent_change(INTENT_HELP)
	var/list/items = owned_items()
	if(last_scanned_patient != patient || world.time >= scan_valid_until)
		var/obj/item/device/healthanalyzer/scanner = locate() in items
		if(!scanner || !hold_medical_item(scanner))
			return FALSE
		var/old_popup = scanner.popup_window
		scanner.popup_window = FALSE
		// The tethered scanner's text-report branch assumes a display already exists.
		// Prepare its real scan datum without opening a player-only UI on an NPC.
		if(istype(scanner, /obj/item/device/healthanalyzer/soul))
			if(!scanner.last_health_display)
				scanner.last_health_display = new(patient)
			else
				scanner.last_health_display.target_mob = patient
		scanner.attack(patient, bot)
		if(istype(scanner, /obj/item/device/healthanalyzer/soul))
			var/obj/item/device/healthanalyzer/soul/tethered = scanner
			if(tethered.connected_to)
				tethered.disconnect()
		scanner.popup_window = old_popup
		last_scanned_patient = patient
		scan_valid_until = world.time + 30 SECONDS
		return_medical_item(scanner)
		return TRUE
	for(var/obj/limb/limb as anything in patient.limbs)
		if(limb.status & LIMB_DESTROYED)
			continue
		var/need_brute = !!(locate(/datum/effects/bleeding/external) in limb.bleeding_effects_list)
		var/need_burn = FALSE
		for(var/datum/wound/wound in limb.wounds)
			if(wound.internal)
				continue
			if(wound.damage_type == BURN)
				if(!(wound.salved & (WOUND_BANDAGED|WOUND_SUTURED)))
					need_burn = TRUE
			else if(!(wound.bandaged & (WOUND_BANDAGED|WOUND_SUTURED)))
				need_brute = TRUE
		var/obj/item/stack/medical/dressing = null
		if(need_brute)
			dressing = locate(/obj/item/stack/medical/advanced/bruise_pack) in items
			if(!dressing)
				dressing = locate(/obj/item/stack/medical/bruise_pack) in items
		if(!dressing && need_burn)
			dressing = locate(/obj/item/stack/medical/advanced/ointment) in items
			if(!dressing)
				dressing = locate(/obj/item/stack/medical/ointment) in items
		if(dressing && dressing.amount > 0 && hold_medical_item(dressing))
			bot.zone_selected = limb.name
			if(do_after(bot, 1 SECONDS, INTERRUPT_ALL, BUSY_ICON_MEDICAL, patient) && treatment_valid(patient, generation))
				dressing.attack(patient, bot)
			return_medical_item(dressing)
			return TRUE
	for(var/obj/limb/limb as anything in patient.limbs)
		if(!limb.is_broken() || (limb.status & (LIMB_SPLINTED|LIMB_DESTROYED)))
			continue
		var/obj/item/stack/medical/splint/splints = locate() in items
		if(splints && hold_medical_item(splints))
			bot.zone_selected = limb.name
			splints.attack(patient, bot)
			return_medical_item(splints)
			return TRUE
	var/list/drugs = list()
	if(!injectors_only && patient.stat == CONSCIOUS)
		for(var/obj/item/reagent_container/pill/pill in items)
			if(istype(pill.loc, /obj/item/storage/pill_bottle))
				drugs += pill
	for(var/obj/item/reagent_container/drug in items)
		drugs |= drug
	for(var/obj/item/reagent_container/medicine in drugs)
		var/is_injector = istype(medicine, /obj/item/reagent_container/hypospray/autoinjector)
		var/is_pill = istype(medicine, /obj/item/reagent_container/pill)
		if(!is_injector && (!is_pill || injectors_only || patient.stat != CONSCIOUS))
			continue
		var/obj/item/storage/pill_bottle/bottle = is_pill && istype(medicine.loc, /obj/item/storage/pill_bottle) ? medicine.loc : null
		if(bottle && bottle.skilllock && !skillcheck(bot, SKILL_MEDICAL, SKILL_MEDICAL_MEDIC))
			continue
		var/dose = is_injector ? min(medicine.amount_per_transfer_from_this, medicine.reagents.total_volume) : medicine.reagents.total_volume
		if(!appropriate_medicine(patient, medicine.reagents) || !safe_dose(patient, medicine.reagents, dose) || !hold_medical_item(medicine))
			continue
		if(do_after(bot, 2 SECONDS, INTERRUPT_ALL, BUSY_ICON_MEDICAL, patient) && treatment_valid(patient, generation) && safe_dose(patient, medicine.reagents, dose))
			medicine.reagents.set_source_mob(bot)
			log_admin("Dima Bot [bot] treated [patient] with [medicine] ([dose]u).")
			bot.visible_message(SPAN_NOTICE("[bot] оказывает помощь [patient] с помощью [medicine]."))
			if(is_injector)
				medicine.reagents.trans_to(patient, dose)
				var/obj/item/reagent_container/hypospray/autoinjector/injector = medicine
				injector.update_uses_left()
				injector.update_icon()
			else
				ingest_reserved_dose(patient, medicine.reagents, dose)
				bot.drop_inv_item_on_ground(medicine)
				qdel(medicine)
		return_medical_item(medicine)
		if(bottle && !QDELETED(bottle))
			return_medical_item(bottle)
		return TRUE
	return FALSE

/datum/dima_bot/proc/medical_step()
	set waitfor = FALSE
	if(working || order != "heal" || !commander)
		return
	if(!needs_treatment(commander))
		finish_work("Помощь оказана.")
		return
	if(!bot.Adjacent(commander))
		move_for_order(get_turf(commander))
		return
	working = TRUE
	var/generation = order_generation
	var/treated = treat_patient(commander, generation)
	working = FALSE
	if(generation == order_generation && order == "heal" && !treated)
		finish_work("Пока достаточно. Для дальнейшего лечения нужен врач или другие препараты.")

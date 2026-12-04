/datum/dima_bot
	var/mob/living/carbon/human/carried_wounded
	var/carry_loading = FALSE
	var/obj/item/weapon/gun/carrier_previous_weapon

/datum/dima_bot/proc/valid_wounded(mob/living/carbon/human/patient)
	return ishuman(patient) && patient != bot && !QDELETED(patient) && patient.stat != DEAD && is_ally(patient) && needs_treatment(patient) && !patient.anchored && (!patient.pulledby || patient.pulledby == bot)

/datum/dima_bot/proc/clear_wounded_carry()
	if(bot && carried_wounded && bot.pulling == carried_wounded)
		bot.stop_pulling()
	carried_wounded = null
	carry_loading = FALSE
	if(carrier_previous_weapon && !QDELETED(carrier_previous_weapon) && (carrier_previous_weapon in owned_items()))
		brain.set_primary_weapon(carrier_previous_weapon)
	carrier_previous_weapon = null
	brain.action_blacklist -= /datum/ai_action/select_primary

/datum/dima_bot/proc/drop_wounded()
	if(!carried_wounded || bot.pulling != carried_wounded || bot.grab_level != GRAB_CARRY)
		return FALSE
	clear_wounded_carry()
	say_bank("wounded_drop")
	finish_work(null)
	close_panel()
	return TRUE

/datum/dima_bot/proc/wounded_carry_step()
	set waitfor = FALSE
	if(carry_loading || working)
		return
	if(!carried_wounded)
		var/datum/component/dima_bot_controls/controls = commander?.GetComponent(/datum/component/dima_bot_controls)
		if(!controls || controls.pending_logistics != src || world.time > controls.logistics_expires)
			finish_work("Раненый не указан. Жду нового приказа.")
		return
	if(!valid_wounded(carried_wounded))
		clear_wounded_carry()
		order_blocked("Не могу забрать этого раненого.")
		return
	if(bot.grab_level == GRAB_CARRY && bot.pulling == carried_wounded)
		if(commander && get_dist(bot, commander) > 2)
			move_for_order(get_turf(commander))
		return
	if(!bot.Adjacent(carried_wounded))
		move_for_order(get_turf(carried_wounded))
		return
	carry_loading = TRUE
	working = TRUE
	pause_hand_actions()
	var/generation = order_generation
	brain.clear_main_hand()
	bot.a_intent_change(INTENT_GRAB)
	bot.skills.set_skill(SKILL_FIREMAN, max(SKILL_FIREMAN_TRAINED, bot.skills.get_skill_level(SKILL_FIREMAN)))
	bot.start_pulling(carried_wounded)
	var/obj/item/grab/grip = locate() in bot.contents
	if(grip && bot.pulling == carried_wounded && bot.grab_level == GRAB_PASSIVE)
		bot.resisting = FALSE
		var/ready = do_after(bot, 2 SECONDS * bot.get_skill_duration_multiplier(SKILL_CQC) + world.tick_lag, INTERRUPT_ALL, BUSY_ICON_FRIENDLY, carried_wounded)
		if(ready && generation == order_generation && valid_wounded(carried_wounded))
			grip.attack_self(bot)
	if(generation == order_generation && valid_wounded(carried_wounded) && bot.grab_level == GRAB_AGGRESSIVE)
		bot.resisting = FALSE
		bot.MouseDrop_T(carried_wounded, bot)
	if(generation == order_generation && bot.pulling == carried_wounded && bot.grab_level == GRAB_CARRY)
		carrier_previous_weapon = brain.primary_weapon
		brain.holster_primary()
		brain.action_blacklist |= /datum/ai_action/select_primary
		for(var/obj/item/weapon/gun/sidearm in owned_items())
			if(!istype(sidearm, /obj/item/weapon/gun/pistol) && !istype(sidearm, /obj/item/weapon/gun/revolver))
				continue
			if(sidearm.ai_can_use(bot, brain))
				if(istype(bot.get_active_hand(), /obj/item/grab))
					bot.swap_hand()
				brain.set_primary_weapon(sidearm)
				brain.unholster_primary()
				brain.ensure_primary_hand(sidearm)
				break
		say_bank("wounded_pickup")
	else if(generation == order_generation)
		clear_wounded_carry()
		order_blocked("Не удалось поднять раненого. Жду нового приказа.")
	working = FALSE
	carry_loading = FALSE

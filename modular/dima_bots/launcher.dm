/datum/dima_bot
	var/next_launcher_shot = 0
	var/launcher_prepare_deadline = 0

/datum/dima_bot/proc/launcher()
	var/obj/item/attachable/attachment = brain.primary_weapon?.attachments["under"]
	return istype(attachment, /obj/item/attachable/attached_gun/grenade) ? attachment : null

/datum/dima_bot/proc/compatible_grenade(obj/item/explosive/grenade/grenade)
	var/obj/item/attachable/attached_gun/grenade/underbarrel = launcher()
	return istype(grenade) && !QDELETED(grenade) && !grenade.active && grenade.underslug_launchable && underbarrel && grenade.caliber == underbarrel.caliber && !istype(grenade, /obj/item/explosive/grenade/high_explosive/airburst/canister)

/datum/dima_bot/proc/grenade_stock()
	var/count = 0
	for(var/obj/item/explosive/grenade/grenade in owned_items())
		if(compatible_grenade(grenade))
			count++
	return count

/datum/dima_bot/proc/compatible_supply(obj/item/item)
	if(istype(item, /obj/item/ammo_magazine))
		return spare_magazine_count() < 6 && compatible_magazine(item)
	return grenade_stock() < 4 && compatible_grenade(item)

/datum/dima_bot/proc/safe_launcher_target()
	if(!launcher() || carried_wounded || bot.pulling || working || world.time < next_launcher_shot)
		return null
	var/list/enemies = scan_visible_threats()
	if(length(enemies) <= 5)
		return null
	for(var/mob/living/target in enemies)
		if(get_dist(bot, target) < 6 || !safe_firing_line(get_turf(bot), target))
			continue
		var/count = 0
		for(var/mob/living/enemy in enemies)
			if(get_dist(enemy, target) <= 3)
				count++
		if(count <= 5)
			continue
		var/unsafe = FALSE
		for(var/mob/living/friendly in range(5, target))
			if(friendly.stat != DEAD && (friendly == bot || friendly == commander || brain.faction_check(friendly) || friendly.faction in brain.neutral_factions))
				unsafe = TRUE
				break
		if(!unsafe)
			return target
	return null

/datum/dima_bot/proc/launcher_step()
	set waitfor = FALSE
	var/obj/item/attachable/attached_gun/grenade/underbarrel = launcher()
	if(!underbarrel || working || bot.pulling || carried_wounded)
		return
	var/obj/item/weapon/gun/gun = brain.primary_weapon
	if(!underbarrel.current_rounds && !underbarrel.in_chamber)
		var/obj/item/explosive/grenade/round
		for(var/obj/item/explosive/grenade/candidate in owned_items())
			if(compatible_grenade(candidate))
				round = candidate
				break
		if(!round)
			return
		working = TRUE
		var/generation = order_generation
		if(hold_medical_item(round))
			bot.resisting = FALSE
			if(do_after(bot, 1 SECONDS, INTERRUPT_ALL, BUSY_ICON_FRIENDLY) && generation == order_generation && compatible_grenade(round) && launcher() == underbarrel)
				if(underbarrel.has_breech && !underbarrel.breech_open)
					underbarrel.pump(bot)
				underbarrel.reload_attachment(round, bot)
				if(underbarrel.breech_open)
					underbarrel.pump(bot)
			if(!QDELETED(round) && round.loc != underbarrel)
				return_medical_item(round)
		working = FALSE
		return
	var/mob/living/target = safe_launcher_target()
	if(!target)
		return
	if(!launcher_prepare_deadline)
		launcher_prepare_deadline = world.time + max(3 SECONDS, gun.wield_delay + 1 SECONDS)
	if(world.time > launcher_prepare_deadline)
		next_launcher_shot = world.time + 5 SECONDS
		launcher_prepare_deadline = 0
		return
	brain.unholster_primary()
	brain.ensure_primary_hand(gun)
	brain.gun_data.before_fire(gun, bot, brain)
	if(!(gun.flags_item & WIELDED))
		return
	if((istype(underbarrel, /obj/item/attachable/attached_gun/grenade/mk1) && !underbarrel.in_chamber) || (underbarrel.has_breech && !underbarrel.cocked))
		if(!underbarrel.breech_open)
			underbarrel.pump(bot)
		underbarrel.pump(bot)
		if(istype(underbarrel, /obj/item/attachable/attached_gun/grenade/mk1))
			underbarrel.cocked = TRUE
	if(!safe_launcher_target() || !gun.able_to_fire(bot))
		return
	var/obj/item/attachable/previous = gun.active_attachable
	if(previous && previous != underbarrel)
		previous.activate_attachment(gun, bot, TRUE)
	underbarrel.activate_attachment(gun, bot)
	var/before = underbarrel.current_rounds + !!underbarrel.in_chamber
	if(safe_launcher_target() == target)
		bot.a_intent_change(INTENT_HARM)
		gun.Fire(target, bot)
	if(underbarrel.current_rounds + !!underbarrel.in_chamber < before)
		launcher_prepare_deadline = 0
		next_launcher_shot = world.time + 8 SECONDS
		say_bank("launcher")
	underbarrel.activate_attachment(gun, bot, TRUE)
	if(previous && previous != underbarrel)
		previous.activate_attachment(gun, bot)

/datum/ai_action/dima_launcher
	name = "Dima Bot Underbarrel"
	action_flags = ACTION_USING_HANDS|ACTION_USING_LEGS

/datum/ai_action/dima_launcher/get_weight(datum/human_ai_brain/brain)
	var/datum/dima_bot/controller = brain.dima_controller
	if(!controller || controller.working || controller.bot.pulling || controller.carried_wounded)
		return 0
	var/obj/item/attachable/attached_gun/grenade/underbarrel = controller.launcher()
	if(!underbarrel)
		return 0
	var/reloading = !underbarrel.current_rounds && !underbarrel.in_chamber
	if(reloading && !controller.grenade_stock())
		return 0
	var/safe_target = controller.safe_launcher_target()
	if((!reloading && !safe_target) || (reloading && (brain.in_combat || brain.current_target) && !safe_target))
		controller.launcher_prepare_deadline = 0
		return 0
	// The shared scheduler does not preempt ongoing hand actions by weight.
	// Stop only our firing action; never delete a native asynchronous reload.
	for(var/datum/ai_action/fire_at_target/dima/firing in brain.ongoing_actions.Copy())
		qdel(firing)
	return 20

/datum/ai_action/dima_launcher/trigger_action()
	brain?.dima_controller?.launcher_step()
	return ONGOING_ACTION_COMPLETED

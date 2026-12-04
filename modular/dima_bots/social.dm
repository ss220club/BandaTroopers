/datum/dima_bot
	var/list/remaining_idle_lines = list()
	var/list/gunfire_watchers = list()
	var/next_social_tick = 0
	var/next_idle_line = 0
	var/next_extra_idle_line = 0
	var/list/remaining_extra_idle = list()
	var/next_smoke = 0
	var/next_gunfire_watch = 0
	var/next_gunfire_line = 0
	var/next_contact_line = 0
	var/next_hug_line = 0
	var/next_ammo_pickup = 0
	var/atom/last_announced_enemy
	var/wants_smoke = FALSE
	var/smoke_gift_pending = FALSE
	var/obj/item/storage/fancy/cigarettes/gifted_cigarettes
	var/self_care_kind

/datum/dima_bot/proc/initialize_social()
	var/list/idle_bank = GLOB.dima_voice_lines["idle"]
	remaining_idle_lines = idle_bank.Copy()
	next_idle_line = world.time + 10 MINUTES
	next_extra_idle_line = world.time + 20 MINUTES
	var/list/extra = GLOB.dima_voice_lines["idle_extra"]
	remaining_extra_idle = extra.Copy()
	next_smoke = world.time + rand(30 MINUTES, 40 MINUTES)
	randomize_identity()
	configure_voice()

/datum/dima_bot/proc/cleanup_social()
	for(var/mob/shooter in gunfire_watchers)
		if(shooter && !QDELETED(shooter))
			UnregisterSignal(shooter, list(COMSIG_MOB_FIRED_GUN, COMSIG_MOB_FIRED_GUN_ATTACHMENT))
	gunfire_watchers.Cut()
	gifted_cigarettes = null
	last_announced_enemy = null

/datum/dima_bot/proc/watch_gunfire()
	if(world.time < next_gunfire_watch)
		return
	next_gunfire_watch = world.time + 5 SECONDS
	gunfire_watchers -= null
	for(var/mob/shooter in gunfire_watchers.Copy())
		if(QDELETED(shooter) || shooter.z != bot.z || get_dist(bot, shooter) > 12)
			UnregisterSignal(shooter, list(COMSIG_MOB_FIRED_GUN, COMSIG_MOB_FIRED_GUN_ATTACHMENT))
			gunfire_watchers -= shooter
	for(var/mob/living/carbon/human/shooter in range(12, bot))
		if(shooter == bot || (shooter in gunfire_watchers))
			continue
		gunfire_watchers += shooter
		RegisterSignal(shooter, COMSIG_MOB_FIRED_GUN, PROC_REF(hear_gunfire))
		RegisterSignal(shooter, COMSIG_MOB_FIRED_GUN_ATTACHMENT, PROC_REF(hear_gunfire))

/datum/dima_bot/proc/hear_gunfire(mob/shooter, obj/item/weapon)
	SIGNAL_HANDLER
	if(!bot || QDELETED(bot) || bot.client || bot.stat != CONSCIOUS || isdeaf(bot) || brain.in_combat || world.time < next_gunfire_line || shooter.z != bot.z)
		return
	var/distance = get_dist(bot, shooter)
	var/hearing_range = 12
	if(isgun(weapon))
		var/obj/item/weapon/gun/gun = weapon
		if(gun.flags_gun_features & GUN_SILENCED)
			hearing_range = 4
	if(distance <= 3 || distance > hearing_range)
		return
	next_gunfire_line = world.time + 1 MINUTES
	INVOKE_ASYNC(src, PROC_REF(say_bank), "shots")

/datum/dima_bot/proc/take_idle_line()
	if(!length(remaining_idle_lines))
		return
	var/line = pick(remaining_idle_lines)
	remaining_idle_lines -= line
	return line

/datum/dima_bot/proc/announce_contact()
	var/mob/living/target = brain.current_target
	if(!target)
		last_announced_enemy = null
		return
	if(target == last_announced_enemy || world.time < next_contact_line || brain.faction_check(target) || !(target in view(brain.view_distance, bot)))
		return
	var/bank = isxeno(target) ? "xeno" : ishuman(target) ? "human" : null
	if(!bank)
		return
	next_contact_line = world.time + 10 SECONDS
	last_announced_enemy = target
	say_bank(bank)

/datum/dima_bot/proc/hug_response(mob/living/carbon/hugger)
	if(!hugger || bot.client || bot.stat != CONSCIOUS || world.time < next_hug_line)
		return
	next_hug_line = world.time + 5 SECONDS
	say_bank("hug")

/mob/living/carbon/human/dima_bot/help_shake_act(mob/living/carbon/hugger)
	var/actually_hugging = hugger != src && !HAS_TRAIT(src, TRAIT_FLOORED) && !HAS_TRAIT(src, TRAIT_KNOCKEDOUT) && !HAS_TRAIT(src, TRAIT_INCAPACITATED) && body_position != LYING_DOWN && !sleeping
	. = ..()
	if(actually_hugging)
		var/datum/dima_bot/controller = get_ai_brain()?.dima_controller
		controller?.hug_response(hugger)

/// Donated magazines are reserved for players, so bots do not immediately reclaim gifts.
/datum/component/dima_donated_ammo
	dupe_mode = COMPONENT_DUPE_UNIQUE

/datum/dima_bot/proc/pickup_compatible_ammo()
	if(working || !brain.primary_weapon || world.time < next_ammo_pickup)
		return FALSE
	next_ammo_pickup = world.time + 5 SECONDS
	for(var/obj/item/magazine in view(1, bot))
		if(!isturf(magazine.loc) || !bot.Adjacent(magazine) || !compatible_supply(magazine) || magazine.GetComponent(/datum/component/dima_donated_ammo))
			continue
		for(var/obj/item/storage/storage in owned_items())
			if(!storage.can_be_inserted(magazine, bot, TRUE))
				continue
			if(storage.handle_item_insertion(magazine, TRUE, bot))
				brain.appraise_inventory()
				say_bank("ammo_pickup")
				return TRUE
	if(grenade_stock() < 4)
		var/checked = 0
		for(var/obj/source in view(1, bot))
			if(++checked > 128)
				break
			if(!valid_supply_source(source) || !bot.Adjacent(source))
				continue
			for(var/obj/item/explosive/grenade/grenade in supply_contents(source))
				if(!compatible_grenade(grenade))
					continue
				for(var/obj/item/storage/storage in owned_items())
					if(storage.can_be_inserted(grenade, bot, TRUE))
						if(istype(grenade.loc, /obj/item/storage))
							var/obj/item/storage/previous = grenade.loc
							previous.remove_from_storage(grenade, get_turf(bot))
						if(storage.handle_item_insertion(grenade, TRUE, bot))
							brain.appraise_inventory()
							source.update_icon()
							return TRUE
	return FALSE

/datum/dima_bot/proc/social_tick()
	if(!bot || QDELETED(bot) || bot.client || bot.stat != CONSCIOUS || world.time < next_social_tick)
		return
	next_social_tick = world.time + 2 SECONDS
	remember_visible_hostile()
	watch_gunfire()
	announce_contact()
	if(repair_in_progress && order == "follow" && commander && get_dist(bot, commander) > 3)
		bot.resisting = TRUE
	if(brain.in_combat || brain.current_target)
		if(self_care_kind || repair_in_progress)
			bot.resisting = TRUE
		return
	if(working || casualty || carried_wounded || rescue_stage || (order in list("resupply", "haul", "reinforce")))
		return
	if(world.time >= next_idle_line && length(remaining_idle_lines))
		next_idle_line = world.time + 10 MINUTES
		bot.say(take_idle_line())
	if(world.time >= next_extra_idle_line && length(remaining_extra_idle))
		next_extra_idle_line = world.time + 20 MINUTES
		var/extra = pick(remaining_extra_idle)
		remaining_extra_idle -= extra
		bot.say(extra)
	if(pickup_compatible_ammo())
		return
	if(bot.nutrition + bot.reagents.get_reagent_amount("nutriment") * 25 < NUTRITION_LOW)
		eat_ration()
	else if(world.time >= next_smoke || smoke_gift_pending)
		smoke_break()

/datum/ai_action/dima_awareness
	name = "Dima Bot Awareness"

/datum/ai_action/dima_awareness/get_weight(datum/human_ai_brain/brain)
	return brain.dima_controller ? 1 : 0

/datum/ai_action/dima_awareness/trigger_action()
	brain?.dima_controller?.social_tick()
	return ONGOING_ACTION_COMPLETED

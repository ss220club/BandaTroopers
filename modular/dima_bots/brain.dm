/datum/human_ai_brain/dima
	var/player_pause = FALSE
	var/resume_posture = FALSE
	var/was_incapacitated = FALSE
	var/recover_standing = FALSE

/// Only factory-created Dima bots use this brain; shared HumanAI stays unchanged.
/datum/human_ai_brain/dima/process(delta_time)
	if(!has_valid_tied_human())
		return ..()
	if(tied_human.client)
		if(!player_pause)
			player_pause = TRUE
			for(var/datum/ai_action/action as anything in ongoing_actions.Copy())
				qdel(action)
			primary_weapon?.set_target(null)
		return
	player_pause = FALSE
	var/automatic_down = tied_human.stat != CONSCIOUS || tied_human.is_mob_incapacitated() || ((locate(/datum/effects/crit) in tied_human.effects_list) && (tied_human.status_flags & CANKNOCKOUT))
	if(automatic_down && !was_incapacitated)
		was_incapacitated = TRUE
		recover_standing = !tied_human.resting
	else if(!automatic_down && was_incapacitated)
		was_incapacitated = FALSE
		if(recover_standing && !tied_human.buckled)
			resume_posture = TRUE
	if(resume_posture)
		resume_standing()
	if((tied_human.buckled || tied_human.resting) && tied_human.stat == CONSCIOUS && !tied_human.is_mob_incapacitated())
		last_process_tick = world.time
		wake_rethink_queued_at = -1
		clear_navigation_path()
		for(var/datum/ai_action/action as anything in ongoing_actions.Copy())
			qdel(action)
		primary_weapon?.set_target(null)
		return
	. = ..()
	dima_controller?.update_combat_intent()

/datum/human_ai_brain/dima/exit_combat()
	. = ..()
	if(!tied_human?.client)
		dima_controller?.update_combat_intent()

/datum/dima_bot/proc/update_combat_intent()
	if(!bot || QDELETED(bot) || bot.client || working || carry_loading)
		return
	if(brain.current_target && get_dist(bot, brain.current_target) <= 1)
		bot.a_intent_change(INTENT_HARM)
	else if(!brain.in_combat && !brain.current_target)
		bot.a_intent_change(INTENT_HELP)

/datum/ai_action/fire_at_target/dima/get_weight(datum/human_ai_brain/brain)
	return brain.dima_controller ? ..() : 0

/datum/ai_action/fire_at_target/dima/trigger_action()
	var/datum/dima_bot/controller = brain?.dima_controller
	var/mob/living/target = brain?.current_target
	if(!controller || controller.bot.client)
		return ONGOING_ACTION_COMPLETED
	if(!target || !controller.bot.Adjacent(target))
		return ..()
	if(controller.working || !brain.primary_weapon || brain.should_reload() || !controller.safe_firing_line(get_turf(controller.bot), target))
		return ONGOING_ACTION_COMPLETED
	var/obj/item/weapon/gun/gun = brain.primary_weapon
	stop_firing(brain)
	brain.unholster_primary()
	brain.ensure_primary_hand(gun)
	brain.gun_data.before_fire(gun, controller.bot, brain)
	controller.bot.face_atom(target)
	controller.bot.a_intent_change(INTENT_HARM)
	if(gun.able_to_fire(controller.bot) && controller.bot.Adjacent(target) && controller.safe_firing_line(get_turf(controller.bot), target))
		INVOKE_ASYNC(gun, TYPE_PROC_REF(/obj/item/weapon/gun, attack), target, controller.bot)
	return ONGOING_ACTION_UNFINISHED

/datum/human_ai_brain/dima/proc/resume_standing()
	if(!has_valid_tied_human() || tied_human.client)
		return
	if(tied_human.buckled)
		tied_human.buckled.unbuckle()
	if(tied_human.resting)
		tied_human.set_resting(FALSE, TRUE)
	resume_posture = !!tied_human.buckled || tied_human.resting

/// Movement is owned by Dima orders/tactics, not the shared recursive cover planner.
/datum/human_ai_brain/dima/try_cover(angle, atom/source)
	return FALSE

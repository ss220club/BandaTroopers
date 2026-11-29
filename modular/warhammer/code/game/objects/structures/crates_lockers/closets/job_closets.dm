/obj/structure/closet/secure_closet/job_locker/imperial_specialist
	name = "specialist locker"
	req_access = list(ACCESS_MARINE_SPECPREP)
	var/claimed = FALSE
	var/role_lock = TRUE


/obj/structure/closet/secure_closet/job_locker/imperial_specialist/attack_hand(mob/living/user)
	if(!claimed)
		if(!can_claim_kit(user) || !equipment_giver(user))
			return
		locked = FALSE
	return ..()

/obj/structure/closet/secure_closet/job_locker/imperial_specialist/togglelock(mob/living/user)
	if(!claimed)
		if(!can_claim_kit(user) || !equipment_giver(user))
			return
	return ..()

/obj/structure/closet/secure_closet/job_locker/imperial_specialist/proc/can_claim_kit(mob/living/user)
	if(!ishuman(user) || !allowed(user))
		return FALSE
	var/mob/living/carbon/human/human = user
	if(role_lock && (!(human.job in list(JOB_SQUAD_SPECIALIST, JOB_IMPPLAT_SPECIALIST, JOB_IMP_SPECIALIST)) || !human.get_idcard()))
		to_chat(user, SPAN_WARNING("You aren't the right occupation for this locker."))
		return FALSE
	return TRUE

/obj/structure/closet/secure_closet/job_locker/imperial_specialist/proc/equipment_giver(mob/living/user, chosen_kit)
	var/static/list/spec_equipment_list = list(
		"Rocket launcher kit" = /obj/item/storage/box/spec/imperial_launcher,
		"Plasmagun kit" = /obj/item/storage/box/spec/imperial_plasma,
		"Flamer Kit" = /obj/item/storage/box/spec/imperial_flamer,
		"Volleygun Kit" = /obj/item/storage/box/spec/imperial_volleygun,
		)

	if(!chosen_kit)
		chosen_kit = tgui_input_list(user, "Equipment Selection", "Select your equipment", spec_equipment_list)

	if(!chosen_kit)
		to_chat(user, SPAN_WARNING("You decide to think on it."))
		return

	if(claimed || !can_claim_kit(user))
		to_chat(user, SPAN_WARNING("You already got a kit!"))
		return

	chosen_kit = spec_equipment_list[chosen_kit]
	if(!chosen_kit)
		return FALSE
	claimed = TRUE
	new chosen_kit(src)
	return TRUE


/obj/structure/closet/secure_closet/job_locker/stormtrooper_specialist
	name = "specialist locker"
	req_access = list(ACCESS_MARINE_SPECPREP)
	var/claimed = FALSE
	var/role_lock = TRUE


/obj/structure/closet/secure_closet/job_locker/stormtrooper_specialist/attack_hand(mob/living/user)
	if(!claimed)
		if(!can_claim_kit(user) || !equipment_giver(user))
			return
		locked = FALSE
	return ..()

/obj/structure/closet/secure_closet/job_locker/stormtrooper_specialist/togglelock(mob/living/user)
	if(!claimed)
		if(!can_claim_kit(user) || !equipment_giver(user))
			return
	return ..()

/obj/structure/closet/secure_closet/job_locker/stormtrooper_specialist/proc/can_claim_kit(mob/living/user)
	if(!ishuman(user) || !allowed(user))
		return FALSE
	var/mob/living/carbon/human/human = user
	if(role_lock && (!(human.job in list(JOB_SQUAD_SPECIALIST, JOB_STRMPLAT_SPECIALIST, JOB_STRM_SPECIALIST)) || !human.get_idcard()))
		to_chat(user, SPAN_WARNING("You aren't the right occupation for this locker."))
		return FALSE
	return TRUE

/obj/structure/closet/secure_closet/job_locker/stormtrooper_specialist/proc/equipment_giver(mob/living/user, chosen_kit)
	var/static/list/spec_equipment_list = list(
		"Rocket launcher kit" = /obj/item/storage/box/spec/imperial_launcher,
		"Plasmagun kit" = /obj/item/storage/box/spec/imperial_plasma,
		"Melta Kit" = /obj/item/storage/box/spec/imperial_melta,
		"Volleygun Kit" = /obj/item/storage/box/spec/imperial_volleygun_elite,
		)

	if(!chosen_kit)
		chosen_kit = tgui_input_list(user, "Equipment Selection", "Select your equipment", spec_equipment_list)

	if(!chosen_kit)
		to_chat(user, SPAN_WARNING("You decide to think on it."))
		return

	if(claimed || !can_claim_kit(user))
		to_chat(user, SPAN_WARNING("You already got a kit!"))
		return

	chosen_kit = spec_equipment_list[chosen_kit]
	if(!chosen_kit)
		return FALSE
	claimed = TRUE
	new chosen_kit(src)
	return TRUE


/obj/structure/closet/secure_closet/platoon_sergeant_squad_lead
	name = "squad leader locker"
	desc = "A secure storage unit for the squad leader."
	req_one_access = list(ACCESS_MARINE_LEADER)

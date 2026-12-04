// Preserve source regenerative absorption only on the new plate; existing plates keep their bonus-based behavior.
/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc
	armor_bonus_bullet = 0
	armor_bonus_bomb = 0
	armor_bonus_internaldamage = 0
	var/FF_projectile_durability_mult = 0.3
	var/hostile_projectile_durability_mult = 1

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/proc/get_damage_status()
	var/percentage = floor(armor_health / armor_maxhealth * 100)
	switch(percentage)
		if(0)
			. = "It is broken."
			if(scrappable)
				. += " If you had two, you could repair it."
		if(1 to 19)
			. = "It is crumbling apart!"
		if(20 to 49)
			. = "It is seriously damaged."
		if(50 to 79)
			. = "It is moderately damaged."
		if(80 to 99)
			. = "It is slightly damaged."
		else
			. = "It is in pristine condition."

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/on_attached(obj/item/clothing/S, mob/living/carbon/human/user)
	. = ..()
	if(.)
		RegisterSignal(S, COMSIG_ITEM_EQUIPPED, PROC_REF(check_to_signal))
		RegisterSignal(S, COMSIG_ITEM_DROPPED, PROC_REF(unassign_signals))

		if(istype(user) && user.w_uniform == S)
			check_to_signal(S, user, WEAR_BODY)

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/on_removed(mob/living/user, obj/item/clothing/C)
	. = ..()
	if(.)
		unassign_signals(C, user)
		UnregisterSignal(C, list(
			COMSIG_ITEM_EQUIPPED,
			COMSIG_ITEM_DROPPED
		))

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/proc/check_to_signal(obj/item/clothing/S, mob/living/user, slot)
	SIGNAL_HANDLER

	if(slot == WEAR_BODY)
		RegisterSignal(user, COMSIG_HUMAN_BULLET_ACT, PROC_REF(take_bullet_damage))
	else
		unassign_signals(S, user)

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/proc/unassign_signals(obj/item/clothing/S, mob/living/user)
	SIGNAL_HANDLER

	UnregisterSignal(user, list(
		COMSIG_HUMAN_XENO_ATTACK,
		COMSIG_HUMAN_BULLET_ACT
	))

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/proc/take_bullet_damage(mob/living/carbon/human/user, damage, ammo_flags, obj/projectile/P)
	SIGNAL_HANDLER
	if(!P || damage <= 0 || (ammo_flags & (AMMO_IGNORE_ARMOR|AMMO_ACIDIC)))
		return
	if(!is_armor)
		return
	var/damage_to_nullify = armor_health
	var/final_proj_mult = FF_projectile_durability_mult

	var/mob/living/pfirer = P.firer
	if(!istype(pfirer) || user.faction != pfirer.faction)
		final_proj_mult = hostile_projectile_durability_mult
	armor_health = max(armor_health - damage*final_proj_mult, 0)

	update_icon()
	if(!armor_health && damage_to_nullify)
		user.show_message(SPAN_WARNING("You feel [src] break apart."), null, null, null, CHAT_TYPE_ARMOR_DAMAGE)
		playsound(user, armor_shattersound, 35, TRUE)

	if(damage_to_nullify)
		playsound(user, armor_hitsound, 25, TRUE)
		P.play_hit_effect(user)
		return COMPONENT_CANCEL_BULLET_ACT

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/get_examine_text(mob/user)
	var/list/examine_parts = ..()
	. = examine_parts
	for(var/part in examine_parts.Copy())
		if(istext(part) && (findtext(part, "additional protection") || findtext(part, "cannot be broken")))
			. -= part
	. += SPAN_NOTICE(get_damage_status())

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/additional_examine_text()
	return ". [get_damage_status()]"

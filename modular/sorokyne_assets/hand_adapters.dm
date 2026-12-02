/// PR119 supplies distinct inventory/worn frames, but no dedicated hand frames.
/// Use CM's small clothing hand representations; never place inventory art over a body.
/obj/item/proc/sorokyne_clothing_hand(slot, state)
	if(slot != WEAR_L_HAND && slot != WEAR_R_HAND)
		return
	var/hand_icon = slot == WEAR_L_HAND ? 'icons/mob/humans/onmob/items_lefthand_0.dmi' : 'icons/mob/humans/onmob/items_righthand_0.dmi'
	return overlay_image(hand_icon, state, color, RESET_COLOR)

/obj/item/clothing/head/cmcap/upp/beret/army/get_mob_overlay(mob/user, slot)
	return sorokyne_clothing_hand(slot, "helmet") || ..()

/obj/item/clothing/head/cmcap/upp/beret/sof/get_mob_overlay(mob/user, slot)
	return sorokyne_clothing_hand(slot, "helmet") || ..()

/obj/item/clothing/under/marine/veteran/upp/army/alt/get_mob_overlay(mob/user, slot)
	return sorokyne_clothing_hand(slot, "u_marine_jumpsuit") || ..()

/obj/item/clothing/under/marine/veteran/upp/civi/get_mob_overlay(mob/user, slot)
	return sorokyne_clothing_hand(slot, "ba_suit") || ..()

// The imported lower-case type doesn't inherit the upper-case UPP uniform's sheet.
/obj/item/clothing/under/marine/veteran/upp/pap/Initialize(mapload)
	. = ..()
	item_icons = item_icons?.Copy() || list()
	item_icons[WEAR_BODY] = 'icons/mob/humans/onmob/clothing/uniforms/uniforms_by_faction/groundside_military.dmi'

/obj/item/clothing/under/marine/veteran/upp/pap/get_mob_overlay(mob/user, slot)
	return sorokyne_clothing_hand(slot, "black") || ..()

/obj/item/clothing/suit/storage/marine/faction/upp/army/get_mob_overlay(mob/user, slot)
	return sorokyne_clothing_hand(slot, "armor") || ..()

/obj/item/clothing/suit/marine/faction/upp/sof/get_mob_overlay(mob/user, slot)
	return sorokyne_clothing_hand(slot, "armor") || ..()

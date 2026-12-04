/obj/item/proc/marsoc_hand_art(mob/user, slot, state)
	if(slot != WEAR_L_HAND && slot != WEAR_R_HAND)
		return null
	var/hand_icon = slot == WEAR_L_HAND ? 'modular/marsoc/icons/items_left.dmi' : 'modular/marsoc/icons/items_right.dmi'
	if(ishuman(user))
		var/mob/living/carbon/human/human = user
		return human.species.get_offset_overlay_image(FALSE, hand_icon, state, color, slot)
	return overlay_image(hand_icon, state, color, RESET_COLOR)

/obj/item/clothing/accessory/health/ceramic_plate/marine/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "plate_legacy") || ..()

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "plate_marsoc") || ..()

/obj/item/clothing/accessory/patch/marsoc/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "marsoc_patch") || ..()

/obj/item/clothing/glasses/night/M49A/no_wallhacks/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "glasses") || ..()

/obj/item/clothing/glasses/night/medhud/no_wallhacks/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "glasses") || ..()

/obj/item/clothing/under/marine/veteran/marsoc/lighter/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "d_marine_jumpsuit") || ..()

/obj/item/device/radio/marsoc_civilian/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "radio") || ..()

/obj/item/storage/firstaid/softpack_empty/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "firstaid") || ..()

/obj/item/storage/firstaid/softpack_empty/adv/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "firstaid-advanced") || ..()

/obj/item/storage/pouch/tools/tactical/marsoc/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "soctools") || ..()

/obj/item/clothing/under/marine/veteran/marsoc/lighter/Initialize(mapload)
	. = ..()
	item_icons = item_icons.Copy()
	item_icons[WEAR_BODY] = 'icons/mob/humans/onmob/uniform_0.dmi'

// The old multiz fedora alias points to a nonexistent state; use the real source hat.
/obj/item/clothing/head/fedora
	icon_state = "fedora_dark"
	color = null

/obj/item/clothing/head/fedora/brown
	icon_state = "fedora_dark"

/obj/item/weapon/gun/shotgun/pump/type23/get_mob_overlay(mob/user, slot)
	if(slot == WEAR_L_HAND || slot == WEAR_R_HAND)
		var/hand_icon = slot == WEAR_L_HAND ? 'modular/marsoc/icons/shotguns_left.dmi' : 'modular/marsoc/icons/shotguns_right.dmi'
		return overlay_image(hand_icon, get_icon_state(user, slot), color, RESET_COLOR)
	return ..()

/obj/item/weapon/gun/shotgun/double/mou53/get_mob_overlay(mob/user, slot)
	if(slot == WEAR_L_HAND || slot == WEAR_R_HAND)
		var/hand_icon = slot == WEAR_L_HAND ? 'modular/marsoc/icons/shotguns_left.dmi' : 'modular/marsoc/icons/shotguns_right.dmi'
		return overlay_image(hand_icon, get_icon_state(user, slot), color, RESET_COLOR)
	return ..()

/obj/item/ammo_magazine/get_mob_overlay(mob/user, slot)
	if(is_marsoc_operator(user) && ((base_mag_item in list("ammo_mag", "isr", "nsg23", "45-70-box", "flametank_large")) || item_state == "ammo_mag" || item_state == "ammo_mag_e"))
		var/state = current_rounds ? "generic_mag" : "generic_mag_e"
		if(base_mag_item == "flametank_large")
			state = current_rounds ? "flametank" : "flametank_e"
		var/image/hand = marsoc_hand_art(user, slot, state)
		if(hand)
			return hand
	return ..()

/obj/item/ammo_box/magazine/get_mob_overlay(mob/user, slot)
	if(is_marsoc_operator(user) && (get_icon_state(user, slot) in list("base_m41", "merc_food_crate", "flashlightbox", "supply_crate")))
		var/image/hand = marsoc_hand_art(user, slot, "box")
		if(hand)
			return hand
	return ..()

/obj/item/clothing/head/fedora/get_mob_overlay(mob/user, slot)
	if(is_marsoc_operator(user))
		var/image/hand = marsoc_hand_art(user, slot, "fedora")
		if(hand)
			return hand
	return ..()

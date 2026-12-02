// Separate Weyland-Yutani model; the original minigun keeps its existing artwork.
/obj/item/weapon/gun/minigun/pmc
	name = "\improper PMC Minigun"
	desc = "A heavy rotary machine gun developed by Weyland-Yutani for its corporate military forces. Chambered in 7.62x51mm, it delivers sustained automatic fire from a detachable ammunition drum."
	icon = 'modular/pmc_minigun/icons/gun.dmi'
	lineart_gun_icon = "pmc_painless"
	current_mag = /obj/item/ammo_magazine/minigun/pmc
	flags_equip_slot = SLOT_BACK|SLOT_SUIT_STORE
	inhand_x_dimension = 64
	item_state_slots = list(WEAR_BACK = "painless", WEAR_J_STORE = "painless")
	item_icons = list(
		WEAR_L_HAND = 'modular/pmc_minigun/icons/left.dmi',
		WEAR_R_HAND = 'modular/pmc_minigun/icons/right.dmi',
		WEAR_BACK = 'modular/pmc_minigun/icons/back.dmi',
		WEAR_J_STORE = 'modular/pmc_minigun/icons/suit_storage.dmi',
	)

/obj/item/weapon/gun/minigun/pmc/get_mob_overlay(mob/user_mob, slot)
	var/image/appearance = ..()
	// This model has 64px hands but 32px carry frames; do not shift carried art by half a tile.
	if(slot == WEAR_BACK || slot == WEAR_J_STORE)
		appearance.pixel_x = 0
		appearance.pixel_y = 0
	return appearance

/obj/item/ammo_magazine/minigun/pmc
	name = "PMC minigun ammunition drum (7.62x51mm)"
	desc = "A 300-round ammunition drum supplied by Weyland-Yutani for the PMC Minigun. Compatible with standard 7.62x51mm miniguns."
	icon = 'modular/pmc_minigun/icons/drum.dmi'
	item_state = "generic_mag"
	item_icons = list(
		WEAR_L_HAND = 'icons/mob/humans/onmob/items_lefthand_0.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/items_righthand_0.dmi',
	)

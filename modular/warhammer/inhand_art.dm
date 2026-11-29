// Some imported objects have no dedicated hand frames in the source PR.
// Display their own inventory artwork in hands; retain all original worn and inventory states.
/obj/item
	var/warhammer_inventory_hands = FALSE

/obj/item/ammo_box/magazine/lasgun
	warhammer_inventory_hands = FALSE
	item_state = "box"
	item_icons = list(WEAR_L_HAND = 'modular/warhammer/icons/inhands/ammunition_left.dmi', WEAR_R_HAND = 'modular/warhammer/icons/inhands/ammunition_right.dmi')

/obj/item/ammo_box/magazine/lasgun/empty
	warhammer_inventory_hands = FALSE

/obj/item/ammo_box/magazine/nade_box/imperial
	warhammer_inventory_hands = FALSE
	item_state = "box"
	item_icons = list(WEAR_L_HAND = 'modular/warhammer/icons/inhands/ammunition_left.dmi', WEAR_R_HAND = 'modular/warhammer/icons/inhands/ammunition_right.dmi')

/obj/item/ammo_box/magazine/nade_box/imperial/smoke
	warhammer_inventory_hands = FALSE

/obj/item/ammo_magazine/flamer_tank/imperial
	warhammer_inventory_hands = FALSE
	item_state = "flametank"
	item_icons = list(WEAR_L_HAND = 'modular/warhammer/icons/inhands/ammunition_left.dmi', WEAR_R_HAND = 'modular/warhammer/icons/inhands/ammunition_right.dmi')

/obj/item/ammo_magazine/flamer_tank/imperial/weak
	warhammer_inventory_hands = FALSE

/obj/item/ammo_magazine/lasgun
	warhammer_inventory_hands = FALSE
	item_state = "generic_mag"
	item_icons = list(WEAR_L_HAND = 'modular/warhammer/icons/inhands/ammunition_left.dmi', WEAR_R_HAND = 'modular/warhammer/icons/inhands/ammunition_right.dmi')

/obj/item/ammo_magazine/lasgun/hellgun
	warhammer_inventory_hands = FALSE

/obj/item/ammo_magazine/lasgun/hellgun/volleygun
	warhammer_inventory_hands = FALSE

/obj/item/ammo_magazine/lasgun/laspistol
	warhammer_inventory_hands = FALSE

/obj/item/ammo_magazine/lasgun/volleygun
	warhammer_inventory_hands = FALSE

/obj/item/ammo_magazine/melta
	warhammer_inventory_hands = FALSE
	item_state = "generic_mag"
	item_icons = list(WEAR_L_HAND = 'modular/warhammer/icons/inhands/ammunition_left.dmi', WEAR_R_HAND = 'modular/warhammer/icons/inhands/ammunition_right.dmi')

/obj/item/ammo_magazine/pistol/boltpistol
	warhammer_inventory_hands = FALSE
	item_state = "generic_mag"
	item_icons = list(WEAR_L_HAND = 'modular/warhammer/icons/inhands/ammunition_left.dmi', WEAR_R_HAND = 'modular/warhammer/icons/inhands/ammunition_right.dmi')

/obj/item/ammo_magazine/plasmagun
	warhammer_inventory_hands = FALSE
	item_state = "generic_mag"
	item_icons = list(WEAR_L_HAND = 'modular/warhammer/icons/inhands/ammunition_left.dmi', WEAR_R_HAND = 'modular/warhammer/icons/inhands/ammunition_right.dmi')

/obj/item/ammo_magazine/rocket/imperial
	warhammer_inventory_hands = FALSE
	item_state = "generic_mag"
	item_icons = list(WEAR_L_HAND = 'modular/warhammer/icons/inhands/ammunition_left.dmi', WEAR_R_HAND = 'modular/warhammer/icons/inhands/ammunition_right.dmi')

/obj/item/ammo_magazine/rocket/imperial/at
	warhammer_inventory_hands = FALSE

/obj/item/attachable/hellgunbarrel
	warhammer_inventory_hands = TRUE

/obj/item/attachable/imperial_launcher_breech
	warhammer_inventory_hands = TRUE

/obj/item/attachable/scope/hellgun
	warhammer_inventory_hands = TRUE

/obj/item/attachable/volleygunbarrel
	warhammer_inventory_hands = TRUE

/obj/item/attachable/volleygunbarrel/hell
	warhammer_inventory_hands = TRUE

/obj/item/clothing/head/cmcap/commissar
	warhammer_inventory_hands = TRUE

/obj/item/clothing/head/cmcap/enginseer
	warhammer_inventory_hands = TRUE

/obj/item/clothing/head/cmcap/imperial
	warhammer_inventory_hands = TRUE

/obj/item/clothing/mask/skull
	warhammer_inventory_hands = TRUE

/obj/item/clothing/suit/storage/commissar
	warhammer_inventory_hands = TRUE

/obj/item/clothing/suit/storage/enginseer
	warhammer_inventory_hands = TRUE

/obj/item/clothing/suit/storage/militia/heretic
	warhammer_inventory_hands = TRUE

/obj/item/clothing/suit/storage/militia/heretic/cuirass
	warhammer_inventory_hands = TRUE

/obj/item/clothing/suit/storage/militia/heretic/lead
	warhammer_inventory_hands = TRUE

/obj/item/clothing/under/marine/veteran/guard
	warhammer_inventory_hands = TRUE

/obj/item/clothing/under/marine/veteran/guard/traitor
	warhammer_inventory_hands = TRUE

/obj/item/device/cotablet/imperial
	warhammer_inventory_hands = TRUE

/obj/item/device/encryptionkey/imperial_guard
	warhammer_inventory_hands = TRUE

/obj/item/device/encryptionkey/stormtrooper
	warhammer_inventory_hands = TRUE

/obj/item/device/encryptionkey/traitor
	warhammer_inventory_hands = TRUE

/obj/item/device/helmet_visor/medical/advanced/imperial
	warhammer_inventory_hands = TRUE

/obj/item/device/helmet_visor/night_vision/stormtrooper
	warhammer_inventory_hands = TRUE

/obj/item/explosive/grenade/high_explosive/m15/imperial
	warhammer_inventory_hands = TRUE

/obj/item/explosive/grenade/smokebomb/imperial
	warhammer_inventory_hands = TRUE

/obj/item/storage/pouch/explosive/full/imperial
	warhammer_inventory_hands = TRUE

/obj/item/tool/candle/tall
	warhammer_inventory_hands = TRUE


/obj/item/clothing/head/helmet/marine/veteran/guard
	warhammer_inventory_hands = TRUE

/obj/item/clothing/head/helmet/marine/veteran/guard/elite
	warhammer_inventory_hands = TRUE

/obj/item/clothing/head/helmet/marine/veteran/guard/elite/traitor
	warhammer_inventory_hands = TRUE

/obj/item/clothing/head/helmet/marine/veteran/guard/medic
	warhammer_inventory_hands = TRUE

/obj/item/clothing/head/helmet/marine/veteran/guard/traitor
	warhammer_inventory_hands = TRUE

/obj/item/clothing/head/helmet/marine/veteran/heretic
	warhammer_inventory_hands = TRUE

/obj/item/clothing/head/helmet/marine/veteran/heretic/b
	warhammer_inventory_hands = TRUE

/obj/item/clothing/suit/storage/marine/veteran/guard
	warhammer_inventory_hands = TRUE

/obj/item/clothing/suit/storage/marine/veteran/guard/elite
	warhammer_inventory_hands = TRUE

/obj/item/clothing/suit/storage/marine/veteran/guard/elite/traitor
	warhammer_inventory_hands = TRUE

/obj/item/clothing/suit/storage/marine/veteran/guard/traitor
	warhammer_inventory_hands = TRUE

/obj/item/clothing/suit/storage/marine/veteran/guard/whiteshield
	warhammer_inventory_hands = TRUE

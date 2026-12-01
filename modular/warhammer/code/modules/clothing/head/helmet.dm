/obj/item/clothing/head/helmet/marine/veteran/guard
	item_state = "helmet_guard"
	name = "\improper imperial Guard helmet"
	icon_state = "helmet_guard"
	armor_melee = CLOTHING_ARMOR_MEDIUM
	armor_bullet = CLOTHING_ARMOR_MEDIUMHIGH
	armor_energy = CLOTHING_ARMOR_MEDIUM
	armor_laser = CLOTHING_ARMOR_MEDIUM
	armor_bomb = CLOTHING_ARMOR_MEDIUM
	armor_bio = CLOTHING_ARMOR_LOW
	armor_internaldamage = CLOTHING_ARMOR_LOW
	min_cold_protection_temperature = ICE_PLANET_MIN_COLD_PROT
	flags_inventory = BLOCKSHARPOBJ
	flags_inv_hide = NO_FLAGS
	flags_marine_helmet = NO_FLAGS
	flags_atom = NO_NAME_OVERRIDE|NO_SNOW_TYPE


/obj/item/clothing/head/helmet/marine/veteran/guard/medic
	item_state = "helmet_guard_medic"
	name = "\improper imperial Guard medicae helmet"
	icon_state = "helmet_guard_medic"


/obj/item/clothing/head/helmet/marine/veteran/guard/elite
	item_state = "helmet_elite"
	name = "\improper elite Stormtrooper helmet"
	icon_state = "helmet_elite"
	armor_melee = CLOTHING_ARMOR_HIGH
	armor_bullet = CLOTHING_ARMOR_VERYHIGH
	armor_laser = CLOTHING_ARMOR_MEDIUMHIGH
	armor_energy = CLOTHING_ARMOR_HIGH
	armor_bomb = CLOTHING_ARMOR_HIGH
	armor_bio = CLOTHING_ARMOR_MEDIUM
	armor_rad = CLOTHING_ARMOR_NONE
	armor_internaldamage = CLOTHING_ARMOR_MEDIUM
	min_cold_protection_temperature = ICE_PLANET_MIN_COLD_PROT
	flags_inventory = COVEREYES|COVERMOUTH|BLOCKSHARPOBJ|BLOCKGASEFFECT|FULL_DECAP_PROTECTION
	flags_inv_hide = HIDEEARS|HIDEEYES|HIDEFACE|HIDEMASK|HIDEALLHAIR
	flags_marine_helmet = HELMET_DAMAGE_OVERLAY
	flags_atom = NO_NAME_OVERRIDE|NO_SNOW_TYPE
	built_in_visors = list(new /obj/item/device/helmet_visor/night_vision/stormtrooper)
	start_down_visor_type = /obj/item/device/helmet_visor/night_vision/stormtrooper



/obj/item/clothing/head/helmet/marine/veteran/guard/traitor
	item_state = "helmet_guard_heretic"
	name = "\improper traitor Guard helmet"
	icon_state = "helmet_guard_heretic"
	armor_melee = CLOTHING_ARMOR_MEDIUMLOW
	armor_bullet = CLOTHING_ARMOR_MEDIUM
	armor_laser = CLOTHING_ARMOR_MEDIUMLOW
	armor_energy = CLOTHING_ARMOR_MEDIUM
	armor_bomb = CLOTHING_ARMOR_LOW


/obj/item/clothing/head/helmet/marine/veteran/guard/elite/traitor
	item_state = "helmet_elite_heretic"
	name = "\improper traitor Elite helmet"
	icon_state = "helmet_elite_heretic"


/obj/item/clothing/head/helmet/marine/veteran/heretic
	item_state = "helmet_heretic_a"
	name = "\improper makeshift heretic helmet"
	icon_state = "helmet_heretic_a"
	armor_melee = CLOTHING_ARMOR_MEDIUMLOW
	armor_bullet = CLOTHING_ARMOR_MEDIUM
	armor_energy = CLOTHING_ARMOR_MEDIUMLOW
	armor_laser = CLOTHING_ARMOR_MEDIUMLOW
	armor_bomb = CLOTHING_ARMOR_LOW
	armor_bio = CLOTHING_ARMOR_LOW
	armor_internaldamage = CLOTHING_ARMOR_LOW
	min_cold_protection_temperature = ICE_PLANET_MIN_COLD_PROT
	flags_inventory = BLOCKSHARPOBJ
	flags_inv_hide = HIDEEARS|HIDEEYES|HIDEFACE|HIDEMASK|HIDEALLHAIR
	flags_marine_helmet = NO_FLAGS
	flags_atom = NO_NAME_OVERRIDE|NO_SNOW_TYPE


/obj/item/clothing/head/helmet/marine/veteran/heretic/b
	item_state = "helmet_heretic_b"
	icon_state = "helmet_heretic_b"

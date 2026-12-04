/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc
	icon = 'modular/marsoc/icons/plates.dmi'
	name = "ASAPP/2 armor plate"
	desc = "A revolutionary improvement over the standard ASAPP armor insert, this thing can be slipped into your uniform to provide unmatched protective ability. Too bad it's expensive as all hell."
	icon_state = "armor_plate_100"
	base_icon_state = "armor_plate"
	overlay_state = "armor_plate_100"
	slot = ACCESSORY_SLOT_PLATE
	armor_health = 300
	armor_maxhealth = 300

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/Initialize(mapload)
	. = ..()
	addtimer(CALLBACK(src, PROC_REF(regenerate_armor)), 1 SECONDS, TIMER_LOOP)

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/proc/regenerate_armor()
	if(armor_health < armor_maxhealth)
		armor_health = min(armor_health + 15, armor_maxhealth)
		update_icon()

// Neutral labels for equipment issued by Imperial vendors; inherited contents stay intact.
/obj/item/storage/box/tear_packet/medical_packet/imperial
	name = "medical packet"

/obj/item/storage/pouch/medkit/unsc/full/imperial
	name = "medical kit pouch"

/obj/item/reagent_container/hypospray/autoinjector/emergency/imperial
	icon = 'modular/halo/icons/halo/obj/items/chemistry.dmi'
	icon_state = "emergency_1"

/obj/item/reagent_container/hypospray/autoinjector/emergency/imperial/update_icon()
	. = ..()
	overlays.Cut()
	icon_state = uses_left ? "emergency_1" : "empty"

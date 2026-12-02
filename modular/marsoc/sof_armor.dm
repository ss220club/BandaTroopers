// SOF armor uses the attached webbing as its only accessible storage.
/obj/item/clothing/suit/storage/marine/sof
	storage_slots = 0
	valid_accessory_slots = list(ACCESSORY_SLOT_MEDAL, ACCESSORY_SLOT_PONCHO, ACCESSORY_SLOT_GASMASK, ACCESSORY_SLOT_M3UTILITY, ACCESSORY_SLOT_PAINT, ACCESSORY_SLOT_ARMOR_C, ACCESSORY_SLOT_PLATE)
	restricted_accessory_slots = list(ACCESSORY_SLOT_M3UTILITY, ACCESSORY_SLOT_PAINT, ACCESSORY_SLOT_ARMOR_C, ACCESSORY_SLOT_PLATE)

/obj/item/clothing/suit/storage/marine/sof/Initialize(mapload)
	. = ..()
	// Base hearing and EMP handlers still require a pockets datum.
	pockets.max_storage_space = 0

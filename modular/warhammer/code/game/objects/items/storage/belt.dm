/obj/item/storage/belt/gun/m4a3/laspistol/fill_preset_inventory()
	handle_item_insertion(new /obj/item/weapon/gun/lasgun/laspistol())
	for(var/i = 1 to storage_slots - 1)
		new /obj/item/ammo_magazine/lasgun/laspistol(src)


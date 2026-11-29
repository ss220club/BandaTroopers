/obj/item/attachable/hellgunbarrel
	name = "hellgun barrel"
	icon = 'icons/obj/items/weapons/guns/attachments/barrel.dmi'
	icon_state = "hellgun_barrel"
	desc = "A heavy barrel. CANNOT BE REMOVED."
	slot = "muzzle"
	flags_attach_features = NO_FLAGS
	hud_offset_mod = -4


/obj/item/attachable/volleygunbarrel
	name = "volleygun barrel"
	icon = 'icons/obj/items/weapons/guns/attachments/barrel.dmi'
	icon_state = "volleygun_barrel"
	desc = "A heavy barrel. CANNOT BE REMOVED."
	slot = "muzzle"
	flags_attach_features = NO_FLAGS
	hud_offset_mod = -4


/obj/item/attachable/volleygunbarrel/hell
	icon_state = "volleygun_hell_barrel"
	hud_offset_mod = -4

// Mateba barrels


/obj/item/attachable/scope/hellgun
	name = "hellgun sight"
	desc = "You shouldn't be seeing this!"
	icon_state = "hellgunscope"
	attach_icon = "hellgunscope_a"
	zoom_offset = 3
	zoom_viewsize = 7
	allows_movement = TRUE


/obj/item/attachable/imperial_launcher_breech
	name = "Imperial launcher breech"
	desc = "This isn't supposed to be separated from the gun, how'd this happen?"
	icon = 'icons/obj/items/weapons/guns/attachments/barrel.dmi'
	icon_state = "imperial_launcher_barrel"
	attach_icon = "imperial_launcher_barrel"
	slot = "muzzle"
	wield_delay_mod = WIELD_DELAY_NONE
	flags_attach_features = NO_FLAGS
	melee_mod = 0
	size_mod = 0


/obj/item/device/radio/headset/distress/imperial/imperial_guard
	name = "\improper Imperial Guard personal vox headset"
	desc = "A robust headset used by members of the Imperial Guard. Built to outlast those it's issued to. Featured channels include: ; or :7 - Imperial Guard, :o - Colony."
	frequency = IMP_GUARD_FREQ
	initial_keys = list(/obj/item/device/encryptionkey/imperial_guard)
	has_hud = TRUE
	hud_type = list(MOB_HUD_FACTION_IMPERIAL)


/obj/item/device/radio/headset/distress/imperial/stormtrooper
	name = "\improper Stormtrooper personal vox headset"
	desc = "A robust headset used by members of the Imperial Guard Stormtroopers. Built to outlast those it's issued to. Featured channels include: ; or :8 - Stormtrooper, :o - Colony."
	frequency = STORMTROOPER_FREQ
	initial_keys = list(/obj/item/device/encryptionkey/stormtrooper)
	has_hud = TRUE
	hud_type = list(MOB_HUD_FACTION_IMPERIAL)


/obj/item/device/radio/headset/distress/imperial/traitor
	name = "\improper Traitor Guard personal vox headset"
	desc = "A robust headset used by members of the Traitor Guard. Built to outlast those it's issued to. Featured channels include: ; or :9 - Traitor Guard, :o - Colony."
	frequency = TRAITOR_FREQ
	initial_keys = list(/obj/item/device/encryptionkey/traitor)
	has_hud = FALSE

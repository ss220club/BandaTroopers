#ifdef UNIT_TESTS
/datum/unit_test/pmc_minigun
#ifdef PMC_MINIGUN_TESTS
	focus = TRUE
#endif

/datum/unit_test/pmc_minigun/Run()
	var/mob/living/carbon/human/wearer = allocate(/mob/living/carbon/human)
	var/obj/item/weapon/gun/minigun/legacy = allocate(/obj/item/weapon/gun/minigun)
	var/obj/item/weapon/gun/minigun/upp/legacy_upp = allocate(/obj/item/weapon/gun/minigun/upp)
	var/obj/item/weapon/gun/minigun/pmc/gun = allocate(/obj/item/weapon/gun/minigun/pmc)
	if(legacy.icon == gun.icon || legacy_upp.icon == gun.icon || legacy.inhand_x_dimension != 32 || legacy_upp.inhand_x_dimension != 32)
		TEST_FAIL("PMC artwork or hand dimensions leaked into a legacy minigun")
	if(gun.inhand_x_dimension != 64 || !istype(gun.current_mag, /obj/item/ammo_magazine/minigun/pmc) || !gun.in_chamber)
		TEST_FAIL("PMC minigun did not initialize with the source hand size, its drum and a chambered round")
	for(var/hand in list(WEAR_L_HAND, WEAR_R_HAND))
		wearer.hand = hand == WEAR_L_HAND
		wearer.put_in_active_hand(gun)
		for(var/wielded in list(FALSE, TRUE))
			if(wielded)
				gun.pull_time = 0
				gun.wield(wearer)
			var/image/actual = wearer.overlays_standing[hand == WEAR_L_HAND ? 6 : 5]
			var/expected_state = wielded ? "painless_w" : "painless"
			if(!actual || actual.icon != gun.item_icons[hand] || actual.icon_state != expected_state)
				TEST_FAIL("PMC minigun used wrong actual hand appearance in [hand], wielded=[wielded]")
			if(actual.pixel_x != -16 || actual.pixel_y != 0)
				TEST_FAIL("PMC 64px hand frame is not centered correctly")
			if(!(expected_state in icon_states(gun.item_icons[hand])))
				TEST_FAIL("PMC hand frame missing")
		gun.unwield(wearer)
		wearer.drop_inv_item_on_ground(gun)
	for(var/slot in list(WEAR_BACK, WEAR_J_STORE))
		if(!wearer.equip_to_slot_if_possible(gun, slot))
			TEST_FAIL("PMC minigun cannot be carried in [slot]")
		var/image/carried = gun.get_mob_overlay(wearer, slot)
		if(carried.icon != gun.item_icons[slot] || !(carried.icon_state in icon_states(carried.icon)))
			TEST_FAIL("PMC carry sprite missing or routed to the wrong sheet in [slot]")
		if(carried.pixel_x || carried.pixel_y)
			TEST_FAIL("PMC 32px carry frame incorrectly inherits the 64px hand offset")
		wearer.drop_inv_item_on_ground(gun)
	var/obj/item/ammo_magazine/minigun/pmc/drum = gun.current_mag
	for(var/loaded in list(TRUE, FALSE))
		drum.current_rounds = loaded ? drum.max_rounds : 0
		drum.update_icon()
		if(!(drum.icon_state in icon_states(drum.icon)))
			TEST_FAIL("PMC drum full/empty artwork missing")
		for(var/hand in list(WEAR_L_HAND, WEAR_R_HAND))
			var/image/held_drum = drum.get_mob_overlay(wearer, hand)
			if(held_drum.icon == drum.icon || !(held_drum.icon_state in icon_states(held_drum.icon)))
				TEST_FAIL("PMC drum uses inventory artwork over the body instead of a small hand frame")
	var/obj/item/ammo_magazine/minigun/standard_drum = allocate(/obj/item/ammo_magazine/minigun)
	if(!istype(gun, standard_drum.gun_type) || !istype(legacy, drum.gun_type) || drum.max_rounds != standard_drum.max_rounds || drum.caliber != standard_drum.caliber)
		TEST_FAIL("PMC drum compatibility or capacity diverged from the legacy minigun")
	gun.unload(wearer, drop_override = TRUE)
	if(gun.current_mag || !(gun.icon_state in icon_states(gun.icon)))
		TEST_FAIL("PMC unloaded gun artwork missing")
	for(var/slot in list(WEAR_BACK, WEAR_J_STORE))
		var/image/empty_carried = gun.get_mob_overlay(wearer, slot)
		if(!(empty_carried.icon_state in icon_states(empty_carried.icon)) || empty_carried.pixel_x || empty_carried.pixel_y)
			TEST_FAIL("PMC carry artwork is missing or shifted after unloading")
	wearer.hand = FALSE
	wearer.put_in_active_hand(gun)
	wearer.put_in_l_hand(standard_drum)
	standard_drum.reload_delay = 0
	if(!gun.reload(wearer, standard_drum) || gun.current_mag != standard_drum)
		TEST_FAIL("PMC minigun could not reload a standard minigun drum")
	if(!(gun.icon_state in icon_states(gun.icon)))
		TEST_FAIL("PMC loaded gun artwork missing")
	var/datum/asset/spritesheet/gun_lineart/lineart = get_asset_datum(/datum/asset/spritesheet/gun_lineart)
	if(!lineart.sprites[gun.lineart_gun_icon])
		TEST_FAIL("PMC stats lineart was not registered")
#endif

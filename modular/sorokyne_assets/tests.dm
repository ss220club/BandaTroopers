#ifdef UNIT_TESTS
/datum/unit_test/sorokyne_assets
#ifdef SOROKYNE_ASSET_TESTS
	focus = TRUE
#endif

/datum/unit_test/sorokyne_assets/Run()
	var/mob/living/carbon/human/wearer = allocate(/mob/living/carbon/human)
	var/list/clothes = list(
		/obj/item/clothing/head/cmcap/upp/beret/army = WEAR_HEAD,
		/obj/item/clothing/head/cmcap/upp/beret/sof = WEAR_HEAD,
		/obj/item/clothing/head/helmet/marine/veteran/upp/army = WEAR_HEAD,
		/obj/item/clothing/head/helmet/marine/veteran/upp/sof = WEAR_HEAD,
		/obj/item/clothing/under/marine/veteran/upp/army/alt = WEAR_BODY,
		/obj/item/clothing/under/marine/veteran/upp/civi = WEAR_BODY,
		/obj/item/clothing/under/marine/veteran/upp/pap = WEAR_BODY,
		/obj/item/clothing/suit/storage/marine/faction/upp/army = WEAR_JACKET,
		/obj/item/clothing/suit/storage/marine/faction/upp/army/simple = WEAR_JACKET,
		/obj/item/clothing/suit/storage/marine/faction/upp/army/alt = WEAR_JACKET,
		/obj/item/clothing/suit/marine/faction/upp/sof = WEAR_JACKET,
		/obj/item/clothing/suit/marine/faction/upp/jacket/pap = WEAR_JACKET,
	)
	for(var/clothing_type in clothes)
		var/obj/item/clothing/item = allocate(clothing_type)
		if(!(item.icon_state in icon_states(item.icon)))
			TEST_FAIL("Missing inventory state [item.type]: [item.icon] / [item.icon_state]")
		for(var/slot in list(clothes[clothing_type], WEAR_L_HAND, WEAR_R_HAND))
			var/image/actual = item.get_mob_overlay(wearer, slot)
			if(!actual || !(actual.icon_state in icon_states(actual.icon)))
				TEST_FAIL("Missing overlay [item.type] slot [slot]: [actual?.icon] / [actual?.icon_state]")
			else if((slot == WEAR_L_HAND || slot == WEAR_R_HAND) && actual.icon == item.icon)
				TEST_FAIL("Inventory artwork used as hand sprite: [item.type]")
	var/obj/item/weapon/gun/rifle/ak4047/gun = allocate(/obj/item/weapon/gun/rifle/ak4047)
	if(!("ak4047" in icon_states('icons/obj/items/weapons/guns/lineart.dmi')))
		TEST_FAIL("AK4047 gun information menu lineart is missing")
	if(gun.base_gun_icon != "ak4047" || !(gun.icon_state in icon_states(gun.icon)))
		TEST_FAIL("AK4047 inventory sprite missing")
	for(var/slot in list(WEAR_L_HAND, WEAR_R_HAND, WEAR_BACK, WEAR_J_STORE))
		var/image/actual = gun.get_mob_overlay(wearer, slot)
		if(!(actual.icon_state in icon_states(actual.icon)))
			TEST_FAIL("Missing AK4047 overlay slot [slot]: [actual.icon] / [actual.icon_state]")
	var/obj/item/attachable/stock/rifle/collapsible/ak4047/stock = allocate(/obj/item/attachable/stock/rifle/collapsible/ak4047)
	if(!(stock.icon_state in icon_states(stock.icon)) || !(stock.attach_icon in icon_states(stock.icon)))
		TEST_FAIL("AK4047 stock inventory/attached artwork missing")
	for(var/magazine_type in list(/obj/item/ammo_magazine/rifle/ak4047, /obj/item/ammo_magazine/rifle/ak4047/ap, /obj/item/ammo_magazine/rifle/ak4047/heap, /obj/item/ammo_magazine/rifle/ak4047/incendiary))
		var/obj/item/ammo_magazine/magazine = allocate(magazine_type)
		for(var/loaded in list(TRUE, FALSE))
			magazine.current_rounds = loaded ? magazine.max_rounds : 0
			magazine.update_icon()
			if(magazine.ammo_band_icon != "+ak4047_band" || !(magazine.icon_state in icon_states(magazine.icon)))
				TEST_FAIL("Missing AK4047 magazine state: [magazine.type], loaded=[loaded]")
			for(var/slot in list(WEAR_L_HAND, WEAR_R_HAND))
				var/image/actual = magazine.get_mob_overlay(wearer, slot)
				if(!(actual.icon_state in icon_states(actual.icon)))
					TEST_FAIL("Missing AK4047 magazine hand state: [magazine.type] slot [slot]")
#endif

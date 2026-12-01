#ifdef UNIT_TESTS
/datum/unit_test/warhammer_port
#ifdef WARHAMMER_PORT_TESTS
	focus = TRUE
#endif

/datum/unit_test/warhammer_port/Run()
	for(var/gear_name in GLOB.gear_datums_by_name)
		var/datum/gear/gear = GLOB.gear_datums_by_name[gear_name]
		if(length(gear.allowed_origins))
			TEST_FAIL("[gear_name] still restricts loadout factions")
	check_medical_vendors()
	check_specialist_lockers()
	var/mob/living/carbon/human/wearer = allocate(/mob/living/carbon/human)
	var/datum/emote/living/carbon/human/warcry/warcry = new
	wearer.faction = FACTION_IMPERIAL_GUARD
	for(var/voice_gender in list(MALE, FEMALE))
		wearer.gender = voice_gender
		if(warcry.get_sound(wearer) != 'modular/warhammer/sound/for_the_emperor.mp3')
			TEST_FAIL("Imperial Guard warcry did not select the supplied sound")
	wearer.job = JOB_IMP_CMR
	if(!(warcry.get_sound(wearer) in list('modular/warhammer/sound/forward-you-dogs-to-victory.mp3', 'modular/warhammer/sound/press-the-attack-you-dogs.mp3')))
		TEST_FAIL("Commissar warcry did not select the supplied officer sound")
	wearer.faction = FACTION_MARINE
	if(warcry.get_warhammer_warcry_sound(wearer))
		TEST_FAIL("Guard warcry overrides another faction")
	qdel(warcry)
	var/list/items_to_check = list(
		/obj/item/ammo_box/magazine/lasgun,
		/obj/item/ammo_box/magazine/lasgun/empty,
		/obj/item/ammo_box/magazine/nade_box/imperial,
		/obj/item/ammo_box/magazine/nade_box/imperial/smoke,
		/obj/item/ammo_magazine/flamer_tank/imperial,
		/obj/item/ammo_magazine/flamer_tank/imperial/weak,
		/obj/item/ammo_magazine/lasgun,
		/obj/item/ammo_magazine/lasgun/hellgun,
		/obj/item/ammo_magazine/lasgun/hellgun/volleygun,
		/obj/item/ammo_magazine/lasgun/laspistol,
		/obj/item/ammo_magazine/lasgun/volleygun,
		/obj/item/ammo_magazine/melta,
		/obj/item/ammo_magazine/pistol/boltpistol,
		/obj/item/ammo_magazine/plasmagun,
		/obj/item/ammo_magazine/rocket/imperial,
		/obj/item/ammo_magazine/rocket/imperial/at,
		/obj/item/attachable/hellgunbarrel,
		/obj/item/attachable/imperial_launcher_breech,
		/obj/item/attachable/scope/hellgun,
		/obj/item/attachable/volleygunbarrel,
		/obj/item/attachable/volleygunbarrel/hell,
		/obj/item/clothing/head/cmcap/commissar,
		/obj/item/clothing/head/cmcap/enginseer,
		/obj/item/clothing/head/cmcap/imperial,
		/obj/item/clothing/head/helmet/marine/veteran/guard,
		/obj/item/clothing/head/helmet/marine/veteran/guard/elite,
		/obj/item/clothing/head/helmet/marine/veteran/guard/elite/traitor,
		/obj/item/clothing/head/helmet/marine/veteran/guard/medic,
		/obj/item/clothing/head/helmet/marine/veteran/guard/traitor,
		/obj/item/clothing/head/helmet/marine/veteran/heretic,
		/obj/item/clothing/head/helmet/marine/veteran/heretic/b,
		/obj/item/clothing/mask/skull,
		/obj/item/clothing/suit/storage/commissar,
		/obj/item/clothing/suit/storage/enginseer,
		/obj/item/clothing/suit/storage/marine/veteran/guard,
		/obj/item/clothing/suit/storage/marine/veteran/guard/elite,
		/obj/item/clothing/suit/storage/marine/veteran/guard/elite/traitor,
		/obj/item/clothing/suit/storage/marine/veteran/guard/traitor,
		/obj/item/clothing/suit/storage/marine/veteran/guard/whiteshield,
		/obj/item/clothing/suit/storage/militia/heretic,
		/obj/item/clothing/suit/storage/militia/heretic/cuirass,
		/obj/item/clothing/suit/storage/militia/heretic/lead,
		/obj/item/clothing/under/marine/veteran/guard,
		/obj/item/clothing/under/marine/veteran/guard/traitor,
		/obj/item/device/cotablet/imperial,
		/obj/item/device/encryptionkey/imperial_guard,
		/obj/item/device/encryptionkey/stormtrooper,
		/obj/item/device/encryptionkey/traitor,
		/obj/item/device/helmet_visor/medical/advanced/imperial,
		/obj/item/device/helmet_visor/night_vision/stormtrooper,
		/obj/item/device/radio/headset/distress/imperial/imperial_guard,
		/obj/item/device/radio/headset/distress/imperial/stormtrooper,
		/obj/item/device/radio/headset/distress/imperial/traitor,
		/obj/item/explosive/grenade/high_explosive/m15/imperial,
		/obj/item/explosive/grenade/smokebomb/imperial,
		/obj/item/storage/backpack/marine/satchel/rto/vox,
		/obj/item/storage/belt/gun/m4a3/laspistol,
		/obj/item/storage/box/spec/imperial_bolt_pistol,
		/obj/item/storage/box/spec/imperial_boltpistol,
		/obj/item/storage/box/spec/imperial_flamer,
		/obj/item/storage/box/spec/imperial_launcher,
		/obj/item/storage/box/spec/imperial_melta,
		/obj/item/storage/box/spec/imperial_plasma,
		/obj/item/storage/box/spec/imperial_plasma_pistol,
		/obj/item/storage/box/spec/imperial_volleygun,
		/obj/item/storage/box/spec/imperial_volleygun_elite,
		/obj/item/storage/pouch/explosive/full/imperial,
		/obj/item/tool/candle/tall,
		/obj/item/weapon/chainsword,
		/obj/item/weapon/gun/flamer/imperial,
		/obj/item/weapon/gun/flamer/imperial/weak,
		/obj/item/weapon/gun/lasgun,
		/obj/item/weapon/gun/lasgun/hellgun,
		/obj/item/weapon/gun/lasgun/heretic,
		/obj/item/weapon/gun/lasgun/laspistol,
		/obj/item/weapon/gun/lasgun/laspistol/heretic,
		/obj/item/weapon/gun/lasgun/volleygun,
		/obj/item/weapon/gun/lasgun/volleygun/hellgun,
		/obj/item/weapon/gun/launcher/rocket/imperial,
		/obj/item/weapon/gun/melta,
		/obj/item/weapon/gun/pistol/boltpistol,
		/obj/item/weapon/gun/pistol/holdout/stub,
		/obj/item/weapon/gun/pistol/m1911/stub,
		/obj/item/weapon/gun/pistol/m4a3/stub,
		/obj/item/weapon/gun/plasmagun,
		/obj/item/weapon/gun/plasmagun/pistol,
		/obj/item/weapon/gun/revolver/m44/stub,
		/obj/item/weapon/gun/rifle/mar40/stub,
		/obj/item/weapon/gun/smg/bizon/upp/stub,
		/obj/item/weapon/powersword,
	)
	for(var/item_type in items_to_check)
		var/obj/item/item = allocate(item_type)
		if(item.icon_state && !(item.icon_state in icon_states(item.icon, 1)))
			TEST_FAIL("[item_type]: missing inventory state [item.icon_state] in [item.icon]")
		if(istype(item, /obj/item/ammo_magazine) || istype(item, /obj/item/ammo_box))
			for(var/filled in list(TRUE, FALSE))
				if(istype(item, /obj/item/ammo_magazine))
					var/obj/item/ammo_magazine/test_magazine = item
					test_magazine.current_rounds = filled ? test_magazine.max_rounds : 0
					test_magazine.update_icon()
				for(var/left_hand in list(TRUE, FALSE))
					if(left_hand)
						wearer.put_in_l_hand(item)
					else
						wearer.put_in_r_hand(item)
					var/image/held = wearer.overlays_standing[left_hand ? 6 : 5]
					if(!held || held.icon != item.item_icons[left_hand ? WEAR_L_HAND : WEAR_R_HAND] || held.icon_state != item.get_icon_state(wearer, left_hand ? WEAR_L_HAND : WEAR_R_HAND))
						TEST_FAIL("[item_type]: actual held appearance differs from PR hand art, hand [left_hand], filled [filled]")
					if(filled && left_hand)
						var/icon/snapshot = get_flat_icon_for_all_directions(wearer)
						fcopy(snapshot, "output/warhammer-port/held-[replacetext("[item_type]", "/", "_")].dmi")
					wearer.drop_inv_item_on_ground(item)
		if(istype(item, /obj/item/ammo_magazine))
			var/obj/item/ammo_magazine/magazine = item
			magazine.current_rounds = 0
			magazine.update_icon()
			if(magazine.icon_state && !(magazine.icon_state in icon_states(magazine.icon, 1)))
				TEST_FAIL("[item_type]: missing empty magazine state [magazine.icon_state]")
		for(var/hand_slot in list(WEAR_L_HAND, WEAR_R_HAND))
			var/image/hand_overlay = item.get_mob_overlay(wearer, hand_slot)
			if(hand_overlay.icon == item.icon)
				TEST_FAIL("[item_type]: inventory artwork is being drawn over the body instead of a hand sprite")
			if(istype(item, /obj/item/clothing) || istype(item, /obj/item/explosive/grenade))
				var/obj/item/clothing/suit/original_suit = wearer.wear_suit
				if(hand_slot == WEAR_L_HAND)
					wearer.put_in_l_hand(item)
				else
					wearer.put_in_r_hand(item)
				var/image/actual_held = wearer.overlays_standing[hand_slot == WEAR_L_HAND ? 6 : 5]
				if(!actual_held || actual_held.icon != hand_overlay.icon || actual_held.icon_state != hand_overlay.icon_state || wearer.wear_suit != original_suit)
					TEST_FAIL("[item_type]: holding clothing/grenade displays the wrong body overlay in [hand_slot]")
				wearer.drop_inv_item_on_ground(item)
			if(hand_overlay.icon_state && !(hand_overlay.icon_state in icon_states(hand_overlay.icon, 1)))
				TEST_FAIL("[item_type]: missing held state [hand_overlay.icon_state] in [hand_overlay.icon]")
		if(istype(item, /obj/item/clothing))
			var/obj/item/clothing/clothing = item
			for(var/slot in clothing.item_icons)
				if(slot != WEAR_HEAD && slot != WEAR_JACKET && slot != WEAR_BODY && slot != WEAR_FACE)
					continue
				var/state = clothing.get_icon_state(wearer, slot)
				if(istype(clothing, /obj/item/clothing/under))
					var/obj/item/clothing/under/uniform = clothing
					state = uniform.worn_state || state
				if(state && !(state in icon_states(clothing.item_icons[slot])))
					TEST_FAIL("[item_type]: missing worn state [state] in [clothing.item_icons[slot]]")
		if(istype(item, /obj/item/weapon/gun))
			var/obj/item/weapon/gun/gun = item
			if(gun.current_mag)
				gun.load_into_chamber(wearer)
			if(gun.flags_item & TWOHANDED)
				wearer.put_in_active_hand(gun)
				gun.pull_time = 0
				gun.wield(wearer)
			for(var/hand in list(WEAR_L_HAND, WEAR_R_HAND))
				var/hand_icon = gun.item_icons[hand]
				if(!hand_icon)
					continue
				if(!(gun.item_state in icon_states(hand_icon, 1)))
					TEST_FAIL("[item_type]: missing hand state [gun.item_state] in [hand_icon]")
		if(item.loc == wearer)
			wearer.drop_inv_item_on_ground(item)
		qdel(item)
	for(var/map_file in list("maps/map_files/Lance_of_Asricus/Lance_of_Asricus.dmm", "maps/map_files/Outpost_Tertius_Decimus/Outpost_Tertius_Decimus.dmm"))
		var/regex/map_type = regex("^/(obj|mob|turf|area)(/\\w+)+", "gm")
		var/map_text = file2text(map_file)
		var/list/checked_paths = list()
		while(map_type.Find(map_text))
			var/path_text = map_type.match
			if(path_text in checked_paths)
				continue
			checked_paths += path_text
			if(!text2path(path_text))
				TEST_FAIL("[map_file]: undefined map type [path_text]")
	var/list/presets_to_check = list(
		/datum/equipment_preset/imperial_guard,
		/datum/equipment_preset/imperial_guard/commissar,
		/datum/equipment_preset/imperial_guard/conscript,
		/datum/equipment_preset/imperial_guard/enginseer,
		/datum/equipment_preset/imperial_guard/guardsman,
		/datum/equipment_preset/imperial_guard/guardsman/tl,
		/datum/equipment_preset/imperial_guard/lt,
		/datum/equipment_preset/imperial_guard/medicae,
		/datum/equipment_preset/imperial_guard/sl,
		/datum/equipment_preset/imperial_guard/specialist/flamer,
		/datum/equipment_preset/imperial_guard/specialist/plasma,
		/datum/equipment_preset/imperial_guard/specialist/rocket,
		/datum/equipment_preset/imperial_guard/vox_operator,
		/datum/equipment_preset/stormtrooper,
		/datum/equipment_preset/stormtrooper/rifleman,
		/datum/equipment_preset/stormtrooper/rifleman/medicae,
		/datum/equipment_preset/stormtrooper/rifleman/sl,
		/datum/equipment_preset/stormtrooper/rifleman/tl,
		/datum/equipment_preset/stormtrooper/rifleman/volleygunner,
		/datum/equipment_preset/traitors,
		/datum/equipment_preset/traitors/cultist,
		/datum/equipment_preset/traitors/cultist/rifle,
		/datum/equipment_preset/traitors/guard,
		/datum/equipment_preset/traitors/guard/enforcer,
		/datum/equipment_preset/traitors/guard/flamer,
		/datum/equipment_preset/uscm/imperial,
		/datum/equipment_preset/uscm/imperial/med,
		/datum/equipment_preset/uscm/imperial/sl,
		/datum/equipment_preset/uscm/imperial/specialist,
		/datum/equipment_preset/uscm/imperial/tl,
		/datum/equipment_preset/uscm/imperial/vox,
		/datum/equipment_preset/uscm/stormtrooper,
		/datum/equipment_preset/uscm/stormtrooper/med,
		/datum/equipment_preset/uscm/stormtrooper/sl,
		/datum/equipment_preset/uscm/stormtrooper/specialist,
		/datum/equipment_preset/uscm/stormtrooper/tl,
	)
	for(var/preset_type in presets_to_check)
		var/datum/equipment_preset/preset = new preset_type()
		var/mob/living/carbon/human/subject = allocate(/mob/living/carbon/human)
		preset.load_preset(subject, TRUE, FALSE, null)
		qdel(subject)
		qdel(preset)
	for(var/weapon_type in list(/obj/item/weapon/gun/lasgun, /obj/item/weapon/gun/plasmagun, /obj/item/weapon/gun/melta))
		var/obj/item/weapon/gun/weapon = allocate(weapon_type)
		weapon.unload(wearer)
		if(weapon.current_mag)
			TEST_FAIL("[weapon_type] retained its unloaded powerpack")
		if(weapon.icon_state && !(weapon.icon_state in icon_states(weapon.icon, 1)))
			TEST_FAIL("[weapon_type]: missing unloaded weapon state [weapon.icon_state]")
		weapon.reload_into_chamber(wearer)
		qdel(weapon)
	var/obj/item/weapon/gun/plasmagun/plasma = allocate(/obj/item/weapon/gun/plasmagun)
	plasma.overcharge(wearer)
	plasma.overcharge(wearer)
	for(var/faction_squad in list(/datum/squad/marine/imperial, /datum/squad/marine/stormtrooper))
		if(!length(GLOB.platoon_to_jobs[faction_squad]))
			TEST_FAIL("Missing job mapping for [faction_squad]")
		if(!length(GLOB.platoon_to_role_list[faction_squad]))
			TEST_FAIL("Missing role mapping for [faction_squad]")
/datum/unit_test/warhammer_port/proc/check_medical_vendors()
	for(var/vendor_type in list(/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/imperial, /obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/stormtrooper, /obj/structure/machinery/cm_vending/sorted/uniform_supply/squad_prep/imperial, /obj/structure/machinery/cm_vending/sorted/uniform_supply/squad_prep/stormtrooper))
		var/obj/structure/machinery/cm_vending/sorted/vendor = allocate(vendor_type)
		vendor.populate_product_list(2)
		var/found_supply = FALSE
		for(var/list/row in vendor.listed_products)
			if(row[3] == /obj/item/storage/box/tear_packet/medical_packet/imperial || row[3] == /obj/item/storage/pouch/medkit/unsc/full/imperial)
				found_supply = TRUE
				if(row[2] != (row[3] == /obj/item/storage/box/tear_packet/medical_packet/imperial ? 10 : 2))
					TEST_FAIL("[vendor_type]: wrong requested medical stock count")
				var/obj/item/storage/supply = allocate(row[3])
				if(!length(supply.contents) || findtext(supply.name, "UNSC"))
					TEST_FAIL("[vendor_type]: unfilled or branded medical supply")
			if(row[3] == /obj/item/weapon/gun/pistol/m4a3/stub)
				TEST_FAIL("[vendor_type]: M4A3 is still in the vendor")
			if(ispath(row[3], /obj/item/reagent_container/hypospray/autoinjector))
				var/obj/item/injector = allocate(row[3])
				if(injector.icon != 'modular/halo/icons/halo/obj/items/chemistry.dmi' || !(injector.icon_state in icon_states(injector.icon)))
					TEST_FAIL("[vendor_type]: injector [injector.type] lacks valid Halo art ([injector.icon_state])")
		if(!found_supply)
			TEST_FAIL("[vendor_type]: requested medical supply missing")
/datum/unit_test/warhammer_port/proc/check_specialist_lockers()
	var/mob/living/carbon/human/specialist = allocate(/mob/living/carbon/human)
	var/datum/equipment_preset/preset = new /datum/equipment_preset/imperial_guard/specialist/plasma
	preset.load_preset(specialist, TRUE, FALSE, null)
	qdel(preset)
	var/obj/structure/closet/secure_closet/job_locker/imperial_specialist/guard_locker = allocate(/obj/structure/closet/secure_closet/job_locker/imperial_specialist)
	specialist.job = JOB_IMPPLAT_SPECIALIST
	if(!guard_locker.can_claim_kit(specialist) || !guard_locker.equipment_giver(specialist, "Flamer Kit") || !length(guard_locker.contents))
		TEST_FAIL("Guard specialist cannot claim an original equipment kit")
	var/claimed_count = length(guard_locker.contents)
	if(guard_locker.equipment_giver(specialist, "Flamer Kit") || length(guard_locker.contents) != claimed_count)
		TEST_FAIL("Guard specialist kit can be claimed twice")
	var/obj/structure/closet/secure_closet/job_locker/stormtrooper_specialist/storm_locker = allocate(/obj/structure/closet/secure_closet/job_locker/stormtrooper_specialist)
	specialist.job = JOB_STRMPLAT_SPECIALIST
	if(!storm_locker.can_claim_kit(specialist) || !storm_locker.equipment_giver(specialist, "Melta Kit") || !length(storm_locker.contents))
		TEST_FAIL("Stormtrooper specialist cannot claim an original equipment kit")
#endif

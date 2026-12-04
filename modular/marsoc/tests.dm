#ifdef UNIT_TESTS
/datum/unit_test/marsoc_port
#ifdef MARSOC_PORT_TESTS
	focus = TRUE
#endif
	var/list/checked_items = list()

/datum/unit_test/marsoc_port/Run()
	check_existing_contracts()
	if(MAIN_SHIP_PLATOON != /datum/squad/marine/marsoc)
		return
	var/datum/authority/branch/role/authority = GLOB.RoleAuthority
	var/datum/modular_ship_platoon_profile/profile = authority.get_ship_platoon_profile_datum(/datum/squad/marine/marsoc)
	if(length(profile.role_mappings) != 7)
		TEST_FAIL("MARSOC profile does not expose all seven source roles")
	var/datum/squad/marine/marsoc/element = authority.squads_by_type[/datum/squad/marine/marsoc]
	if(!element || MAIN_SHIP_PLATOON != /datum/squad/marine/marsoc)
		TEST_FAIL("Styx startup did not initialize its MARSOC element")
	var/mob/living/carbon/human/wearer = allocate(/mob/living/carbon/human)
	wearer.job = JOB_SQUAD_ELEMENT_MEMBER_MARSOC
	var/list/imported_items = list(
		/obj/item/clothing/head/fedora,
		/obj/item/clothing/accessory/health/ceramic_plate/marine,
		/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc,
		/obj/item/clothing/accessory/patch/marsoc,
		/obj/item/clothing/glasses/night/M49A/no_wallhacks,
		/obj/item/clothing/glasses/night/medhud/no_wallhacks,
		/obj/item/clothing/under/marine/veteran/marsoc/lighter,
		/obj/item/device/radio/marsoc_civilian,
		/obj/item/reagent_container/hypospray/autoinjector/dermaline,
		/obj/item/reagent_container/hypospray/autoinjector/meralyne,
		/obj/item/stack/sandbags/half_stack,
		/obj/item/storage/belt/gun/smartgunner/garrow/marsoc,
		/obj/item/storage/box/guncase/heavy/hpr/marsoc,
		/obj/item/storage/box/guncase/heavy/m49a_pve/custom,
		/obj/item/storage/box/guncase/heavy/sentry/flamer,
		/obj/item/storage/box/guncase/heavy/sentry/shotgun,
		/obj/item/storage/box/guncase/lmg/marsoc,
		/obj/item/storage/box/m56_system/marsoc,
		/obj/item/storage/box/m56_system_suppressed,
		/obj/item/storage/firstaid/softpack_empty,
		/obj/item/storage/firstaid/softpack_empty/adv,
		/obj/item/storage/pouch/tools/tactical/marsoc,
		/obj/item/weapon/gun/rifle/m16/no_attachments,
		/obj/item/weapon/gun/rifle/m41aMK1/marsoc,
		/obj/item/weapon/gun/rifle/m41aMK1/marsoc/modified,
		/obj/item/weapon/gun/rifle/m46c/marsoc,
		/obj/item/weapon/gun/rifle/m46c/marsoc/unloaded,
		/obj/item/weapon/gun/smg/fp9000/no_attachments,
		/obj/item/weapon/gun/smg/m39/elite/pve/unloaded,
	)
	for(var/item_type in imported_items)
		check_item(item_type, wearer, TRUE)
	var/list/imported_vendors = list(
		/obj/structure/machinery/cm_vending/clothing/medic/marsoc,
		/obj/structure/machinery/cm_vending/gear/engi/marsoc,
		/obj/structure/machinery/cm_vending/gear/smartgun/marsoc,
		/obj/structure/machinery/cm_vending/gear/spec/marsoc,
		/obj/structure/machinery/cm_vending/sorted/attachments/squad/marsoc,
		/obj/structure/machinery/cm_vending/sorted/attachments/squad/marsoc/foreign_weaponry,
		/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc,
		/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/civilian_prep,
		/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/civilian_weaponry,
		/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/foreign_weaponry,
		/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/utility,
		/obj/structure/machinery/cm_vending/sorted/medical/marinemed/marsoc,
		/obj/structure/machinery/cm_vending/sorted/uniform_supply/squad_prep/marsoc,
		/obj/structure/machinery/cm_vending/sorted/uniform_supply/squad_prep/marsoc/civilian,
	)
	for(var/vendor_type in imported_vendors)
		var/obj/structure/machinery/cm_vending/vendor = allocate(vendor_type)
		if(!(vendor.icon_state in icon_states(vendor.icon)))
			TEST_FAIL("[vendor_type]: missing vending machine sprite [vendor.icon_state]")
		var/list/products = vendor.get_listed_products(wearer)
		if(!length(products))
			TEST_FAIL("[vendor_type]: empty catalogue")
		for(var/list/product in products)
			if(vendor.vendor_role_matches(JOB_SQUAD_SPECIALIST) && length(product) >= 4 && product[4] == MARINE_CAN_BUY_ESSENTIALS && !(product[1] in GLOB.specialist_set_name_dict))
				TEST_FAIL("[vendor_type]: specialist kit label does not resolve to its actual set")
			if(length(product) >= 3 && ispath(product[3], /obj/item))
				check_item(product[3], wearer, FALSE)
	for(var/rack_type in list(/obj/structure/gun_rack/xm46a, /obj/structure/gun_rack/xm38, /obj/structure/gun_rack/m41/m41b, /obj/structure/gun_rack/m39b3))
		var/obj/structure/gun_rack/rack = allocate(rack_type)
		for(var/count in rack.initial_stored to 0 step -1)
			if(length(rack.contents) != count || !(rack.icon_state in icon_states(rack.icon)))
				TEST_FAIL("[rack_type]: incorrect content or sprite after removing weapons")
			if(count)
				rack.attack_hand(wearer)
				var/obj/item/removed_gun = wearer.get_active_hand()
				if(removed_gun)
					wearer.drop_inv_item_on_ground(removed_gun)
					qdel(removed_gun)
	if(!SSshuttle.getShuttle("dropship_cyclone", FALSE))
		TEST_FAIL("Styx has no functioning Cyclone dropship after startup")
	check_roles(element)
	var/obj/item/clothing/under/marine/veteran/marsoc/lighter/uniform = allocate(/obj/item/clothing/under/marine/veteran/marsoc/lighter)
	var/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/plate = allocate(/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc)
	uniform.attach_accessory(wearer, plate, TRUE)
	if(!(plate.slot in uniform.valid_accessory_slots) || !(plate in uniform.accessories))
		TEST_FAIL("MARSOC regenerating plate cannot attach to its uniform")
	if(!wearer.equip_to_slot_if_possible(uniform, WEAR_BODY))
		TEST_FAIL("Could not equip source uniform for ballistic plate check")
	var/mob/living/carbon/human/attacker = allocate(/mob/living/carbon/human)
	attacker.faction = FACTION_UPP
	wearer.faction = FACTION_MARINE
	var/obj/projectile/projectile = allocate(/obj/projectile)
	projectile.generate_bullet(GLOB.ammo_list[/datum/ammo/bullet/rifle])
	projectile.firer = attacker
	plate.armor_health = 300
	if(!(SEND_SIGNAL(wearer, COMSIG_HUMAN_BULLET_ACT, 100, 0, projectile) & COMPONENT_CANCEL_BULLET_ACT) || plate.armor_health != 200)
		TEST_FAIL("Source MARSOC plate does not intercept hostile bullets and absorb damage")
	if(SEND_SIGNAL(wearer, COMSIG_HUMAN_BULLET_ACT, 100, AMMO_ACIDIC, projectile) || plate.armor_health != 200)
		TEST_FAIL("Source MARSOC plate incorrectly intercepts acid")
	uniform.remove_accessory(wearer, plate)
	if(SEND_SIGNAL(wearer, COMSIG_HUMAN_BULLET_ACT, 100, 0, projectile))
		TEST_FAIL("Removing source plate leaves bullet protection registered")
	plate.armor_health = 100
	plate.regenerate_armor()
	if(plate.armor_health != 115)
		TEST_FAIL("Source armor plate regeneration does not function")
	var/regex/map_path = regex("^/(obj|mob|turf|area)(/\\w+)+", "gm")
	var/map_text = file2text("maps/map_files/styx/styx.dmm")
	while(map_path.Find(map_text))
		if(!text2path(map_path.match))
			TEST_FAIL("Styx has an unresolved map type [map_path.match]")

/datum/unit_test/marsoc_port/proc/check_item(item_type, mob/living/carbon/human/wearer, hands)
	if(checked_items[item_type])
		return
	checked_items[item_type] = TRUE
	var/obj/item/item = allocate(item_type)
	if(item.icon_state && !(item.icon_state in icon_states(item.icon)))
		TEST_FAIL("[item_type]: missing inventory sprite [item.icon_state] in [item.icon]")
	if(istype(item, /obj/item/storage))
		for(var/obj/item/content in item.contents)
			if(content.icon_state && !(content.icon_state in icon_states(content.icon)))
				TEST_FAIL("[item_type]: contents [content.type] lack sprite [content.icon_state]")
	if(istype(item, /obj/item/clothing))
		for(var/slot in item.item_icons)
			if(slot != WEAR_HEAD && slot != WEAR_JACKET && slot != WEAR_BODY && slot != WEAR_FACE && slot != WEAR_EYES)
				continue
			var/image/worn = item.get_mob_overlay(wearer, slot)
			if(worn.icon_state && !(worn.icon_state in icon_states(worn.icon)))
				TEST_FAIL("[item_type]: missing worn sprite [worn.icon_state]")
	if(hands || istype(item, /obj/item/weapon/gun) || istype(item, /obj/item/ammo_magazine) || istype(item, /obj/item/ammo_box))
		for(var/hand in list(WEAR_L_HAND, WEAR_R_HAND))
			var/image/held = item.get_mob_overlay(wearer, hand)
			if(held.icon_state && !(held.icon_state in icon_states(held.icon)))
				TEST_FAIL("[item_type]: missing held sprite [held.icon_state] in [held.icon]")
	if(istype(item, /obj/item/weapon/gun))
		var/obj/item/weapon/gun/gun = item
		if(gun.flags_item & TWOHANDED)
			wearer.put_in_active_hand(gun)
			gun.pull_time = 0
			gun.wield(wearer)
			for(var/hand in list(WEAR_L_HAND, WEAR_R_HAND))
				var/image/held = gun.get_mob_overlay(wearer, hand)
				if(held.icon_state && !(held.icon_state in icon_states(held.icon)))
					TEST_FAIL("[item_type]: missing wielded sprite [held.icon_state]")
	if(item.loc == wearer)
		wearer.drop_inv_item_on_ground(item)
	qdel(item)

/datum/unit_test/marsoc_port/proc/check_roles(datum/squad/marine/marsoc/element)
	var/list/role_contracts = list(
		list(/datum/job/marine/leader/ai/marsoc, JOB_SQUAD_LEADER, /datum/equipment_preset/uscm/leader/marsoc, /obj/structure/closet/secure_closet/marine_personal/marsoc/element_lead),
		list(/datum/job/marine/tl/ai/marsoc, JOB_SQUAD_TEAM_LEADER, /datum/equipment_preset/uscm/tl/marsoc, /obj/structure/closet/secure_closet/marine_personal/marsoc/assistant_element_lead),
		list(/datum/job/marine/medic/ai/marsoc, JOB_SQUAD_MEDIC, /datum/equipment_preset/uscm/medic/marsoc, /obj/structure/closet/secure_closet/marine_personal/marsoc/sarc),
		list(/datum/job/marine/engineer/ai/marsoc, JOB_SQUAD_ENGI, /datum/equipment_preset/uscm/engineer/marsoc, /obj/structure/closet/secure_closet/marine_personal/marsoc/sapper),
		list(/datum/job/marine/smartgunner/ai/marsoc, JOB_SQUAD_SMARTGUN, /datum/equipment_preset/uscm/sg/marsoc, /obj/structure/closet/secure_closet/marine_personal/marsoc/heavy_weapons_operator),
		list(/datum/job/marine/specialist/ai/marsoc, JOB_SQUAD_SPECIALIST, /datum/equipment_preset/uscm/spec/marsoc, /obj/structure/closet/secure_closet/marine_personal/marsoc/special_weapons_operator),
		list(/datum/job/marine/standard/ai/marsoc, JOB_SQUAD_MARINE, /datum/equipment_preset/uscm/pfc/marsoc, /obj/structure/closet/secure_closet/marine_personal/marsoc/element),
	)
	for(var/list/contract in role_contracts)
		var/job_type = contract[1]
		var/datum/job/job = new job_type
		if(GET_DEFAULT_ROLE(job.title) != contract[2] || job.disp_title != job.title)
			TEST_FAIL("[job.type]: incorrect canonical/display role mapping")
		if(job.get_spawn_equip_preset(job.title, GLOB.RoleAuthority) != contract[3])
			TEST_FAIL("[job.type]: spawn preset does not match source")
		var/preset_type = contract[3]
		var/datum/equipment_preset/preset = new preset_type
		var/mob/living/carbon/human/subject = allocate(/mob/living/carbon/human)
		preset.load_preset(subject, TRUE, FALSE, null)
		subject.job = job.title
		if(!subject.get_idcard())
			TEST_FAIL("[job.title] spawns without its ID")
		GLOB.RoleAuthority.randomize_squad(subject)
		if(subject.assigned_squad != element)
			TEST_FAIL("[job.title] cannot join its own element: actual=[subject.assigned_squad?.type]/[subject.assigned_squad?.name], usable=[element?.usable], faction=[subject.faction]")
		if(contract[2] == JOB_SQUAD_LEADER && element.squad_leader != subject)
			TEST_FAIL("MARSOC Element Lead was not assigned leadership")
		if(contract[2] == JOB_SQUAD_TEAM_LEADER && element.fireteam_leaders["SQ1"] != subject && element.fireteam_leaders["SQ2"] != subject)
			TEST_FAIL("MARSOC Assistant Element Lead was not assigned a fireteam")
		if(contract[2] != JOB_SQUAD_LEADER && subject.assigned_fireteam != "SQ1")
			TEST_FAIL("[job.title] did not join the source tactical element")
		var/obj/structure/closet/secure_closet/marine_personal/locker = allocate(contract[4])
		if(!locker.is_correct_job(subject) || !locker.is_correct_squad(subject) || length(locker.contents) < 3)
			TEST_FAIL("[job.title] cannot receive source personal locker gear")
		for(var/late in list(FALSE, TRUE))
			var/turf/spawn_turf = subject.get_modular_spawn_turf(job, late)
			if(!spawn_turf || !istype(get_area(spawn_turf), /area/styx))
				TEST_FAIL("[job.title] has no valid Styx spawn, latejoin=[late]")
			else
				subject.forceMove(spawn_turf)
				var/obj/structure/closet/secure_closet/marine_personal/ship_locker = preset.find_personal_locker_for_player(subject, late)
				if(!ship_locker)
					TEST_FAIL("[job.title] has no matching preplaced locker, latejoin=[late]")
		qdel(subject)
		qdel(preset)
		qdel(job)
/datum/unit_test/marsoc_port/proc/check_existing_contracts()
	if(!ispath(text2path("/datum/squad/marine/sof"), /datum/squad))
		TEST_FAIL("Legacy SOF squad was removed")
	var/datum/job/marine/engineer/engineer = new
	if(engineer.gear_preset != /datum/equipment_preset/uscm/engineer)
		TEST_FAIL("Existing marine engineer lost its preset")
	qdel(engineer)
	var/obj/item/clothing/accessory/health/ceramic_plate/marine/legacy_plate = allocate(/obj/item/clothing/accessory/health/ceramic_plate/marine)
	if(legacy_plate.armor_bonus_bullet != 15 || legacy_plate.armor_bonus_bomb != 10 || legacy_plate.armor_bonus_internaldamage != 5)
		TEST_FAIL("Existing marine plate protection was changed")
	for(var/name in GLOB.gear_datums_by_name)
		var/datum/gear/gear = GLOB.gear_datums_by_name[name]
		if(length(gear.allowed_origins))
			TEST_FAIL("Unrestricted faction loadout policy was lost")
	if(MAIN_SHIP_PLATOON != /datum/squad/marine/marsoc)
		var/list/mappings = GLOB.RoleAuthority.get_active_ship_role_mappings(TRUE)
		for(var/job_type in mappings)
			if(findtext("[job_type]", "/marsoc"))
				TEST_FAIL("MARSOC roles leaked into an unrelated ship roster")
#endif

#ifdef UNIT_TESTS
/datum/unit_test/marsoc_sof_armor
#ifdef MARSOC_SOF_ARMOR_TESTS
	focus = TRUE
#endif

/datum/unit_test/marsoc_sof_armor/Run()
	var/mob/living/carbon/human/wearer = allocate(/mob/living/carbon/human)
	var/obj/item/clothing/suit/storage/marine/sof/armor = allocate(/obj/item/clothing/suit/storage/marine/sof)
	if(armor.storage_slots || armor.get_pockets() || armor.pockets.max_storage_space)
		return Fail("SOF armor still exposes built-in storage")
	var/obj/item/clothing/accessory/storage/webbing/m3/mag/webbing = allocate(/obj/item/clothing/accessory/storage/webbing/m3/mag)
	if(!armor.can_attach_accessory(webbing))
		return Fail("SOF rejects M3 magazine webbing")
	armor.attach_accessory(wearer, webbing, TRUE)
	if(armor.get_pockets() != webbing.hold)
		return Fail("Armor opens hidden pockets instead of webbing")
	var/obj/item/clothing/accessory/storage/webbing/m3/duplicate = allocate(/obj/item/clothing/accessory/storage/webbing/m3)
	if(armor.can_attach_accessory(duplicate))
		return Fail("SOF accepts a second inaccessible webbing")
	var/image/visible_webbing = webbing.get_mob_overlay(wearer, WEAR_JACKET)
	if(!visible_webbing || !(visible_webbing.icon_state in icon_states(visible_webbing.icon)))
		return Fail("Attached webbing has no valid worn sprite")
	var/obj/item/ammo_magazine/rifle/m41aMK1/magazine = allocate(/obj/item/ammo_magazine/rifle/m41aMK1)
	wearer.put_in_active_hand(magazine)
	if(!armor.get_pockets().handle_item_insertion(magazine, TRUE, wearer) || magazine.loc != webbing.hold)
		return Fail("Real magazine cannot enter attached webbing")
	armor.get_pockets().remove_from_storage(magazine, wearer)
	if(magazine.loc != wearer)
		return Fail("Real magazine cannot leave attached webbing")
	var/obj/item/clothing/accessory/health/ceramic_plate/marine/plate = allocate(/obj/item/clothing/accessory/health/ceramic_plate/marine)
	var/before = armor.armor_bullet
	if(!armor.can_attach_accessory(plate))
		return Fail("SOF rejects removable armor plate")
	armor.attach_accessory(wearer, plate, TRUE)
	if(armor.armor_bullet != before + plate.armor_bonus_bullet)
		return Fail("Plate does not apply real protection bonus")
	armor.remove_accessory(wearer, plate)
	if(armor.armor_bullet != before || !armor.can_attach_accessory(plate))
		return Fail("Plate cannot be replaced or leaves stale bonus")
	armor.remove_accessory(wearer, webbing)
	if(armor.get_pockets())
		return Fail("Removing webbing reveals hidden storage")
#endif

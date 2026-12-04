#ifdef UNIT_TESTS
#define DIMA_CONTACT_CHECK(condition, message) if(!(condition)) { return Fail(message, __FILE__, __LINE__) }
/datum/unit_test/dima_contact_and_supplies
#if defined(DIMA_CONTACT_TESTS) || defined(DIMA_FIRING_TESTS)
	focus = TRUE
#endif

/datum/unit_test/dima_contact_and_supplies/Run()
	var/turf/center = locate(run_loc_floor_bottom_left.x + 12, run_loc_floor_bottom_left.y + 12, run_loc_floor_bottom_left.z)
	var/area/laboratory = allocate(/area)
	laboratory.requires_power = FALSE
	laboratory.temperature = T20C
	laboratory.pressure = ONE_ATMOSPHERE
	laboratory.gas_type = GAS_TYPE_AIR
	laboratory.base_lighting_alpha = 255
	for(var/turf/tile in range(10, center))
		var/turf/floor = new /turf/open/floor/plating(tile)
		floor.change_area(get_area(floor), laboratory)
		floor.luminosity = 1
	center = locate(center.x, center.y, center.z)
	var/mob/living/carbon/human/leader = allocate(/mob/living/carbon/human, get_step(center, WEST))
	leader.faction = FACTION_MARINE
	leader.skills = new /datum/skills/SL(leader)
	leader.skills.set_skill(SKILL_LEADERSHIP, 1)
	for(var/role in list("rifleman", "medic", "technician"))
		var/datum/dima_bot/controller = GLOB.dima_bot_registry.spawn_bot(center, role)
		DIMA_CONTACT_CHECK(controller && istype(controller.brain, /datum/human_ai_brain/dima), "[role] did not receive dedicated brain")
		allocated += controller.bot
		GLOB.human_ai_brains -= controller.brain
		DIMA_CONTACT_CHECK(controller.claim(leader), "[role] claim failed")
		var/datum/component/dima_bot_controls/controls = leader.AddComponent(/datum/component/dima_bot_controls)
		controls.select_bot(controller)
		controller.issue_order(leader, "follow")
		controls.select_pointed_bot(controller.bot)
		DIMA_CONTACT_CHECK(controller.order == "follow", "Reselecting owned bot reset orders")
		controls.select_pointed_bot(get_step(center, SOUTH))
		DIMA_CONTACT_CHECK(controls.selected == controller && controller.commander == leader, "Pointing at ground lost command selection")
		controller.issue_order(leader, "hold")
		var/obj/item/weapon/gun/gun = controller.brain.primary_weapon
		DIMA_CONTACT_CHECK(gun?.current_mag, "[role] lacks loaded weapon")
		for(var/distance in list(1, 0))
			var/turf/enemy_tile = distance ? get_step(center, EAST) : center
			var/mob/living/carbon/human/enemy = allocate(/mob/living/carbon/human, enemy_tile)
			enemy.faction = FACTION_XENOMORPH
			controller.brain.set_target(enemy)
			var/before = gun.current_mag.current_rounds
			var/damage_before = enemy.getBruteLoss() + enemy.getFireLoss()
			var/deadline = world.time + 10 SECONDS
			while(world.time < deadline && (gun.current_mag.current_rounds >= before || enemy.getBruteLoss() + enemy.getFireLoss() <= damage_before))
				controller.brain.process(0.2)
				sleep(0.2 SECONDS)
			DIMA_CONTACT_CHECK(controller.bot.a_intent == INTENT_HARM && gun.current_mag.current_rounds < before && enemy.getBruteLoss() + enemy.getFireLoss() > damage_before, "[role] failed actual pointblank at distance[distance]: intent=[controller.bot.a_intent], rounds=[before]->[gun.current_mag.current_rounds], damage=[enemy.getBruteLoss()]")
			qdel(enemy)
			controller.brain.lose_target()
			controller.brain.exit_combat()
			DIMA_CONTACT_CHECK(controller.bot.a_intent == INTENT_HELP, "[role] did not return to first intent")
		controller.bot.set_resting(TRUE, TRUE)
		for(var/i in 1 to 3)
			controller.brain.process(0.2)
		DIMA_CONTACT_CHECK(controller.bot.resting && controller.bot.body_position == LYING_DOWN, "[role] automatically stood from manual rest")
		controller.issue_order(leader, "follow")
		var/posture_deadline = world.time + 4 SECONDS
		while(controller.bot.resting && world.time < posture_deadline)
			controller.brain.process(0.2)
			sleep(0.2 SECONDS)
		DIMA_CONTACT_CHECK(!controller.bot.resting, "[role] movement order did not resume standing")
		controller.issue_order(leader, "hold")
		var/obj/structure/bed/chair/seat = allocate(/obj/structure/bed/chair, center)
		seat.buckle_mob(controller.bot, leader)
		DIMA_CONTACT_CHECK(controller.bot.buckled == seat, "[role] could not buckle into chair")
		for(var/i in 1 to 3)
			controller.brain.process(0.2)
		DIMA_CONTACT_CHECK(controller.bot.buckled == seat, "[role] AI unbuckled chair")
		controller.issue_order(leader, "follow")
		DIMA_CONTACT_CHECK(!controller.bot.buckled, "[role] did not leave chair on movement order")
		qdel(seat)
		for(var/obj/item/ammo_magazine/spare in controller.owned_items())
			if(controller.spare_magazine_count() < 5)
				break
			qdel(spare)
		var/obj/item/ammo_box/magazine/empty/box = new(get_step(center, SOUTH))
		var/magazine_path = gun.current_mag.type
		var/obj/item/ammo_magazine/marker = new magazine_path(box)
		box.deploy_ammo_box(leader, get_step(center, SOUTH))
		var/obj/structure/magazine_box/source = locate() in get_step(center, SOUTH)
		DIMA_CONTACT_CHECK(source?.item_box == box, "Native deployed ammo box missing")
		controller.brain.in_combat = FALSE
		controller.issue_order(leader, "resupply")
		DIMA_CONTACT_CHECK(controller.set_logistics_target(leader, source, "resupply"), "[role] supply point rejected")
		controller.resupply_step()
		var/deadline = world.time + 5 SECONDS
		while(controller.working && world.time < deadline)
			sleep(0.2 SECONDS)
		DIMA_CONTACT_CHECK(marker in controller.owned_items(), "[role] failed resupply from native deployed box, spare=[controller.spare_magazine_count()]")
		qdel(source)
		controller.issue_order(leader, "follow")
		var/obj/item/attachable/attached_gun/grenade/launcher = controller.launcher()
		DIMA_CONTACT_CHECK(launcher, "[role] default rifle lacks launcher")
		for(var/obj/item/explosive/grenade/grenade in launcher.contents.Copy())
			qdel(grenade)
		launcher.current_rounds = 0
		launcher.in_chamber = null
		launcher.loaded_grenades = list()
		for(var/obj/item/explosive/grenade/grenade in controller.owned_items())
			qdel(grenade)
		var/obj/item/ammo_box/magazine/nade_box/grenade_box = new(get_step(center, SOUTH))
		grenade_box.deploy_ammo_box(leader, get_step(center, SOUTH))
		var/obj/structure/magazine_box/nade_box/grenade_source = locate() in get_step(center, SOUTH)
		DIMA_CONTACT_CHECK(grenade_source?.boom_box == grenade_box && controller.valid_supply_source(grenade_source), "Deployed grenade boom_box not recognized")
		var/stock_before = length(grenade_box.contents)
		controller.next_ammo_pickup = 0
		DIMA_CONTACT_CHECK(controller.pickup_compatible_ammo() && controller.grenade_stock() == 1 && length(grenade_box.contents) == stock_before - 1, "[role] failed native grenade box pickup")
		controller.launcher_step()
		deadline = world.time + 5 SECONDS
		while(controller.working && world.time < deadline)
			sleep(0.2 SECONDS)
		DIMA_CONTACT_CHECK(launcher.current_rounds || launcher.in_chamber, "[role] failed grenade reload")
		qdel(grenade_source)
		var/obj/item/explosive/grenade/loaded = launcher.in_chamber || launcher.loaded_grenades[1]
		loaded.antigrief_protection = FALSE
		var/list/hostiles = list()
		for(var/i in 1 to 6)
			var/mob/living/carbon/human/hostile = allocate(/mob/living/carbon/human, locate(center.x + 6, center.y + ((i % 3) - 1), center.z))
			hostile.faction = FACTION_XENOMORPH
			hostiles += hostile
		controller.issue_order(leader, "follow")
		controller.next_threat_scan = 0
		controller.next_launcher_shot = 0
		gun.unwield(controller.bot)
		var/datum/ai_action/fire_at_target/dima/ongoing_fire = new(controller.brain)
		controller.brain.ongoing_actions += ongoing_fire
		deadline = world.time + 10 SECONDS
		while(world.time < deadline && !QDELETED(loaded) && !loaded.active)
			controller.brain.process(0.2)
			sleep(0.2 SECONDS)
		DIMA_CONTACT_CHECK((QDELETED(loaded) || loaded.active) && !launcher.in_chamber && launcher.current_rounds == 0, "[role] scheduler never launched box grenade: position=[controller.bot.x],[controller.bot.y], combat=[controller.brain.in_combat], target=[controller.brain.current_target]")
		if(!QDELETED(loaded))
			qdel(loaded)
		for(var/mob/living/hostile in hostiles)
			qdel(hostile)
		qdel(controller.bot)
	var/datum/dima_bot/xeno_fighter = GLOB.dima_bot_registry.spawn_bot(center, "rifleman")
	allocated += xeno_fighter.bot
	GLOB.human_ai_brains -= xeno_fighter.brain
	DIMA_CONTACT_CHECK(xeno_fighter.claim(leader), "Xeno test fighter claim failed")
	var/mob/living/carbon/xenomorph/runner/runner = allocate(/mob/living/carbon/xenomorph/runner, get_step(center, EAST))
	runner.acid_blood_damage = 0
	var/initial_xeno_health = runner.health
	xeno_fighter.brain.set_target(runner)
	var/xeno_deadline = world.time + 10 SECONDS
	while(world.time < xeno_deadline && runner.health >= initial_xeno_health)
		xeno_fighter.brain.process(0.2)
		sleep(0.2 SECONDS)
	DIMA_CONTACT_CHECK(runner.health < initial_xeno_health, "Adjacent actual xenomorph took no damage")
	qdel(runner)
	qdel(xeno_fighter.bot)
	var/datum/dima_bot/medic = GLOB.dima_bot_registry.spawn_bot(center, "medic")
	allocated += medic.bot
	GLOB.human_ai_brains -= medic.brain
	DIMA_CONTACT_CHECK(medic.claim(leader), "Medic claim failed")
	for(var/obj/item/reagent_container/drug in medic.owned_items())
		if(istype(drug, /obj/item/reagent_container/pill) || istype(drug, /obj/item/reagent_container/hypospray/autoinjector))
			qdel(drug)
	var/obj/item/storage/pill_bottle/antitox/bottle = new(medic.bot.back)
	var/count_before = length(bottle.contents)
	leader.adjustToxLoss(40)
	DIMA_CONTACT_CHECK(medic.treat_patient(leader, medic.order_generation), "Medic did not scan pill patient")
	DIMA_CONTACT_CHECK(medic.treat_patient(leader, medic.order_generation), "Medic did not use pill bottle")
	var/datum/component/dima_patient_doses/ledger = leader.GetComponent(/datum/component/dima_patient_doses)
	DIMA_CONTACT_CHECK(length(bottle.contents) == count_before - 1 && bottle.loc == medic.bot.back && ledger?.pending_amount("anti_toxin") > 0, "Pill bottle stock/ingestion/backpack cleanup failed")
	var/obj/item/reagent_container/pill/remaining_pill = locate() in bottle.contents
	DIMA_CONTACT_CHECK(!medic.safe_dose(leader, remaining_pill.reagents, remaining_pill.reagents.total_volume), "Second pill ignored pending dose")
#undef DIMA_CONTACT_CHECK
#endif

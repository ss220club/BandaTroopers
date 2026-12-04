#ifdef UNIT_TESTS
/datum/unit_test/dima_actual_firing
#ifdef DIMA_FIRING_TESTS
	focus = TRUE
#endif

/datum/unit_test/dima_actual_firing/Run()
	var/datum/unit_test/dima_bots/regression = new
	regression.Run()
	var/regression_passed = regression.succeeded
	if(!regression_passed)
		world.log << json_encode(regression.fail_reasons)
	qdel(regression)
	if(!regression_passed)
		return Fail("Existing Dima mechanics regression failed")
	world.log << "Dima existing medicine, construction, inventory and authority regression PASS"
	var/turf/center = locate(run_loc_floor_bottom_left.x + 12, run_loc_floor_bottom_left.y + 12, run_loc_floor_bottom_left.z)
	var/area/laboratory = allocate(/area)
	laboratory.requires_power = FALSE
	laboratory.temperature = T20C
	laboratory.pressure = ONE_ATMOSPHERE
	laboratory.gas_type = GAS_TYPE_AIR
	laboratory.base_lighting_alpha = 255
	for(var/turf/tile in range(7, center))
		var/turf/floor = new /turf/open/floor/plating(tile)
		floor.change_area(get_area(floor), laboratory)
		floor.luminosity = 1
	center = locate(center.x, center.y, center.z)
	var/datum/dima_bot/controller = GLOB.dima_bot_registry.spawn_bot(center, "rifleman")
	if(!controller)
		return Fail("Factory failed")
	allocated += controller.bot
	GLOB.human_ai_brains -= controller.brain
	var/mob/living/carbon/human/commander = allocate(/mob/living/carbon/human, locate(center.x - 2, center.y, center.z))
	commander.faction = FACTION_MARINE
	commander.skills = new /datum/skills/SL(commander)
	commander.skills.set_skill(SKILL_LEADERSHIP, 1)
	if(!controller.claim(commander))
		return Fail("Commander could not claim rifleman")
	var/mob/living/carbon/human/enemy = allocate(/mob/living/carbon/human, locate(center.x + 4, center.y, center.z))
	enemy.faction = FACTION_XENOMORPH
	var/obj/item/weapon/gun/gun = controller.brain.primary_weapon
	if(!gun || !gun.current_mag)
		return Fail("No loaded primary weapon")
	var/before = gun.current_mag.current_rounds
	var/initial_damage = enemy.getBruteLoss() + enemy.getFireLoss()
	var/deadline = world.time + 15 SECONDS
	while(world.time < deadline && (gun.current_mag.current_rounds >= before || enemy.getBruteLoss() + enemy.getFireLoss() <= initial_damage))
		controller.brain.process(0.2)
		sleep(0.2 SECONDS)
	if(gun.current_mag.current_rounds >= before)
		return Fail("No actual shots: target=[controller.brain.current_target], combat=[controller.brain.in_combat], weapon=[gun], held=[controller.bot.get_active_hand()], flags=[gun.flags_item], working=[controller.working], safe=[controller.safe_firing_line(center, enemy)], gunuser=[gun.get_gun_user()], able=[gun.able_to_fire(controller.bot)], safety=[gun.flags_gun_features & GUN_TRIGGER_SAFETY], actions=[controller.brain.ongoing_actions.Join(";")], reload=[controller.brain.should_reload()], active=[gun.active_attachable], auto=[SSautomatedfire.shooter_count]")
	if(enemy.getBruteLoss() + enemy.getFireLoss() <= initial_damage)
		return Fail("Rounds consumed but enemy never hit")
	if(get_turf(controller.bot) != center)
		return Fail("Hold moved while firing at single enemy")
	qdel(enemy)
	controller.brain.lose_target()
	controller.brain.in_combat = FALSE
	controller.next_threat_scan = 0
	commander.forceMove(locate(center.x - 5, center.y, center.z))
	if(!controller.issue_order(commander, "follow"))
		return Fail("Follow rejected")
	deadline = world.time + 15 SECONDS
	while(world.time < deadline && get_dist(controller.bot, commander) > 2)
		controller.brain.process(0.2)
		sleep(0.2 SECONDS)
	if(get_dist(controller.bot, commander) > 2)
		return Fail("Follow never approached commander: loc=[controller.bot.x],[controller.bot.y], order=[controller.order], working=[controller.working], move=[controller.bot.mobility_flags], wait=[controller.wait_reason]")
	controller.bot.forceMove(center)
	commander.forceMove(get_step(center, WEST))
	controller.issue_order(commander, "follow")
	var/mob/living/carbon/human/patient = allocate(/mob/living/carbon/human, get_step(center, NORTH))
	patient.faction = FACTION_MARINE
	patient.apply_damage(35, BRUTE, "chest")
	patient.set_resting(TRUE, TRUE)
	enemy = allocate(/mob/living/carbon/human, locate(center.x + 4, center.y, center.z))
	enemy.faction = FACTION_XENOMORPH
	controller.brain.set_target(enemy)
	controller.brain.in_combat = TRUE
	controller.next_threat_scan = 0
	var/turf/incident = get_turf(patient)
	controller.next_rescue_scan = 0
	deadline = world.time + 30 SECONDS
	while(world.time < deadline && get_dist(patient, incident) < 5)
		controller.brain.process(0.2)
		sleep(0.2 SECONDS)
	if(get_dist(patient, incident) < 5)
		return Fail("Casualty not dragged five tiles: distance=[get_dist(patient, incident)], stage=[controller.rescue_stage], pulling=[controller.bot.pulling], hands=[controller.bot.l_hand]/[controller.bot.r_hand], order=[controller.order]")
	var/datum/component/tts_component/voice_component = controller.bot.GetComponent(/datum/component/tts_component)
	if(!voice_component?.tts_seed || voice_component.tts_seed.gender != "Мужской" || controller.bot.tts_seed != voice_component.tts_seed)
		return Fail("Missing male TTS component/seed")
	qdel(enemy)
	controller.brain.lose_target()
	controller.brain.in_combat = FALSE
	check_new_mechanics(controller, commander, center)
#endif

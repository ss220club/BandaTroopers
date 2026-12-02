#ifdef UNIT_TESTS
#define DIMA_ASSERT(condition, message) if(!(condition)) { return Fail(message, __FILE__, __LINE__) }
/datum/unit_test/dima_bots
#ifdef DIMA_BOT_TESTS
	focus = TRUE
#endif

/datum/unit_test/dima_bots/Run()
	// The stock unit-test room is only 5x5. Use an isolated larger floor for range tests.
	var/turf/center = locate(run_loc_floor_bottom_left.x + 12, run_loc_floor_bottom_left.y + 12, run_loc_floor_bottom_left.z)
	var/area/laboratory = allocate(/area)
	laboratory.requires_power = FALSE
	laboratory.base_lighting_alpha = 255
	laboratory.temperature = T20C
	laboratory.pressure = ONE_ATMOSPHERE
	laboratory.gas_type = GAS_TYPE_AIR
	for(var/turf/tile in range(12, center))
		var/turf/floor = new /turf/open/floor/plating(tile)
		floor.change_area(get_area(floor), laboratory)
	center = locate(center.x, center.y, center.z)
	var/mob/living/carbon/human/leader = allocate(/mob/living/carbon/human, get_step(center, WEST))
	leader.faction = FACTION_MARINE
	leader.skills = new /datum/skills/SL(leader)
	leader.skills.set_skill(SKILL_LEADERSHIP, SKILL_LEAD_TRAINED)
	var/datum/dima_bot/controller = GLOB.dima_bot_registry.spawn_bot(center, "rifleman")
	DIMA_ASSERT(controller, "GM factory failed to spawn rifleman")
	allocated += controller.bot
	GLOB.human_ai_brains -= controller.brain
	DIMA_ASSERT(controller.bot.faction == FACTION_MARINE, "New bot is not USCM")
	leader.skills.set_skill(SKILL_LEADERSHIP, 0)
	DIMA_ASSERT(!controller.claim(leader), "Leadership 0 claimed a bot")
	leader.skills.set_skill(SKILL_LEADERSHIP, SKILL_LEAD_TRAINED)
	leader.invisibility = 100
	DIMA_ASSERT(!controller.claim(leader), "Invisible commander claimed a bot")
	leader.invisibility = 0
	DIMA_ASSERT(controller.claim(leader), "Visible trained leader cannot claim a bot")
	leader.faction = FACTION_UPP
	DIMA_ASSERT(controller.claim(leader) && controller.bot.faction == FACTION_MARINE, "Claim changed fixed USCM identity")
	leader.faction = FACTION_MARINE
	var/mob/living/carbon/human/senior = allocate(/mob/living/carbon/human, get_step(center, SOUTHWEST))
	senior.faction = FACTION_MARINE
	senior.skills = new /datum/skills/SL(senior)
	senior.skills.set_skill(SKILL_LEADERSHIP, 1)
	DIMA_ASSERT(!controller.claim(senior), "Equal Leadership stole occupied bot")
	senior.skills.set_skill(SKILL_LEADERSHIP, 2)
	DIMA_ASSERT(controller.claim(senior), "Higher Leadership could not take command")
	DIMA_ASSERT(!controller.issue_order(leader, "follow"), "Former commander retained authority")
	DIMA_ASSERT(!controller.claim(leader), "Lower Leadership stole occupied bot")
	leader.skills.set_skill(SKILL_LEADERSHIP, 0)
	DIMA_ASSERT(!controller.transfer_to(senior, leader), "Delegation accepted Leadership zero")
	leader.skills.set_skill(SKILL_LEADERSHIP, 1)
	leader.invisibility = 100
	DIMA_ASSERT(!controller.transfer_to(senior, leader), "Delegation ignored recipient visibility")
	leader.invisibility = 0
	DIMA_ASSERT(controller.transfer_to(senior, leader), "Owner could not delegate to lower Leadership")
	DIMA_ASSERT(controller.commander == leader, "Delegation did not replace commander")
	var/datum/component/dima_bot_controls/new_controls = leader.GetComponent(/datum/component/dima_bot_controls)
	DIMA_ASSERT(new_controls?.selected == controller, "Recipient did not receive selected bot controls")
	DIMA_ASSERT(!controller.transfer_to(senior, leader), "Former owner could delegate bot again")
	DIMA_ASSERT(controller.issue_order(leader, "follow") && controller.order == "follow", "New owner cannot cancel Stay with Follow")
	DIMA_ASSERT(!controller.issue_order(leader, "build"), "Rifleman accepted technician order")
	leader.invisibility = 100
	DIMA_ASSERT(!controller.issue_order(leader, "follow"), "Orders bypassed visibility check")
	leader.invisibility = 0
	DIMA_ASSERT(controller.issue_order(leader, "hold"), "Hold rejected")
	var/turf/original = get_turf(controller.bot)
	controller.bot.Move(get_step(original, NORTH), NORTH)
	DIMA_ASSERT(get_turf(controller.bot) == original, "Hold allowed autonomous movement")
	DIMA_ASSERT(controller.issue_order(leader, "guard"), "Guard rejected")
	controller.bot.forceMove(locate(center.x + 5, center.y, center.z))
	var/turf/edge = get_turf(controller.bot)
	controller.bot.Move(get_step(edge, EAST), EAST)
	DIMA_ASSERT(get_turf(controller.bot) == edge, "Guard walked outside five-tile zone")
	controller.bot.forceMove(center)
	var/mob/living/carbon/human/enemy = allocate(/mob/living/carbon/human, locate(center.x + 4, center.y, center.z))
	enemy.faction = FACTION_XENOMORPH
	DIMA_ASSERT(controller.safe_firing_line(center, enemy), "Unobstructed enemy line rejected")
	var/mob/living/carbon/human/friendly = allocate(/mob/living/carbon/human, locate(center.x + 2, center.y, center.z))
	friendly.faction = FACTION_MARINE
	DIMA_ASSERT(!controller.safe_firing_line(center, enemy), "Ally standing in firing line was not protected")
	friendly.set_lying_down()
	DIMA_ASSERT(!controller.safe_firing_line(center, enemy), "Downed ally in firing line was not protected")
	var/obj/item/clothing/uniform = controller.bot.w_uniform
	var/obj/item/clothing/accessory/storage/tool_webbing/test_webbing = new(uniform)
	LAZYADD(uniform.accessories, test_webbing)
	var/obj/item/tool/wirecutters/nested_tool = new(test_webbing.hold)
	DIMA_ASSERT(nested_tool in controller.owned_items(), "Inventory traversal missed uniform webbing contents")
	var/obj/item/weapon/gun/gun = controller.brain.primary_weapon
	DIMA_ASSERT(gun, "Rifleman has no primary weapon")
	DIMA_ASSERT(SEND_SIGNAL(gun, COMSIG_GUN_BEFORE_FIRE, null, enemy, controller.bot) & COMPONENT_HARD_CANCEL_GUN_BEFORE_FIRE, "Actual per-shot signal did not cancel unsafe shot")
	friendly.forceMove(get_step(center, SOUTH))
	DIMA_ASSERT(controller.safe_firing_line(center, enemy), "Shot still blocked after ally moved clear")
	var/obj/item/reagent_container/hypospray/autoinjector/bicaridine/injector = allocate(/obj/item/reagent_container/hypospray/autoinjector/bicaridine)
	DIMA_ASSERT(controller.safe_dose(friendly, injector.reagents, injector.amount_per_transfer_from_this), "Initial therapeutic dose rejected")
	var/datum/component/dima_patient_doses/ledger = friendly.AddComponent(/datum/component/dima_patient_doses)
	ledger.reserve(injector.reagents, injector.amount_per_transfer_from_this)
	DIMA_ASSERT(!controller.safe_dose(friendly, injector.reagents, injector.amount_per_transfer_from_this), "Delayed dose not counted by second medic")
	ledger.reservations.Cut()
	friendly.reagents.add_reagent("bicaridine", 29)
	DIMA_ASSERT(!controller.safe_dose(friendly, injector.reagents, injector.amount_per_transfer_from_this), "Active medicine allowed stacking/OD")
	friendly.reagents.clear_reagents()
	var/datum/reagents/pill_dose = new(20)
	pill_dose.add_reagent("bicaridine", 5)
	DIMA_ASSERT(controller.ingest_reserved_dose(friendly, pill_dose, 5), "Real delayed pill ingestion failed")
	DIMA_ASSERT(ledger.pending_amount("bicaridine") == 5 && !friendly.reagents.get_reagent_amount("bicaridine"), "Pill did not reserve delayed dose before absorption")
	DIMA_ASSERT(!controller.safe_dose(friendly, injector.reagents, injector.amount_per_transfer_from_this), "Second medic ignored actual delayed pill")
	var/dose_deadline = world.time + 20 SECONDS
	while(ledger.pending_amount("bicaridine") && world.time < dose_deadline)
		sleep(0.2 SECONDS)
	DIMA_ASSERT(!ledger.pending_amount("bicaridine") && friendly.reagents.get_reagent_amount("bicaridine") > 0, "Delayed dose reservation was not released after real absorption")
	qdel(pill_dose)
	friendly.reagents.clear_reagents()

	var/datum/dima_bot/engineer = GLOB.dima_bot_registry.spawn_bot(locate(center.x, center.y + 3, center.z), "technician")
	DIMA_ASSERT(engineer, "Technician factory failed")
	allocated += engineer.bot
	GLOB.human_ai_brains -= engineer.brain
	engineer.bot.forceMove(center)
	var/list/job = list("tile" = get_step(center, NORTH), "dir" = NORTH, "gate" = FALSE)
	var/before = engineer.material_amount(/obj/item/stack/sheet/metal)
	DIMA_ASSERT(engineer.build_edge(job), "Metal barricade failed")
	DIMA_ASSERT(engineer.material_amount(/obj/item/stack/sheet/metal) == before - 4, "Metal barricade did not consume four real sheets")
	DIMA_ASSERT(!engineer.build_edge(job), "Duplicate edge was constructed")
	DIMA_ASSERT(engineer.material_amount(/obj/item/stack/sheet/metal) == before - 4, "Duplicate attempt spent materials")
	for(var/obj/item/stack/sheet/metal/metal in engineer.owned_items())
		qdel(metal)
	for(var/obj/item/stack/sheet/plasteel/old_plasteel in engineer.owned_items())
		qdel(old_plasteel)
	var/obj/item/stack/sheet/plasteel/plasteel = new(engineer.bot.back)
	plasteel.amount = 8
	leader.forceMove(locate(center.x - 4, center.y - 4, center.z))
	var/list/gate_job = list("tile" = get_step(center, WEST), "dir" = SOUTH, "gate" = TRUE)
	DIMA_ASSERT(engineer.build_edge(gate_job) && !engineer.material_amount(/obj/item/stack/sheet/plasteel), "Plasteel-only folding gate did not consume eight sheets")
	for(var/obj/item/stack/sandbags/old_sand in engineer.owned_items())
		qdel(old_sand)
	var/obj/item/stack/sandbags/sand = new(engineer.bot.back)
	sand.amount = 5
	DIMA_ASSERT(engineer.build_edge(list("tile" = get_step(center, EAST), "dir" = SOUTH, "gate" = FALSE)), "Sandbag-only barricade failed")
	DIMA_ASSERT(!engineer.material_amount(/obj/item/stack/sandbags), "Sandbags were not consumed")
	var/area/test_area = get_area(center)
	var/old_ceiling = test_area.ceiling
	test_area.ceiling = CEILING_NONE
	var/list/plan = engineer.plan_fortifications(center, NORTH)
	test_area.ceiling = old_ceiling
	DIMA_ASSERT(length(plan) <= 20, "Outdoor planner created more than one perimeter")
	for(var/list/planned_job as anything in plan)
		DIMA_ASSERT(get_dist(center, planned_job["tile"]) == 2, "Outdoor planner built an interior ring")
	var/datum/dima_bot/medic = GLOB.dima_bot_registry.spawn_bot(locate(center.x, center.y - 3, center.z), "medic")
	DIMA_ASSERT(medic, "Medic factory failed")
	allocated += medic.bot
	GLOB.human_ai_brains -= medic.brain
	medic.bot.forceMove(locate(center.x, center.y - 2, center.z))
	friendly.apply_damage(15, BRUTE, "l_arm")
	var/brute_before_scan = friendly.getBruteLoss()
	DIMA_ASSERT(medic.treat_patient(friendly, medic.order_generation), "Medic did not perform actual analyzer scan")
	DIMA_ASSERT(medic.last_scanned_patient == friendly && friendly.getBruteLoss() == brute_before_scan, "Medic treated before scanning")
	var/dressing_stock = medic.material_amount(/obj/item/stack/medical)
	DIMA_ASSERT(medic.treat_patient(friendly, medic.order_generation), "Medic did not apply actual dressing after scanning")
	DIMA_ASSERT(medic.material_amount(/obj/item/stack/medical) < dressing_stock, "Dressing was not consumed: stock=[dressing_stock]->[medic.material_amount(/obj/item/stack/medical)], brute=[brute_before_scan]->[friendly.getBruteLoss()], zone=[medic.bot.zone_selected], busy=[medic.bot.action_busy]")
	DIMA_ASSERT(!friendly.reagents.get_reagent_amount("bicaridine"), "Medic injected drugs before treating wounds")
	friendly.apply_damage(15, BURN, "r_arm")
	var/obj/limb/burned_arm = friendly.get_limb("r_arm")
	var/list/wound_trace = list()
	for(var/obj/limb/part as anything in friendly.limbs)
		for(var/datum/wound/wound as anything in part.wounds)
			wound_trace += "[part.name]:[wound.damage_type]:b[wound.bandaged]:s[wound.salved]"
	for(var/attempt in 1 to 8)
		if(burned_arm.is_salved() || burned_arm.burn_dam <= 0)
			break
		DIMA_ASSERT(medic.treat_patient(friendly, medic.order_generation), "Medic did not treat burn")
	DIMA_ASSERT(burned_arm.is_salved() || burned_arm.burn_dam <= 0, "Burn remains untreated: damage=[burned_arm.burn_dam], zone=[medic.bot.zone_selected], temp=[friendly.bodytemperature], wounds=[jointext(wound_trace, ";")]")
	var/ointment_stock = medic.material_amount(/obj/item/stack/medical/advanced/ointment) + medic.material_amount(/obj/item/stack/medical/ointment)
	var/obj/limb/broken_leg = friendly.get_limb("l_leg")
	broken_leg.status |= LIMB_BROKEN
	DIMA_ASSERT(medic.treat_patient(friendly, medic.order_generation), "Medic did not treat fracture after dressing wounds")
	DIMA_ASSERT(broken_leg.status & LIMB_SPLINTED, "Actual splint was not applied")
	DIMA_ASSERT(medic.material_amount(/obj/item/stack/medical/advanced/ointment) + medic.material_amount(/obj/item/stack/medical/ointment) == ointment_stock, "Medic wasted burn kits on already salved wounds")

	controller.casualty = friendly
	controller.casualty_origin = get_turf(friendly)
	controller.rescue_stage = "approach"
	controller.order = "follow"
	DIMA_ASSERT(controller.find_medic(friendly) == medic.bot, "Nearby allied medic was not found")
	controller.rescue_step()
	DIMA_ASSERT(controller.bot.pulling != friendly, "Soldier dragged patient away from nearby medic")
	controller.casualty = null
	controller.clear_rescue()
	leader.forceMove(get_step(center, WEST))
	controller.bot.forceMove(center)
	var/obj/item/storage/backpack/old_pack = controller.bot.back
	DIMA_ASSERT(old_pack, "Rifleman has no backpack for replacement test")
	var/list/old_contents = old_pack.contents.Copy()
	var/obj/item/storage/backpack/tiny_pack = allocate(/obj/item/storage/backpack)
	tiny_pack.max_storage_space = 1
	tiny_pack.storage_slots = 1
	tiny_pack.max_w_class = 1
	leader.put_in_active_hand(tiny_pack)
	DIMA_ASSERT(!controller.receive_offer(leader), "Undersized backpack replacement was accepted")
	DIMA_ASSERT(controller.bot.back == old_pack && tiny_pack.loc == leader && length(old_pack.contents) == length(old_contents), "Failed backpack swap lost items or displaced old gear")
	leader.drop_held_item(tiny_pack)
	var/obj/item/storage/backpack/new_pack = allocate(/obj/item/storage/backpack/marine)
	new_pack.max_storage_space = 200
	new_pack.storage_slots = 100
	new_pack.max_w_class = SIZE_HUGE
	leader.put_in_active_hand(new_pack)
	DIMA_ASSERT(controller.bot.receive_from(leader), "Spacious backpack replacement failed")
	DIMA_ASSERT(controller.bot.back == new_pack && isturf(old_pack.loc) && !length(old_pack.contents), "Old backpack was not emptied and dropped")
	for(var/obj/item/content in old_contents)
		DIMA_ASSERT(content.loc == new_pack, "Backpack contents did not move to new pack")
	for(var/obj/item/ammo_magazine/old_mag in controller.owned_items())
		if(!isgun(old_mag.loc))
			qdel(old_mag)
	var/mag_type = gun.current_mag.type
	var/obj/item/ammo_magazine/mag1 = new mag_type(new_pack)
	var/obj/item/ammo_magazine/mag2 = new mag_type(new_pack)
	DIMA_ASSERT(controller.share_ammo(), "Bot with two spare magazines did not share one")
	DIMA_ASSERT(isturf(mag1.loc) && mag2.loc == new_pack, "Ammo command dropped wrong number of magazines")
	DIMA_ASSERT(!controller.share_ammo() && mag2.loc == new_pack, "Bot gave away its last spare magazine")
	DIMA_ASSERT(/datum/ai_action/item_pickup in controller.brain.action_blacklist, "Bot can loot the floor without permission")
	controller.on_hurt(null, list("damage" = 5), BRUTE)
	var/pain_cooldown = controller.next_pain_line
	controller.on_hurt(null, list("damage" = 5), BRUTE)
	DIMA_ASSERT(controller.next_pain_line == pain_cooldown && pain_cooldown > world.time, "Pain lines have no cooldown")
	DIMA_ASSERT(controller.bot.gender == MALE, "Bot did not use male identity")
	var/list/idle_seen = list()
	var/idle_count = length(controller.remaining_idle_lines)
	for(var/i in 1 to idle_count)
		var/line = controller.take_idle_line()
		DIMA_ASSERT(line && !(line in idle_seen), "Idle dialogue repeated before exhaustion")
		idle_seen += line
	DIMA_ASSERT(!controller.take_idle_line(), "Exhausted dialogue bank generated another line")
	DIMA_ASSERT(!controller.pickup_compatible_ammo() && isturf(mag1.loc), "Bot reclaimed donated ammunition")
	var/obj/item/ammo_magazine/loose_mag = new mag_type(get_step(center, SOUTHWEST))
	controller.next_ammo_pickup = 0
	DIMA_ASSERT(controller.pickup_compatible_ammo() && !isturf(loose_mag.loc), "Bot did not collect compatible ammunition")
	controller.brain.current_target = null
	controller.brain.in_combat = FALSE
	controller.bot.nutrition = 0
	var/obj/item/storage/box/mre/ration = new(new_pack)
	var/obj/item/mre_food_packet/entree/uscm/packet = new(ration)
	// Use a single known packet so the nutrition assertion is deterministic.
	for(var/obj/item/item in controller.owned_items())
		if(item != packet && (istype(item, /obj/item/mre_food_packet) || istype(item, /obj/item/reagent_container/food/snacks)))
			qdel(item)
	controller.eat_ration()
	var/deadline = world.time + 15 SECONDS
	while(controller.working && world.time < deadline)
		sleep(0.2 SECONDS)
	DIMA_ASSERT(!controller.working && ration.isopened && QDELETED(packet), "Bot did not open real ration and unwrap food")
	var/obj/item/reagent_container/food/snacks/eaten_food
	for(var/obj/item/reagent_container/food/snacks/food in controller.owned_items())
		if(food.bitecount > 0)
			eaten_food = food
	DIMA_ASSERT(eaten_food, "Bot did not consume an actual bite")
	// Native food uses the same ten-second ingestion delay as pills.
	deadline = world.time + 20 SECONDS
	while(controller.bot.nutrition <= 0 && world.time < deadline)
		sleep(0.2 SECONDS)
	DIMA_ASSERT(controller.bot.nutrition > 0, "Eating supplied no real nutrition after absorption")
	var/obj/item/storage/fancy/cigarettes/gift_pack = new(new_pack)
	var/cig_count = length(gift_pack.contents)
	var/obj/item/tool/lighter/light = new(new_pack)
	controller.wants_smoke = TRUE
	controller.notice_smoking_gift(gift_pack)
	controller.smoke_break()
	deadline = world.time + 15 SECONDS
	while(controller.working && world.time < deadline)
		sleep(0.2 SECONDS)
	DIMA_ASSERT(istype(controller.bot.wear_mask, /obj/item/clothing/mask/cigarette) && controller.bot.wear_mask.heat_source, "Bot did not wear and light actual cigarette")
	DIMA_ASSERT(isturf(gift_pack.loc) && length(gift_pack.contents) == cig_count - 1, "Gifted cigarette packet leftovers were not dropped")
	DIMA_ASSERT(!light.heat_source, "Bot left its lighter running")
	engineer.bot.forceMove(locate(center.x, center.y + 6, center.z))
	engineer.order = "standby"
	engineer.brain.in_combat = FALSE
	engineer.brain.current_target = null
	var/turf/repair_origin = get_turf(engineer.bot)
	var/obj/structure/barricade/metal/near_cade = allocate(/obj/structure/barricade/metal, get_step(repair_origin, EAST))
	near_cade.health = near_cade.maxhealth - 50
	var/list/tools = engineer.repair_supplies(near_cade, engineer.owned_items())
	DIMA_ASSERT(tools, "Technician has no real repair supplies")
	var/obj/item/tool/weldingtool/welder = tools["tool"]
	var/fuel_before = welder.get_fuel()
	engineer.repair_step()
	deadline = world.time + 15 SECONDS
	while(engineer.working && world.time < deadline)
		sleep(0.2 SECONDS)
	DIMA_ASSERT(!engineer.working && near_cade.health > near_cade.maxhealth - 50, "Technician failed actual barricade repair")
	DIMA_ASSERT(welder.get_fuel() <= fuel_before - 2, "Repair did not consume real welding fuel")
	DIMA_ASSERT(welder in engineer.owned_items(), "Technician lost its tool after repair")
	var/obj/structure/barricade/metal/far_cade = allocate(/obj/structure/barricade/metal, locate(repair_origin.x + 6, repair_origin.y, repair_origin.z))
	far_cade.health = far_cade.maxhealth - 50
	engineer.repair_target = null
	engineer.next_repair_scan = 0
	DIMA_ASSERT(!engineer.repair_available(), "Automatic repair exceeded five tiles")
	engineer.order = "repair"
	engineer.repair_center = repair_origin
	engineer.next_repair_scan = 0
	var/repair_found = engineer.repair_available()
	DIMA_ASSERT(repair_found && engineer.repair_target == far_cade, "Explicit repair failed: found=[repair_found], selected=[engineer.repair_target], distance=[get_dist(engineer.bot, far_cade)], visible=[far_cade in view(10, repair_origin)], supplies=[!!engineer.repair_supplies(far_cade, engineer.owned_items())], working=[engineer.working], combat=[engineer.brain.in_combat], enemy=[engineer.brain.current_target], busy=[engineer.bot.action_busy], rescue=[engineer.rescue_stage], order=[engineer.order]")
	engineer.brain.in_combat = TRUE
	DIMA_ASSERT(!engineer.repair_available(), "Technician repairs during combat")

#undef DIMA_ASSERT
#endif

#ifdef UNIT_TESTS
#define DIMA_CHECK(condition, message) if(!(condition)) { return Fail(message, __FILE__, __LINE__) }
/datum/unit_test/dima_actual_firing/proc/check_new_mechanics(datum/dima_bot/controller, mob/living/carbon/human/commander, turf/center)
	controller.clear_rescue()
	for(var/mob/living/carbon/human/patient in range(7, center))
		if(patient != controller.bot && patient != commander)
			qdel(patient)
	controller.bot.forceMove(center)
	commander.forceMove(get_step(center, WEST))
	controller.issue_order(commander, "hold")
	DIMA_CHECK(controller.ui_status(commander, GLOB.always_state) == UI_INTERACTIVE, "Owner cannot use order UI")
	var/list/data = controller.ui_data(commander)
	DIMA_CHECK(length(data["commands"]) >= 8, "Missing order buttons")
	var/datum/tgui/ui = new(commander, controller, "DimaBotOrders")
	allocated += ui
	DIMA_CHECK(controller.ui_act("order", list("order" = "follow"), ui, GLOB.always_state) && controller.order == "follow", "TGUI order action did not execute")
	controller.panel_user = commander
	DIMA_CHECK(controller.ui_act("close", list(), ui, GLOB.always_state), "TGUI Close action rejected")
	DIMA_CHECK(!controller.panel_user, "Close retained panel owner")
	var/obj/structure/closet/crate/cargo = allocate(/obj/structure/closet/crate, get_step(center, SOUTH))
	DIMA_CHECK(controller.issue_order(commander, "haul"), "Cargo order rejected")
	DIMA_CHECK(controller.set_logistics_target(commander, cargo, "haul"), "Cargo point rejected")
	controller.haul_step()
	DIMA_CHECK(controller.bot.pulling == cargo, "Cargo was not physically pulled")
	DIMA_CHECK(controller.drop_cargo() && !controller.bot.pulling, "Cargo drop did not release native pull")
	cargo.anchored = TRUE
	DIMA_CHECK(!controller.valid_cargo(cargo), "Anchored cargo accepted")
	qdel(cargo)
	controller.issue_order(commander, "follow")
	controller.navigation_position = get_turf(controller.bot)
	controller.navigation_goal = get_turf(commander)
	controller.navigation_generation = controller.order_generation
	controller.navigation_progress_time = world.time - 13 SECONDS
	controller.move_for_order(get_turf(commander))
	DIMA_CHECK(controller.order == "hold" && controller.orders_blocked, "Blocked route did not terminate order")
	controller.issue_order(commander, "follow")
	DIMA_CHECK(!controller.orders_blocked, "New order did not recover blocked state")
	var/list/threats = list()
	for(var/i in 1 to 7)
		var/mob/living/carbon/human/enemy = allocate(/mob/living/carbon/human, locate(center.x + 4, center.y + ((i % 3) - 1), center.z))
		enemy.faction = FACTION_XENOMORPH
		threats += enemy
	for(var/count in list(1, 3, 5))
		for(var/i in 1 to 7)
			var/mob/living/enemy = threats[i]
			enemy.invisibility = i > count ? 100 : 0
		controller.bot.forceMove(center)
		controller.issue_order(commander, "follow")
		controller.next_threat_scan = 0
		controller.tactical_step()
		DIMA_CHECK(count == 1 ? !controller.retreat_active && get_turf(controller.bot) == center : controller.retreat_active && controller.retreat_severity == (count == 5 ? 2 : 1), "Wrong retreat behavior at [count] visible enemies")
	for(var/mob/living/enemy in threats)
		enemy.invisibility = 0
	controller.bot.forceMove(center)
	controller.issue_order(commander, "hold")
	controller.next_threat_scan = 0
	controller.tactical_step()
	DIMA_CHECK(controller.order != "hold" && controller.retreat_active && controller.retreat_severity == 2, "Seven enemies did not override Stay with panic")
	DIMA_CHECK(get_dist(controller.bot, commander) <= 6, "Retreat exceeded commander leash")
	qdel(threats[7])
	controller.bot.forceMove(center)
	controller.issue_order(commander, "hold")
	controller.next_threat_scan = 0
	controller.tactical_step()
	DIMA_CHECK(controller.order == "hold" && get_turf(controller.bot) == center, "Six enemies cancelled strict Stay")
	for(var/mob/living/carbon/human/enemy in threats)
		if(!QDELETED(enemy))
			qdel(enemy)
	controller.issue_order(commander, "follow")
	controller.bot.forceMove(locate(center.x - 3, center.y, center.z))
	controller.retreat_active = TRUE
	controller.retreat_origin = center
	controller.last_threat_seen = world.time - 21 SECONDS
	controller.next_threat_scan = 0
	var/return_deadline = world.time + 8 SECONDS
	while(controller.retreat_active && world.time < return_deadline)
		controller.tactical_step()
		sleep(0.2 SECONDS)
	DIMA_CHECK(!controller.retreat_active && get_dist(controller.bot, center) <= 1, "Did not return after twenty seconds without enemies")
	controller.bot.forceMove(center)
	controller.next_threat_scan = 0
	controller.scan_visible_threats()
	controller.brain.lose_target()
	controller.brain.in_combat = FALSE
	var/obj/item/storage/box/packet = allocate(/obj/item/storage/box, get_step(center, SOUTH))
	var/magazine_path = controller.brain.primary_weapon.current_mag.type
	var/obj/item/ammo_magazine/spare = new magazine_path(packet)
	var/obj/item/ammo_magazine/marker = spare
	for(var/obj/item/ammo_magazine/old in controller.owned_items())
		qdel(old)
	controller.issue_order(commander, "resupply")
	DIMA_CHECK(controller.set_logistics_target(commander, packet, "resupply"), "Supply point rejected")
	controller.bot.resisting = FALSE
	controller.resupply_step()
	var/deadline = world.time + 5 SECONDS
	while(controller.working && world.time < deadline)
		sleep(0.2 SECONDS)
	DIMA_CHECK(marker in controller.owned_items(), "Resupply did not transfer actual magazine identity")
	DIMA_CHECK(!(marker in packet.contents), "Resupply duplicated source item")
	controller.issue_order(commander, "follow")
	var/mob/living/carbon/human/wounded = allocate(/mob/living/carbon/human, get_step(center, NORTH))
	wounded.faction = FACTION_MARINE
	wounded.apply_damage(30, BRUTE, "chest")
	wounded.set_resting(TRUE, TRUE)
	controller.bot.forceMove(center)
	var/obj/item/weapon/gun/pistol/m4a3/sidearm = new(controller.bot.back)
	DIMA_CHECK(controller.issue_order(commander, "carry_wounded"), "Wounded carry order rejected")
	DIMA_CHECK(controller.set_logistics_target(commander, wounded, "carry_wounded"), "Wounded point rejected")
	controller.bot.resisting = FALSE
	controller.wounded_carry_step()
	deadline = world.time + 12 SECONDS
	while(controller.working && world.time < deadline)
		sleep(0.2 SECONDS)
	DIMA_CHECK(controller.bot.pulling == wounded && controller.bot.grab_level == GRAB_CARRY, "Wounded was not carried on back: order=[controller.order], pulling=[controller.bot.pulling], level=[controller.bot.grab_level], working=[controller.working], reason=[controller.wait_reason]")
	DIMA_CHECK(controller.brain.primary_weapon == sidearm && controller.bot.is_holding(sidearm), "Carrier did not switch to actual pistol without dropping casualty")
	DIMA_CHECK(controller.drop_wounded() && !controller.bot.pulling, "Wounded drop retained carry")
	qdel(wounded)
	var/obj/item/storage/backpack/marine/full_pack = allocate(/obj/item/storage/backpack/marine, center)
	var/obj/item/stack/sheet/metal/material = new(full_pack)
	material.amount = 7
	var/list/record = GLOB.dima_bot_registry.item_record(full_pack)
	var/obj/item/storage/copy = GLOB.dima_bot_registry.restore_item(record, center, controller.bot)
	allocated += copy
	DIMA_CHECK(copy && length(copy.contents) == length(full_pack.contents), "Template duplicated/omitted backpack contents")
	var/obj/item/stack/sheet/metal/restored_material = locate() in copy.contents
	DIMA_CHECK(restored_material?.amount == 7, "Template lost stack quantity")
	var/obj/item/weapon/gun/source_gun = controller.brain.primary_weapon
	var/list/gun_record = GLOB.dima_bot_registry.item_record(source_gun)
	var/obj/item/weapon/gun/copy_gun = GLOB.dima_bot_registry.restore_item(gun_record, center, controller.bot)
	allocated += copy_gun
	DIMA_CHECK(copy_gun?.current_mag?.type == source_gun.current_mag.type && copy_gun.current_mag.current_rounds == source_gun.current_mag.current_rounds, "Gun template lost magazine identity/round count")
	for(var/slot in source_gun.attachments)
		var/obj/item/attachable/source_attachment = source_gun.attachments[slot]
		var/obj/item/attachable/copy_attachment = copy_gun.attachments[slot]
		DIMA_CHECK(source_attachment?.type == copy_attachment?.type, "Gun template lost attachment")
	var/uniform_path = controller.bot.w_uniform.type
	var/obj/item/clothing/uniform = allocate(uniform_path, center)
	var/obj/item/clothing/accessory/storage/webbing/webbing = new(center)
	uniform.attach_accessory(controller.bot, webbing, TRUE)
	DIMA_CHECK(webbing in uniform.accessories, "Test uniform cannot accept webbing")
	var/obj/item/tool/wirecutters/tool = new(webbing.hold)
	var/list/uniform_record = GLOB.dima_bot_registry.item_record(uniform)
	var/obj/item/clothing/uniform_copy = GLOB.dima_bot_registry.restore_item(uniform_record, center, controller.bot)
	allocated += uniform_copy
	var/obj/item/clothing/accessory/storage/webbing/webbing_copy = locate() in uniform_copy.accessories
	DIMA_CHECK(webbing_copy && length(webbing_copy.hold.contents) == 1 && (locate(tool.type) in webbing_copy.hold.contents), "Uniform template lost or duplicated webbing contents")
	var/list/previous_loadouts = GLOB.dima_bot_registry.saved_loadouts.Copy()
	GLOB.dima_bot_registry.saved_loadouts["__runtime_verification__"] = list(WEAR_BACK = record)
	GLOB.dima_bot_registry.save_equipment_templates()
	GLOB.dima_bot_registry.saved_loadouts = list()
	GLOB.dima_bot_registry.load_equipment_templates()
	var/persisted = islist(GLOB.dima_bot_registry.saved_loadouts["__runtime_verification__"])
	GLOB.dima_bot_registry.saved_loadouts = previous_loadouts
	GLOB.dima_bot_registry.save_equipment_templates()
	DIMA_CHECK(persisted, "Custom equipment did not persist across reload")
	var/datum/dima_bot/engineer = GLOB.dima_bot_registry.spawn_bot(locate(center.x, center.y + 5, center.z), "technician")
	DIMA_CHECK(engineer, "Engineer factory failed")
	allocated += engineer.bot
	GLOB.human_ai_brains -= engineer.brain
	commander.forceMove(get_step(engineer.bot, WEST))
	DIMA_CHECK(engineer.claim(commander), "Engineer claim failed")
	engineer.issue_order(commander, "reinforce")
	var/obj/structure/barricade/metal/cade = allocate(/obj/structure/barricade/metal, get_step(engineer.bot, EAST))
	var/obj/item/stack/barbed_wire/wire = new(engineer.bot.back)
	wire.amount = 2
	engineer.begin_position_defense()
	engineer.bot.resisting = FALSE
	engineer.position_defense_step()
	deadline = world.time + 8 SECONDS
	while(engineer.working && world.time < deadline)
		sleep(0.2 SECONDS)
	DIMA_CHECK(cade.is_wired && wire.amount == 1, "Reinforcement failed real wire consumption")
	var/obj/item/defenses/handheld/sentry/sentry = locate() in engineer.owned_items()
	if(!sentry)
		sentry = new(engineer.bot.back)
	var/obj/structure/machinery/defenses/real_turret = sentry.TR
	engineer.defense_phase = "sentry"
	engineer.position_defense_step()
	deadline = world.time + 10 SECONDS
	while((!real_turret.placed || engineer.working) && world.time < deadline)
		engineer.position_defense_step()
		sleep(0.2 SECONDS)
	DIMA_CHECK(real_turret.placed && sentry.loc == real_turret && real_turret.dir == NORTH, "Engineer failed real sentry deployment/default north")
	allocated += real_turret
	var/mob/living/carbon/human/observed_enemy = allocate(/mob/living/carbon/human, get_step(real_turret, EAST))
	observed_enemy.faction = FACTION_XENOMORPH
	engineer.brain.set_target(observed_enemy)
	engineer.remember_visible_hostile()
	DIMA_CHECK(engineer.last_hostile_turf == get_turf(observed_enemy) && engineer.defense_facing(get_turf(real_turret)) == EAST, "Sentry facing did not remember visible enemy direction")
	qdel(observed_enemy)
	engineer.brain.lose_target()
	real_turret.power_off()
	commander.forceMove(get_step(center, WEST))
	controller.bot.forceMove(center)
	controller.issue_order(commander, "follow")
	var/obj/flamer_fire/fire = allocate(/obj/flamer_fire, get_step(center, EAST))
	DIMA_CHECK(controller.fire_at(get_turf(fire)), "Flame was not identified")
	DIMA_CHECK(!controller.bot.Move(get_turf(fire), EAST) && get_turf(controller.bot) == center, "Bot entered burning tile")
	controller.brain.ai_move_delay = 0
	controller.safe_fire_route(locate(center.x + 2, center.y, center.z))
	DIMA_CHECK(get_turf(controller.bot) != get_turf(fire), "Fire detour entered hazard")
	controller.bot.forceMove(get_turf(fire))
	controller.brain.ai_move_delay = 0
	var/datum/ai_action/dima_escape_fire/escape = new(controller.brain)
	escape.trigger_action()
	qdel(escape)
	DIMA_CHECK(get_turf(controller.bot) != get_turf(fire), "Bot did not escape existing fire")
	qdel(fire)
	controller.bot.forceMove(center)
	controller.issue_order(commander, "follow")
	controller.brain.in_combat = FALSE
	controller.clear_rescue()
	var/obj/item/attachable/attached_gun/grenade/underbarrel = controller.launcher()
	if(!underbarrel)
		underbarrel = new /obj/item/attachable/attached_gun/grenade(center)
		underbarrel.Attach(controller.brain.primary_weapon)
	for(var/obj/item/explosive/grenade/old_grenade in underbarrel.contents.Copy())
		qdel(old_grenade)
	underbarrel.current_rounds = 0
	underbarrel.in_chamber = null
	underbarrel.loaded_grenades = list()
	var/obj/item/explosive/grenade/high_explosive/round = new(controller.bot.back)
	round.antigrief_protection = FALSE
	DIMA_CHECK(controller.compatible_grenade(round), "Compatible inactive grenade rejected")
	round.active = TRUE
	DIMA_CHECK(!controller.compatible_grenade(round), "Active grenade accepted for pickup/reload")
	round.active = FALSE
	controller.bot.resisting = FALSE
	controller.launcher_step()
	deadline = world.time + 5 SECONDS
	while(controller.working && world.time < deadline)
		sleep(0.2 SECONDS)
	DIMA_CHECK(round.loc == underbarrel && (underbarrel.current_rounds || underbarrel.in_chamber), "Automatic launcher reload lost actual round")
	threats = list()
	for(var/i in 1 to 6)
		var/mob/living/carbon/human/enemy = allocate(/mob/living/carbon/human, locate(center.x + 6, center.y + ((i % 3) - 1), center.z))
		enemy.faction = FACTION_XENOMORPH
		threats += enemy
	controller.next_threat_scan = 0
	DIMA_CHECK(controller.safe_launcher_target(), "Six hostile cluster had no safe grenade target")
	var/mob/living/carbon/human/friend = allocate(/mob/living/carbon/human, locate(center.x + 5, center.y, center.z))
	friend.faction = FACTION_MARINE
	DIMA_CHECK(!controller.safe_launcher_target(), "Launcher allowed nearby ally in blast area")
	qdel(friend)
	var/obj/item/weapon/gun/rifle = controller.brain.primary_weapon
	controller.brain.unholster_primary()
	controller.brain.ensure_primary_hand(rifle)
	controller.brain.gun_data.before_fire(rifle, controller.bot, controller.brain)
	sleep(2 SECONDS)
	controller.launcher_step()
	DIMA_CHECK(round.active && round.loc != underbarrel && !underbarrel.in_chamber && underbarrel.current_rounds == 0, "Launcher never fired/consumed actual grenade")
	qdel(round)
	controller.next_launcher_shot = 0
	qdel(threats[6])
	controller.next_threat_scan = 0
	DIMA_CHECK(!controller.safe_launcher_target(), "Launcher fired at only five enemies")
	for(var/mob/living/carbon/human/enemy in threats)
		if(!QDELETED(enemy))
			qdel(enemy)
	qdel(round)
	var/obj/item/card/id/original_id = controller.bot.get_idcard()
	var/list/kit = GLOB.dima_bot_registry.snapshot_equipment(controller)
	DIMA_CHECK(kit, "Full live kit could not be captured")
	var/list/old_templates = GLOB.dima_bot_registry.saved_loadouts.Copy()
	GLOB.dima_bot_registry.saved_loadouts["__apply_verification__"] = kit
	var/applied = controller.apply_equipment_template("custom", "__apply_verification__")
	GLOB.dima_bot_registry.saved_loadouts = old_templates
	DIMA_CHECK(applied && controller.bot.get_idcard() == original_id && controller.bot.faction == FACTION_MARINE && controller.role == "rifleman" && controller.commander == commander && controller.brain.primary_weapon, "Full custom kit failed or changed identity/authority")
	var/datum/equipment_preset/private_preset = GLOB.gear_path_presets_list[/datum/equipment_preset/uscm/private_equipped]
	DIMA_CHECK(controller.apply_equipment_template("preset", private_preset.name) && controller.bot.get_idcard() == original_id && controller.bot.faction == FACTION_MARINE, "Built-in gear preset failed or replaced role ID")
	return TRUE
#undef DIMA_CHECK
#endif

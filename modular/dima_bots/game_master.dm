/datum/game_master
	var/selected_dima_bot_role = "rifleman"
	var/dima_equipment_kind
	var/dima_equipment_name
	var/dima_save_name

/datum/game_master/proc/dima_bot_ui_data(list/data)
	data["dima_bot_role"] = selected_dima_bot_role
	data["dima_bot_click_spawn"] = current_click_intercept_action == "dima_bot_spawn"
	data["dima_equipment_kind"] = dima_equipment_kind
	data["dima_equipment_name"] = dima_equipment_name
	data["dima_bot_count"] = length(GLOB.dima_bots)

/datum/game_master/proc/dima_bot_ui_action(action, list/params, mob/user)
	if(!(action in list("select_dima_bot", "place_dima_bot", "dima_choose_preset", "dima_choose_custom", "dima_save_custom", "dima_delete_custom", "dima_default_equipment")))
		return FALSE
	if(user?.client != game_master_client || !check_rights_for(user.client, R_ADMIN))
		return TRUE
	if(action == "dima_default_equipment")
		dima_equipment_kind = null
		dima_equipment_name = null
		return TRUE
	if(action == "dima_choose_preset" || action == "dima_choose_custom")
		var/list/options = action == "dima_choose_preset" ? GLOB.gear_name_presets_list : GLOB.dima_bot_registry.saved_loadouts
		var/choice = tgui_input_list(user, "Выберите комплект для следующих ботов.", "Снаряжение бота", options)
		if(choice && user?.client == game_master_client && check_rights_for(user.client, R_ADMIN) && (choice in options))
			dima_equipment_kind = action == "dima_choose_preset" ? "preset" : "custom"
			dima_equipment_name = choice
		return TRUE
	if(action == "dima_save_custom")
		var/name = tgui_input_text(user, "Название сохраняемого комплекта. Затем нажмите на своего бота.", "Сохранить комплект", max_length = 64)
		if(length(name) && user?.client == game_master_client && check_rights_for(user.client, R_ADMIN))
			dima_save_name = name
			reset_click_overrides()
			current_click_intercept_action = "dima_save_equipment"
		return TRUE
	if(action == "dima_delete_custom")
		var/name = tgui_input_list(user, "Удалить сохранённый комплект", "Снаряжение бота", GLOB.dima_bot_registry.saved_loadouts)
		if(name && user?.client == game_master_client && check_rights_for(user.client, R_ADMIN))
			GLOB.dima_bot_registry.saved_loadouts -= name
			GLOB.dima_bot_registry.save_equipment_templates()
		return TRUE
	if(action == "select_dima_bot")
		if(params["role"] in list("rifleman", "medic", "technician"))
			selected_dima_bot_role = params["role"]
	else
		if(current_click_intercept_action == "dima_bot_spawn")
			current_click_intercept_action = null
		else
			reset_click_overrides()
			current_click_intercept_action = "dima_bot_spawn"
	return TRUE

/datum/game_master/proc/dima_bot_click(mob/user, params, atom/object)
	if(istype(object, /atom/movable/screen))
		return FALSE
	if(!(current_click_intercept_action in list("dima_bot_spawn", "dima_save_equipment")))
		return FALSE
	if(user?.client != game_master_client || !check_rights_for(user.client, R_ADMIN))
		return TRUE
	var/list/modifiers = params2list(params)
	if(LAZYACCESS(modifiers, RIGHT_CLICK) || LAZYACCESS(modifiers, MIDDLE_CLICK))
		current_click_intercept_action = null
		return TRUE
	if(current_click_intercept_action == "dima_save_equipment")
		if(!ishuman(object))
			return TRUE
		var/mob/living/carbon/human/human = object
		var/datum/dima_bot/source_bot = human.get_ai_brain()?.dima_controller
		if(!source_bot || source_bot.working || length(GLOB.dima_bot_registry.saved_loadouts) >= 100)
			return TRUE
		var/list/record = GLOB.dima_bot_registry.snapshot_equipment(source_bot)
		if(record)
			GLOB.dima_bot_registry.saved_loadouts[dima_save_name] = record
			GLOB.dima_bot_registry.save_equipment_templates()
			to_chat(user, SPAN_NOTICE("Комплект сохранён между раундами."))
		else
			to_chat(user, SPAN_WARNING("Комплект не сохранён: уберите захват, активные гранаты или лишние предметы."))
		current_click_intercept_action = null
		return TRUE
	var/datum/dima_bot/controller = GLOB.dima_bot_registry?.spawn_bot(get_turf(object), selected_dima_bot_role)
	if(controller)
		if(dima_equipment_kind && dima_equipment_name)
			controller.apply_equipment_template(dima_equipment_kind, dima_equipment_name)
		current_click_intercept_action = null
		log_admin("[key_name(user)] spawned Dima Bot [selected_dima_bot_role] at [AREACOORD(controller.bot)].")
	else
		to_chat(user, SPAN_WARNING("Для бота нужен свободный проходимый тайл после начала раунда."))
	return TRUE

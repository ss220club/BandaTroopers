/datum/game_master
	var/selected_dima_bot_role = "rifleman"

/datum/game_master/proc/dima_bot_ui_data(list/data)
	data["dima_bot_role"] = selected_dima_bot_role
	data["dima_bot_click_spawn"] = current_click_intercept_action == "dima_bot_spawn"
	data["dima_bot_count"] = length(GLOB.dima_bots)

/datum/game_master/proc/dima_bot_ui_action(action, list/params, mob/user)
	if(!(action in list("select_dima_bot", "place_dima_bot")))
		return FALSE
	if(user?.client != game_master_client || !check_rights_for(user.client, R_ADMIN))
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
	if(current_click_intercept_action != "dima_bot_spawn")
		return FALSE
	if(user?.client != game_master_client || !check_rights_for(user.client, R_ADMIN))
		return TRUE
	var/list/modifiers = params2list(params)
	if(LAZYACCESS(modifiers, RIGHT_CLICK) || LAZYACCESS(modifiers, MIDDLE_CLICK))
		current_click_intercept_action = null
		return TRUE
	var/datum/dima_bot/controller = GLOB.dima_bot_registry?.spawn_bot(get_turf(object), selected_dima_bot_role)
	if(controller)
		log_admin("[key_name(user)] spawned Dima Bot [selected_dima_bot_role] at [AREACOORD(controller.bot)].")
	else
		to_chat(user, SPAN_WARNING("Для бота нужен свободный проходимый тайл после начала раунда."))
	return TRUE

/datum/component/dima_bot_controls
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/mob/living/carbon/human/player
	var/datum/dima_bot/selected

/datum/component/dima_bot_controls/Initialize()
	player = parent
	if(!istype(player))
		return COMPONENT_INCOMPATIBLE

/datum/component/dima_bot_controls/RegisterWithParent()
	..()
	RegisterSignal(parent, COMSIG_MOB_TRY_POINT, PROC_REF(on_point))

/datum/component/dima_bot_controls/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_MOB_TRY_POINT)
	if(selected?.panel_user == player)
		selected.close_panel()
	selected = null
	pending_transfer = null
	player = null
	return ..()

/datum/component/dima_bot_controls/proc/on_point(datum/source, atom/target)
	SIGNAL_HANDLER
	if(!player.client)
		return
	if(pending_transfer)
		var/datum/dima_bot/transferring = pending_transfer
		pending_transfer = null
		if(world.time <= transfer_expires && ishuman(target) && target:client && !QDELETED(transferring) && transferring.transfer_to(player, target))
			return
		to_chat(player, SPAN_WARNING("Передача отменена: нужен видимый игрок с Leadership 1; приказ должен отдавать текущий командир."))
		return
	var/datum/dima_bot/controller
	if(ishuman(target))
		var/mob/living/carbon/human/human_target = target
		var/datum/human_ai_brain/target_brain = human_target.get_ai_brain()
		controller = target_brain?.dima_controller
	if(!controller)
		selected?.close_panel()
		selected = null
		return
	if(!controller.claim(player))
		to_chat(player, SPAN_WARNING("Нужны Leadership 1 и видимость. Перехватить занятого бота может только игрок с более высоким Leadership."))
		return
	select_bot(controller)

/client/verb/dima_bot_orders()
	set name = "Dima-Bot-Orders"
	set hidden = TRUE
	if(ishuman(mob))
		var/datum/component/dima_bot_controls/controls = mob.GetComponent(/datum/component/dima_bot_controls)
		if(controls?.selected && !QDELETED(controls.selected))
			controls.selected.open_panel(mob)
			return
	// Without a selected bot, preserve whatever the player normally binds to Y.
	keyDown("Y")
	keyUp("Y")

/datum/dima_bot/proc/open_panel(mob/living/carbon/human/player)
	if(player != commander || !can_take_command(player) || !player.client)
		to_chat(player, SPAN_WARNING("Бот должен видеть командира с Leadership 1."))
		return
	close_panel()
	panel_user = player
	var/list/commands = list("follow" = "Пошли за мной", "hold" = "Стой тут", "guard" = "Охраняй эту территорию", "share_ammo" = "Поделись боеприпасами")
	if(role == "medic")
		commands["heal"] = "Подлатай меня"
	if(role == "technician")
		commands["build"] = "Построй кады"
		commands["repair"] = "Почини баррикады"
	commands["transfer"] = "Отправить в подчинение"
	commands["close"] = "Закрыть"
	var/row = 3
	for(var/command in commands)
		var/atom/movable/screen/dima_bot_order/button = new
		button.controller = src
		button.command = command
		button.name = commands[command]
		button.screen_loc = "CENTER-3,CENTER[row >= 0 ? "+" : ""][row]"
		button.maptext = "<div style='text-align:center;padding-top:7px;font-size:13px;font-weight:bold;color:white'>[commands[command]]</div>"
		panel_buttons += button
		player.client.screen += button
		row--

/datum/dima_bot/proc/close_panel()
	for(var/atom/movable/screen/dima_bot_order/button in panel_buttons)
		if(panel_user?.client)
			panel_user.client.screen -= button
		qdel(button)
	panel_buttons.Cut()
	panel_user = null

/atom/movable/screen/dima_bot_order
	layer = ABOVE_HUD_LAYER
	plane = ABOVE_HUD_PLANE
	alpha = 195
	mouse_opacity = 2
	maptext_width = 224
	maptext_height = 32
	var/datum/dima_bot/controller
	var/command

/atom/movable/screen/dima_bot_order/Initialize(mapload)
	. = ..()
	var/icon/background = icon('icons/effects/alphacolors.dmi', "green")
	background.Scale(224, 32)
	background.Blend("#183020", ICON_MULTIPLY)
	icon = background

/atom/movable/screen/dima_bot_order/Click(location, control, params)
	if(!controller || QDELETED(controller) || usr != controller.panel_user)
		return
	if(command == "close")
		controller.close_panel()
	else
		controller.issue_order(usr, command)

/atom/movable/screen/dima_bot_order/Destroy()
	controller = null
	return ..()

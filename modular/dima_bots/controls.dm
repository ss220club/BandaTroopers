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
	pending_logistics = null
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
	if(logistics_point(target))
		return
	select_pointed_bot(target)

/datum/component/dima_bot_controls/proc/select_pointed_bot(atom/target)
	var/datum/dima_bot/controller
	if(ishuman(target))
		var/mob/living/carbon/human/human_target = target
		var/datum/human_ai_brain/target_brain = human_target.get_ai_brain()
		controller = target_brain?.dima_controller
	if(!controller)
		return
	if((controller.commander == player && !controller.can_take_command(player)) || (controller.commander != player && !controller.claim(player)))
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

/datum/dima_bot/proc/order_menu_entries()
	var/list/commands = list(list("id" = "follow", "label" = "Пошли за мной"), list("id" = "hold", "label" = "Стой тут"), list("id" = "guard", "label" = "Охраняй территорию"), list("id" = "share_ammo", "label" = "Поделись боеприпасами"), list("id" = "resupply", "label" = "Пополни припасы"), list("id" = "haul", "label" = "Перенеси ящик"), list("id" = "status", "label" = "Как ты?"))
	commands += list(list("id" = "carry_wounded", "label" = "Возьми раненого"))
	if(carried_wounded && bot.pulling == carried_wounded && bot.grab_level == GRAB_CARRY)
		commands += list(list("id" = "drop_wounded", "label" = "Положи раненого"))
	if(role == "medic")
		commands += list(list("id" = "heal", "label" = "Подлатай меня"))
	if(role == "technician")
		commands += list(list("id" = "build", "label" = "Построй баррикады"), list("id" = "repair", "label" = "Почини баррикады"), list("id" = "reinforce", "label" = "Укрепи позицию и поставь турель"))
	if(haul_target && bot.pulling == haul_target)
		commands += list(list("id" = "drop_cargo", "label" = "Поставить ящик"))
	commands += list(list("id" = "transfer", "label" = "Отправить в подчинение"))
	return commands

/datum/dima_bot/proc/open_panel(mob/living/carbon/human/player)
	if(player != commander || !can_take_command(player) || !player.client)
		to_chat(player, SPAN_WARNING("Бот должен видеть командира с Leadership 1."))
		return
	panel_user = player
	tgui_interact(player)

/datum/dima_bot/proc/close_panel()
	SStgui.close_uis(src)
	panel_user = null

/datum/dima_bot/ui_state(mob/user)
	return GLOB.always_state

/datum/dima_bot/ui_status(mob/user, datum/ui_state/state)
	return user == commander && ishuman(user) && can_take_command(user) ? UI_INTERACTIVE : UI_CLOSE

/datum/dima_bot/tgui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "DimaBotOrders", "Приказы боту")
		ui.open()

/datum/dima_bot/ui_data(mob/user)
	return list("bot_name" = bot?.real_name, "commands" = order_menu_entries())

/datum/dima_bot/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/mob/living/carbon/human/player = ui.user
	if(player != commander)
		return FALSE
	if(action == "close")
		close_panel()
		return TRUE
	if(action == "order")
		return issue_order(player, params["order"])
	return FALSE

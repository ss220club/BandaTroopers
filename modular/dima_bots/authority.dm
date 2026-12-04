/datum/dima_bot/proc/leadership_level(mob/living/carbon/human/player)
	return player?.skills?.get_skill_level(SKILL_LEADERSHIP) || 0

/datum/dima_bot/proc/can_claim(mob/living/carbon/human/player)
	if(!can_take_command(player))
		return FALSE
	return !commander || commander == player || leadership_level(player) > leadership_level(commander)

/datum/dima_bot/proc/request_transfer(mob/living/carbon/human/player)
	if(player != commander || !can_take_command(player))
		return FALSE
	var/datum/component/dima_bot_controls/controls = player.AddComponent(/datum/component/dima_bot_controls)
	close_panel()
	controls.pending_transfer = src
	controls.transfer_expires = world.time + 30 SECONDS
	to_chat(player, SPAN_NOTICE("Укажите на нового командира в течение 30 секунд. Бот должен видеть вас обоих; новому командиру нужен Leadership 1."))
	return TRUE

/datum/dima_bot/proc/transfer_to(mob/living/carbon/human/player, mob/living/carbon/human/new_commander)
	if(player != commander || !can_take_command(player) || !can_take_command(new_commander) || player == new_commander)
		return FALSE
	if(!claim(new_commander, delegated = TRUE, announce = FALSE))
		return FALSE
	var/datum/component/dima_bot_controls/controls = new_commander.AddComponent(/datum/component/dima_bot_controls)
	controls.select_bot(src)
	say_bank("transfer")
	return TRUE

/datum/component/dima_bot_controls
	var/datum/dima_bot/pending_transfer
	var/transfer_expires = 0

/datum/component/dima_bot_controls/proc/select_bot(datum/dima_bot/controller)
	selected?.close_panel()
	pending_transfer = null
	selected = controller
	if(player.client)
		winset(player.client, "dima-bot-orders-y", "parent=default;name=Y;command=Dima-Bot-Orders")
	to_chat(player, SPAN_NOTICE("Y — приказы боту. Укажите в другое место, чтобы снять выбор."))

/datum/dima_bot/proc/report_status()
	var/spares = spare_magazine_count()
	var/full_spares = 0
	for(var/obj/item/ammo_magazine/magazine in owned_items())
		if(compatible_magazine(magazine) && magazine.current_rounds >= magazine.max_rounds)
			full_spares++
	var/injured = bot.getBruteLoss() + bot.getFireLoss() + bot.getToxLoss() + bot.getOxyLoss() > 0 || bot.is_bleeding() || bot.has_broken_limbs()
	if(bot.health < bot.maxHealth * 0.5 || bot.getOxyLoss() > 25)
		say_bank("status_critical")
	else if(injured)
		say_bank("status_wounded")
	else if(full_spares >= 3 && brain.primary_weapon?.current_mag?.current_rounds > 0)
		say_bank("status_ready")
	else
		bot.say("Без ранений, сэр. Запасных магазинов: [spares].")
	if(spares < 2 || !brain.primary_weapon?.current_mag?.current_rounds)
		say_bank("status_low_ammo")
	var/list/names = list("hold" = "стою на месте", "standby" = "ожидаю командира", "follow" = "следую за вами", "guard" = "охраняю территорию", "heal" = "оказываю помощь", "build" = "строю оборону", "reinforce" = "укрепляю позицию", "repair" = "ремонтирую баррикады", "resupply" = "пополняю боеприпасы", "haul" = "переношу ящик")
	var/current_order = names[order] || order
	var/reason = wait_reason
	if(working)
		reason = "Сейчас занят действием."
	else if(order == "haul" && !haul_target)
		reason = "Жду, пока вы укажете ящик."
	else if(!reason && order == "hold")
		reason = "Жду нового приказа."
	bot.say("Текущий приказ: [current_order].[reason ? " [reason]" : ""]")
	return TRUE

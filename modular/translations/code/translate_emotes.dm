/proc/ru_emote_name(emote_name)
	return GLOB.ru_emote_names[lowertext(UNLINT(emote_name))] || emote_name

/proc/ru_emote_message(emote_message)
	return GLOB.ru_emote_messages[emote_message] || emote_message

/datum/emote
	var/name

/// Display metadata only: keys and saved keybindings remain unchanged.
/proc/ru_emote_display_name(datum/emote/emote)
	var/source_name = initial(emote.name) || initial(emote.key)
	var/translated_name = ru_emote_name(source_name)
	if(translated_name == source_name && initial(emote.say_message))
		return ru_emote_message(initial(emote.say_message))
	return translated_name

/datum/emote/proc/update_to_ru()
	name = ru_emote_display_name(src)
	message = ru_emote_message(message)
	message_param = ru_emote_message(message_param)
	say_message = ru_emote_message(say_message)
	alt_message = ru_emote_message(alt_message)
	if((emote_type & EMOTE_AUDIBLE) && !alt_message)
		alt_message = message || "что-то произносит"

/datum/keybinding/emote
	var/datum/emote/faketype

/datum/keybinding/emote/link_to_emote(datum/emote/faketype)
	. = ..()
	src.faketype = faketype

/datum/keybinding/emote/proc/update_to_ru()
	full_name = capitalize(ru_emote_display_name(faketype))
	description = "Выполнить эмоцию «[full_name]» (*[emote_key])."

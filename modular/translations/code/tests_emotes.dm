#ifdef UNIT_TESTS
#define RU_EMOTE_ASSERT(condition, message) if(!(condition)) { return Fail(message, __FILE__, __LINE__) }
#define RU_EMOTE_EQUAL(left, right, message) if((left) != (right)) { return Fail(message, __FILE__, __LINE__) }
/datum/unit_test/russian_emotes
#ifdef EMOTE_TRANSLATION_TESTS
	focus = TRUE
#endif

/datum/unit_test/russian_emotes/Run()
	var/regex/cyrillic = regex("\[А-Яа-яЁё]")
	var/list/seen = list()
	for(var/key in GLOB.emote_list)
		for(var/datum/emote/emote in GLOB.emote_list[key])
			if(emote in seen)
				continue
			seen += emote
			RU_EMOTE_ASSERT(cyrillic.Find(emote.name), "Untranslated emote label: [emote.type] / [emote.name]")
			for(var/field in list("message", "message_param", "alt_message", "say_message"))
				var/text = emote.vars[field]
				if(length(text))
					RU_EMOTE_ASSERT(cyrillic.Find(text), "Untranslated [field]: [emote.type] / [text]")
	for(var/category in GLOB.ui_data_keybindings)
		for(var/list/binding as anything in GLOB.ui_data_keybindings[category])
			var/datum/keybinding/emote/kb = GLOB.keybindings_by_name[binding["name"]]
			if(!istype(kb))
				continue
			RU_EMOTE_EQUAL(kb.name, initial(kb.faketype.key), "Saved keybinding ID changed")
			RU_EMOTE_EQUAL(kb.emote_key, initial(kb.faketype.key), "Emote command changed")
			RU_EMOTE_ASSERT(cyrillic.Find(binding["full_name"]), "Edit Hotkeys cache still contains English: [kb.name]")
			RU_EMOTE_EQUAL(binding["full_name"], kb.full_name, "Edit Hotkeys cache is stale")
	var/mob/living/carbon/human/emote_translation_test/user = allocate(/mob/living/carbon/human/emote_translation_test)
	RU_EMOTE_ASSERT(user.emote("bow", message = "Цель"), "Targeted emote did not execute")
	RU_EMOTE_ASSERT(findtext(user.last_emote, "кланяется Цель."), "Targeted emote output is not translated: [user.last_emote]")
	var/datum/emote/custom/custom = locate() in GLOB.emote_list["me"]
	var/old_message = custom.message
	RU_EMOTE_ASSERT(user.emote("me", message = "blinks."), "Custom emote did not execute")
	var/custom_output = user.last_emote
	custom.message = old_message
	RU_EMOTE_ASSERT(findtext(custom_output, "blinks."), "Player-written emote text was translated")
	var/datum/emote/living/carbon/human/synthetic/working_joe/greeting/hello/hello = locate() in GLOB.emote_list["hello"]
	RU_EMOTE_EQUAL(hello.say_message, "Привет.", "Synthetic speech is not translated")
	world.log << "Russian emote labels/messages, cached hotkeys, target output and custom preservation PASS ([length(seen)] emotes)"

/mob/living/carbon/human/emote_translation_test
	var/last_emote

/mob/living/carbon/human/emote_translation_test/visible_message(message, self_message, blind_message, max_distance, message_flags = CHAT_TYPE_OTHER)
	last_emote = message
#undef RU_EMOTE_ASSERT
#undef RU_EMOTE_EQUAL
#endif

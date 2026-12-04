#ifdef UNIT_TESTS
/datum/unit_test/upp_camouflage
#ifdef UPP_CAMOUFLAGE_TESTS
	focus = TRUE
#endif

/datum/unit_test/upp_camouflage/Run()
	var/datum/map_config/ground = SSmapping.configs[GROUND_MAP]
	var/old_style = ground.camouflage_type
	var/list/source_types = list(/obj/item/clothing/head/helmet/upp, /obj/item/clothing/head/helmet/upp/alt, /obj/item/clothing/head/uppcap, /obj/item/clothing/suit/marine/faction/UPP, /obj/item/clothing/suit/marine/faction/UPP/light, /obj/item/clothing/suit/marine/faction/UPP/para, /obj/item/clothing/suit/marine/smartgunner/upp, /obj/item/clothing/suit/marine/faction/UPP/jacket, /obj/item/clothing/suit/marine/faction/UPP/jacket/mp, /obj/item/clothing/under/marine/veteran/UPP, /obj/item/clothing/accessory/upppads, /obj/item/clothing/accessory/upppads/legs, /obj/item/clothing/accessory/upppads/crotch)
	var/mob/living/carbon/human/wearer = allocate(/mob/living/carbon/human)
	var/list/protected_types = list(/obj/item/clothing/under/marine/veteran/UPP/service, /obj/item/clothing/under/marine/veteran/UPP/naval, /obj/item/clothing/under/marine/veteran/UPP/boiler, /obj/item/clothing/under/marine/veteran/upp/army/alt, /obj/item/clothing/head/helmet/upp/marinepilot, /obj/item/clothing/head/uppcap/civi)
	for(var/style in list("snow", "desert", "jungle", "classic", "urban", ""))
		ground.camouflage_type = style
		for(var/item_type in source_types)
			var/obj/item/item = allocate(item_type)
			var/base_state = initial(item.icon_state)
			var/prefix = style == "snow" ? "s_" : style == "desert" ? "d_" : (style == "jungle" || style == "classic") ? "j_" : ""
			if(prefix == "j_" && (base_state == "upp_coat" || base_state == "upp_coat_mp"))
				prefix = ""
			if(item.icon_state != "[prefix][base_state]" || !(item.icon_state in icon_states(item.icon)))
				TEST_FAIL("[item_type] [style]: incorrect or missing inventory state [item.icon_state]")
			for(var/sex in list(MALE, FEMALE))
				wearer.gender = sex
				for(var/slot in list(WEAR_HEAD, WEAR_BODY, WEAR_JACKET))
					if(!LAZYACCESS(item.item_icons, slot))
						continue
					var/image/worn = item.get_mob_overlay(wearer, slot)
					if(!(worn.icon_state in icon_states(worn.icon)))
						TEST_FAIL("[item_type] [style]: missing worn state [worn.icon_state]")
			if(istype(item, /obj/item/clothing/under/marine/veteran/UPP))
				for(var/suffix in list("", "_d", "_df", "_dj"))
					if(!("[item.icon_state][suffix]" in icon_states(item.item_icons[WEAR_BODY])))
						TEST_FAIL("[style]: missing uniform variant [item.icon_state][suffix]")
			if(istype(item, /obj/item/clothing/accessory/upppads))
				if(!(item.item_state in icon_states('icons/mob/humans/onmob/ties.dmi')))
					TEST_FAIL("[item_type] [style]: missing worn armor plate art")
			if(istype(item, /obj/item/clothing/suit))
				var/obj/item/clothing/suit/armor = item
				for(var/obj/item/clothing/accessory/upppads/plate in armor.accessories)
					if(prefix && copytext(plate.icon_state, 1, 3) != prefix)
						TEST_FAIL("[item_type] [style]: armor attachment does not match camouflage")
			item.update_icon()
			if(item.icon_state != "[prefix][base_state]")
				TEST_FAIL("[item_type] [style]: update_icon discarded camouflage")
		for(var/protected_type in protected_types)
			var/obj/item/protected_item = allocate(protected_type)
			if(protected_item.icon != initial(protected_item.icon) || protected_item.icon_state != initial(protected_item.icon_state))
				TEST_FAIL("[protected_type] changed its specialized art in [style]")
	ground.camouflage_type = old_style
#endif

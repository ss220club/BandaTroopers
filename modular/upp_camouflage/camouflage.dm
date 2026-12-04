// CM-PVE #1255: opt in only the UPP families supplied by the source PR.
/obj/item
	var/upp_map_camouflage = FALSE

/obj/item/clothing/head/helmet/upp
	upp_map_camouflage = TRUE

/obj/item/clothing/head/uppcap
	upp_map_camouflage = TRUE

/obj/item/clothing/suit/marine/faction/UPP
	upp_map_camouflage = TRUE

/obj/item/clothing/suit/marine/smartgunner/upp
	upp_map_camouflage = TRUE

/obj/item/clothing/under/marine/veteran/UPP
	upp_map_camouflage = TRUE

/obj/item/clothing/accessory/upppads
	upp_map_camouflage = TRUE

/obj/item/proc/apply_upp_map_camouflage()
	var/static/list/source_states = list("upp_helmet_naval", "upp_helmet_naval_alt", "upp_cap", "upp_armor", "upp_armor_light", "upp_armor_support", "upp_coat", "upp_coat_mp", "upp_uniform", "upp_arms", "upp_greaves", "upp_crotch")
	// Specialized service, civilian, reserve and SOF descendants keep their original artwork.
	if(!(icon_state in source_states))
		return
	var/style = SSmapping.configs[GROUND_MAP].camouflage_type
	var/prefix = ""
	switch(style)
		if("snow")
			prefix = "s_"
		if("desert")
			prefix = "d_"
		if("jungle", "classic")
			if(icon_state != "upp_coat" && icon_state != "upp_coat_mp")
				prefix = "j_"
	if(!prefix)
		return
	icon_state = "[prefix][icon_state]"
	if(item_icons)
		item_icons = item_icons.Copy()
	if(istype(src, /obj/item/clothing/under))
		var/obj/item/clothing/under/uniform = src
		uniform.worn_state = icon_state
		LAZYSET(item_icons, WEAR_BODY, 'icons/mob/humans/onmob/uniform_0.dmi')
	else if(istype(src, /obj/item/clothing/head))
		LAZYSET(item_icons, WEAR_HEAD, 'icons/mob/humans/onmob/head_1.dmi')
	else if(istype(src, /obj/item/clothing/suit))
		LAZYSET(item_icons, WEAR_JACKET, 'icons/mob/humans/onmob/suit_1.dmi')
	else if(istype(src, /obj/item/clothing/accessory/upppads))
		item_state = icon_state

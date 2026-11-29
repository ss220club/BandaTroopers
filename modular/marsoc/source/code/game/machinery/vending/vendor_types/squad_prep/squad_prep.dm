/obj/structure/machinery/cm_vending/sorted/uniform_supply/squad_prep/marsoc
	name = "\improper ColMarTech MARSOC Uniform Vendor"
	icon_state = "marsoc_gear"
	desc = "A slightly dated version of the well known 'Colonial Marine Tech' vendor line. This one appears to have received unique modifications to its storage unit and shelves."

/obj/structure/machinery/cm_vending/sorted/uniform_supply/squad_prep/marsoc/populate_product_list(scale)
	listed_products = list(
		list("ESSENTIAL EQUIPMENT", -1, null, null, null),
		list("Marine Combat Boots, Black", floor(scale * 15), /obj/item/clothing/shoes/marine/knife, VENDOR_ITEM_REGULAR),
		list("Marine Combat Boots, Brown", floor(scale * 15), /obj/item/clothing/shoes/marine/brown/knife, VENDOR_ITEM_REGULAR),
		list("Marine Combat Boots, Jungle", floor(scale * 15), /obj/item/clothing/shoes/marine/jungle/knife, VENDOR_ITEM_REGULAR),
		list("Marine Uniform", floor(scale * 15), /obj/item/clothing/under/marine/standard, VENDOR_ITEM_REGULAR),
		list("Marine Uniform, Matte Black", floor(scale * 15), /obj/item/clothing/under/marine/veteran/marsoc, VENDOR_ITEM_REGULAR),
		list("Marine Combat Gloves, Black", floor(scale * 15), /obj/item/clothing/gloves/marine, VENDOR_ITEM_REGULAR),
		list("Marine Combat Gloves, Brown", floor(scale * 15), /obj/item/clothing/gloves/marine/brown, VENDOR_ITEM_REGULAR),
		list("Marine Radio Headset", floor(scale * 15), /obj/item/device/radio/headset/almayer/sof/survivor_forecon, VENDOR_ITEM_REGULAR),

		list("NIGHT OPTICAL EQUIPMENT", -1, null, null, null),
		list("M10 Night Optical HUD", floor(scale * 15), /obj/item/device/helmet_visor/night_vision/marine_raider, VENDOR_ITEM_RECOMMENDED),
		list("Modified M3 Night Vision Goggles", floor(scale * 15), /obj/item/prop/helmetgarb/helmet_nvg/marsoc, VENDOR_ITEM_RECOMMENDED),
		list("TV-1 Night Vision Goggles", floor(scale * 15), /obj/item/clothing/glasses/night, VENDOR_ITEM_RECOMMENDED),

		list("NON-STANDARD EQUIPMENT", -1, null, null, null),
		list("Marine Combat Gloves, Black Fingerless", floor(scale * 15), /obj/item/clothing/gloves/marine/fingerless, VENDOR_ITEM_REGULAR),
		list("Marine Combat Gloves, Brown Fingerless", floor(scale * 15), /obj/item/clothing/gloves/marine/brown/fingerless, VENDOR_ITEM_REGULAR),
		list("Army Combat Boots", floor(scale * 15), /obj/item/clothing/shoes/marine/army/knife, VENDOR_ITEM_REGULAR),
		list("BiMex Tactical Shades", floor(scale * 15), /obj/item/clothing/glasses/sunglasses/big/orange, VENDOR_ITEM_REGULAR),
		list("Neckerchief, Standard", floor(scale * 15), /obj/item/clothing/mask/neckerchief, VENDOR_ITEM_REGULAR),
		list("Neckerchief, Black", floor(scale * 15), /obj/item/clothing/mask/neckerchief/black, VENDOR_ITEM_REGULAR),
		list("Neckerchief, Gray", floor(scale * 15), /obj/item/clothing/mask/neckerchief/gray, VENDOR_ITEM_REGULAR),
		list("Neckerchief, Red", floor(scale * 15), /obj/item/clothing/mask/neckerchief/red, VENDOR_ITEM_REGULAR),
		list("Neckerchief, Green", floor(scale * 15), /obj/item/clothing/mask/neckerchief/green, VENDOR_ITEM_REGULAR),

		list("SOFT HEADWEAR", -1, null, null),
		list("Utility Cap, Jungle", floor(scale * 15), /obj/item/clothing/head/cmcap, VENDOR_ITEM_REGULAR),
		list("Utility Cap, Snow", floor(scale * 15), /obj/item/clothing/head/cmcap/snow, VENDOR_ITEM_REGULAR),
		list("Utility Cap, Desert", floor(scale * 15), /obj/item/clothing/head/cmcap/desert, VENDOR_ITEM_REGULAR),
		list("Operations Cap, Green", floor(scale * 15), /obj/item/clothing/head/cmcap/bridge, VENDOR_ITEM_REGULAR),
		list("Operations Flap Cap, Jungle", floor(scale * 15), /obj/item/clothing/head/cmcap/flap, VENDOR_ITEM_REGULAR),
		list("Operations Flap Cap, Desert", floor(scale * 15), /obj/item/clothing/head/cmcap/flap/desert, VENDOR_ITEM_REGULAR),
		list("Operations Flap Cap, Snow", floor(scale * 15), /obj/item/clothing/head/cmcap/flap/snow, VENDOR_ITEM_REGULAR),
		list("Boonie Hat, Jungle", floor(scale * 15), /obj/item/clothing/head/cmcap/boonie, VENDOR_ITEM_REGULAR),
		list("Boonie Hat, Desert", floor(scale * 15), /obj/item/clothing/head/cmcap/boonie/tan, VENDOR_ITEM_REGULAR),
		list("Boonie Hat, Snow", floor(scale * 15), /obj/item/clothing/head/cmcap/boonie/snow, VENDOR_ITEM_REGULAR),
		list("Field Beret", floor(scale * 15), /obj/item/clothing/head/beret/marine, VENDOR_ITEM_REGULAR),
		list("Headband, Brown", round(scale * 5), /obj/item/clothing/head/headband/brown, VENDOR_ITEM_REGULAR),
		list("Headband, Gray", round(scale * 5), /obj/item/clothing/head/headband/brown, VENDOR_ITEM_REGULAR),
		list("Headband, Red", round(scale * 5), /obj/item/clothing/head/headband/red, VENDOR_ITEM_REGULAR),
		list("Headband, Green", round(scale * 5), /obj/item/clothing/head/headband, VENDOR_ITEM_REGULAR),
		list("Headband, Tan", round(scale * 5), /obj/item/clothing/head/headband/tan, VENDOR_ITEM_REGULAR),
		list("Bandana, Jungle", round(scale * 5), /obj/item/clothing/head/cmbandana, VENDOR_ITEM_REGULAR),
		list("Bandana, Desert", round(scale * 5), /obj/item/clothing/head/cmbandana/tan, VENDOR_ITEM_REGULAR),
		list("Beanie, Jungle", round(scale * 5), /obj/item/clothing/head/beanie/green, VENDOR_ITEM_REGULAR),
		list("Beanie, Urban", round(scale * 5), /obj/item/clothing/head/beanie/gray, VENDOR_ITEM_REGULAR),
		list("Beanie, Desert", round(scale * 5), /obj/item/clothing/head/beanie/tan, VENDOR_ITEM_REGULAR),
		list("Durag, Black", round(scale * 5), /obj/item/clothing/head/durag/black, VENDOR_ITEM_REGULAR),
		list("Durag, Camo Conforming", round(scale * 5), /obj/item/clothing/head/durag, VENDOR_ITEM_REGULAR),

		list("WEBBINGS", -1, null, null),
		list("M3-R Pattern Webbing", 2, /obj/item/clothing/accessory/storage/webbing/m3/recon, VENDOR_ITEM_REGULAR),
		list("M3-R Pattern Shotgun Shell Webbing", 2, /obj/item/clothing/accessory/storage/webbing/m3/recon/shotgun, VENDOR_ITEM_REGULAR),
		list("M3-R Pattern M40 Webbing", 2, /obj/item/clothing/accessory/storage/webbing/m3/recon/m40, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Small Pouch Webbing", 2, /obj/item/clothing/accessory/storage/webbing/m3/small, VENDOR_ITEM_REGULAR),
		list("Drop Pouch", 4, /obj/item/clothing/accessory/storage/droppouch, VENDOR_ITEM_REGULAR),
		list("Leg Pouch", 4, /obj/item/clothing/accessory/storage/smallpouch, VENDOR_ITEM_REGULAR),
		list("Shoulder Holster", round(max(1,(scale * 0.5))), /obj/item/clothing/accessory/storage/holster, VENDOR_ITEM_REGULAR),

		list("ARMOR", -1, null, null),
		list("M11 Pattern Marine Helmet", floor(scale * 15), /obj/item/clothing/head/helmet/marine/leader, VENDOR_ITEM_REGULAR),
		list("M10 Pattern Marine Helmet", floor(scale * 15), /obj/item/clothing/head/helmet/marine, VENDOR_ITEM_REGULAR),
		list("B12 Pattern Chestpiece", round(scale * 10), /obj/item/clothing/suit/marine/leader, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Chestpiece", round(scale * 10), /obj/item/clothing/suit/marine, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Ridged Chestpiece", round(scale * 10), /obj/item/clothing/suit/marine/lines, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Smooth Chestpiece", round(scale * 10), /obj/item/clothing/suit/marine/smooth, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Pauldrons", round(scale * 10), /obj/item/clothing/accessory/pads, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Lap Panel", round(scale * 10), /obj/item/clothing/accessory/pads/groin, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Greaves", round(scale * 15), /obj/item/clothing/accessory/pads/greaves, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Kneepads", round(scale * 15), /obj/item/clothing/accessory/pads/kneepads, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Vambraces", round(scale * 10), /obj/item/clothing/accessory/pads/bracers, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Gorget", round(scale * 15), /obj/item/clothing/accessory/pads/neckguard, VENDOR_ITEM_REGULAR),

		list("BACKPACK", -1, null, null, null),
		list("Logistics IMP Backpack", floor(scale * 15), /obj/item/storage/backpack/marine/satchel/big, VENDOR_ITEM_REGULAR),
		list("Lightweight IMP Backpack", floor(scale * 15), /obj/item/storage/backpack/marine, VENDOR_ITEM_REGULAR),
		list("Technician Backpack", floor(scale * 15), /obj/item/storage/backpack/marine/tech, VENDOR_ITEM_REGULAR),
		list("USCM Satchel", floor(scale * 15), /obj/item/storage/backpack/marine/satchel, VENDOR_ITEM_REGULAR),
		list("USCM Technical Satchel", floor(scale * 15), /obj/item/storage/backpack/marine/satchel/tech, VENDOR_ITEM_REGULAR),
		list("Sniper Smock", floor(scale * 15), /obj/item/storage/backpack/marine/smock, VENDOR_ITEM_REGULAR),

		list("RESTRICTED BACKPACKS", -1, null, null),
		list("Radio Telephone Backpack", 0.75, /obj/item/storage/backpack/marine/satchel/rto, VENDOR_ITEM_REGULAR),

		list("BELTS", -1, null, null),
		list("M276 Pattern Ammo Load Rig", floor(scale * 15), /obj/item/storage/belt/marine, VENDOR_ITEM_REGULAR),
		list("M276 Pattern Shotgun Shell Loading Rig", floor(scale * 15), /obj/item/storage/belt/shotgun, VENDOR_ITEM_REGULAR),
		list("M276 Pattern M40 Grenade Rig", floor(scale * 10), /obj/item/storage/belt/grenade, VENDOR_ITEM_REGULAR),
		list("M276 Pattern General Pistol Holster Rig", floor(scale * 15), /obj/item/storage/belt/gun/m4a3, VENDOR_ITEM_REGULAR),
		list("M276 Pattern General Revolver Holster Rig", floor(scale * 15), /obj/item/storage/belt/gun/m44, VENDOR_ITEM_REGULAR),
		list("M276 Pattern M82F Holster Rig", floor(scale * 5), /obj/item/storage/belt/gun/flaregun, VENDOR_ITEM_REGULAR),
		list("M276 Pattern Shotgun Holster Rig", floor(scale * 5), /obj/item/storage/belt/gun/shotgunholster, VENDOR_ITEM_REGULAR),
		list("M276 Pattern M39 Holster Rig", floor(scale * 5), /obj/item/storage/belt/gun/m39, VENDOR_ITEM_REGULAR),
		list("M276 Pattern M39 Holster", floor(scale * 5), /obj/item/storage/large_holster/m39, VENDOR_ITEM_REGULAR),
		list("M276 G8-A General Utility Pouch", floor(scale * 15), /obj/item/storage/backpack/general_belt, VENDOR_ITEM_REGULAR),

		list("POUCHES", -1, null, null, null),
		list("Tactical Medical Pouch", floor(scale * 15), /obj/item/storage/pouch/medical/socmed, VENDOR_ITEM_REGULAR),
		list("Flare Pouch (Full)", floor(scale * 15), /obj/item/storage/pouch/flare/full, VENDOR_ITEM_REGULAR),
		list("Large Magazine Pouch", floor(scale * 15), /obj/item/storage/pouch/magazine/large, VENDOR_ITEM_REGULAR),
		list("Large General Pouch", floor(scale * 15), /obj/item/storage/pouch/general/large, VENDOR_ITEM_REGULAR),
		list("Large Pistol Magazine Pouch", floor(scale * 15), /obj/item/storage/pouch/magazine/pistol/large, VENDOR_ITEM_REGULAR),
		list("Pistol Pouch", floor(scale * 15), /obj/item/storage/pouch/pistol, VENDOR_ITEM_REGULAR),

		list("RESTRICTED POUCHES", -1, null, null, null),
		list("Tools Pouch", 1.25, /obj/item/storage/pouch/tools, VENDOR_ITEM_REGULAR),
		list("Sling Pouch", 1.25, /obj/item/storage/pouch/sling, VENDOR_ITEM_REGULAR),
		list("Incinerator Fuel Tank Pouch", 1.25, /obj/item/storage/pouch/flamertank, VENDOR_ITEM_REGULAR),
		list("Large Shotgun Shell Pouch", 1.25, /obj/item/storage/pouch/shotgun/large, VENDOR_ITEM_REGULAR),

		list("MASKS", -1, null, null, null),
		list("M5 Gas Mask", floor(scale * 15), /obj/item/clothing/mask/gas/military, VENDOR_ITEM_REGULAR),
		list("Heat Absorbent Coif", floor(scale * 10), /obj/item/clothing/mask/rebreather/scarf, VENDOR_ITEM_REGULAR),
		list("Tactical Wrap", floor(scale * 10), /obj/item/clothing/mask/rebreather/scarf/tacticalmask, VENDOR_ITEM_REGULAR),
		list("Tactical Wrap (Red)", floor(scale * 10), /obj/item/clothing/mask/rebreather/scarf/tacticalmask/red, VENDOR_ITEM_REGULAR),
		list("Tactical Wrap (Green)", floor(scale * 10), /obj/item/clothing/mask/rebreather/scarf/tacticalmask/green, VENDOR_ITEM_REGULAR),
		list("Tactical Wrap (Tan)", floor(scale * 10), /obj/item/clothing/mask/rebreather/scarf/tacticalmask/tan, VENDOR_ITEM_REGULAR),
		list("Tactical Wrap (Black)", floor(scale * 10), /obj/item/clothing/mask/rebreather/scarf/tacticalmask/black, VENDOR_ITEM_REGULAR),

		list("MISCELLANEOUS", -1, null, null, null),
		list("Ballistic goggles", round(scale * 10), /obj/item/clothing/glasses/mgoggles, VENDOR_ITEM_REGULAR),
		list("Ballistic goggles, sun-shaded", round(scale * 10), /obj/item/clothing/glasses/mgoggles/black, VENDOR_ITEM_REGULAR),
		list("Ballistic goggles, laser-shaded (brown)", round(scale * 10), /obj/item/clothing/glasses/mgoggles/orange, VENDOR_ITEM_REGULAR),
		list("Ballistic goggles, laser-shaded (green)", round(scale * 10), /obj/item/clothing/glasses/mgoggles/green, VENDOR_ITEM_REGULAR),
		list("M10 Helmet Jungle Cover", round(scale * 10), /obj/item/prop/helmetgarb/camocover, VENDOR_ITEM_REGULAR),
		list("M10 Helmet Snow Cover", round(scale * 10), /obj/item/prop/helmetgarb/camocover/snow, VENDOR_ITEM_REGULAR),
		list("M10 Helmet Desert Cover", round(scale * 10), /obj/item/prop/helmetgarb/camocover/desert, VENDOR_ITEM_REGULAR),
		list("M10 Helmet Netting", round(scale * 10), /obj/item/prop/helmetgarb/netting, VENDOR_ITEM_REGULAR),
		list("M10 Helmet Rain Cover", round(scale * 10), /obj/item/prop/helmetgarb/raincover, VENDOR_ITEM_REGULAR),
		list("MARSOC Shoulder Patch", round(scale * 15), /obj/item/clothing/accessory/patch/marsoc, VENDOR_ITEM_REGULAR),
		list("UA Shoulder Patch", round(scale * 15), /obj/item/clothing/accessory/patch/ua, VENDOR_ITEM_REGULAR),
		list("USA Shoulder Patch", round(scale * 15), /obj/item/clothing/accessory/patch/usa, VENDOR_ITEM_REGULAR),
		list("USCM Shoulder Patch", round(scale * 15), /obj/item/clothing/accessory/patch, VENDOR_ITEM_REGULAR),
		list("Firearm Lubricant", round(scale * 15), /obj/item/prop/helmetgarb/gunoil, VENDOR_ITEM_REGULAR),
		list("LRRP Bedroll", round(scale * 15), /obj/item/roller/bedroll, VENDOR_ITEM_REGULAR),
		list("Marine Issue Compass", round(scale * 15), /obj/item/prop/helmetgarb/compass, VENDOR_ITEM_REGULAR),
		list("USCM Headset", round(scale * 5), /obj/item/clothing/head/headset/, VENDOR_ITEM_REGULAR),
	)

//--------------SQUAD SPECIFIC VERSIONS--------------
//Those vendors aren't being used i will make them us the main vendor a parent to avoid having four different
// list with just the headset changed.

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/populate_product_list(scale)
	listed_products = list(
		list("FOOD", -1, null, null),
		list("Extended Patrol MRE", round(scale * 5), /obj/item/storage/box/mre/fsr, VENDOR_ITEM_REGULAR),
		list("MRE Box", round(scale * 1), /obj/item/ammo_box/magazine/misc/mre/fsr, VENDOR_ITEM_REGULAR),

		list("STANDARD MEDICAL", -1, null, null),
		list("Trauma Kit", round(scale * 15), /obj/item/stack/medical/advanced/bruise_pack, VENDOR_ITEM_REGULAR),
		list("Burn Kit", round(scale * 15), /obj/item/stack/medical/advanced/ointment, VENDOR_ITEM_REGULAR),
		list("Splints", round(scale * 15), /obj/item/stack/medical/splint, VENDOR_ITEM_REGULAR),
		list("Bicaridine Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/bicaridine, VENDOR_ITEM_REGULAR),
		list("Kelotane Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/kelotane, VENDOR_ITEM_REGULAR),
		list("Tricordrazine Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/tricord, VENDOR_ITEM_REGULAR),
		list("Tramadol Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/tramadol, VENDOR_ITEM_REGULAR),

		list("ADVANCED MEDICAL", -1, null, null),
		list("Meralyne Autoinjector (TRAUMA TREATMENT)", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/meralyne, VENDOR_ITEM_REGULAR),
		list("Dermaline Autoinjector (BURN TREATMENT)", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/dermaline, VENDOR_ITEM_REGULAR),
		list("Oxycodone Injector (PAIN TREATMENT)", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/oxycodone, VENDOR_ITEM_REGULAR),
		list("Iron Injector (BLOOD TREATMENT)", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/iron, VENDOR_ITEM_REGULAR),

		list("TOOLS", -1, null, null),
		list("Entrenching Tool (ET)", round(scale * 2), /obj/item/tool/shovel/etool/folded, VENDOR_ITEM_REGULAR),
		list("Screwdriver", round(scale * 5), /obj/item/tool/screwdriver, VENDOR_ITEM_REGULAR),
		list("Wirecutters", round(scale * 5), /obj/item/tool/wirecutters, VENDOR_ITEM_REGULAR),
		list("Crowbar", round(scale * 5), /obj/item/tool/crowbar, VENDOR_ITEM_REGULAR),
		list("Wrench", round(scale * 5), /obj/item/tool/wrench, VENDOR_ITEM_REGULAR),
		list("Multitool", round(scale * 1), /obj/item/device/multitool, VENDOR_ITEM_REGULAR),
		list("Welding Tool", round(scale * 1), /obj/item/tool/weldingtool, VENDOR_ITEM_REGULAR),

		list("FLARE AND LIGHT", -1, null, null),
		list("Combat Flashlight", round(scale * 5), /obj/item/device/flashlight/combat, VENDOR_ITEM_REGULAR),
		list("Box of Flashlight", round(scale * 1), /obj/item/ammo_box/magazine/misc/flashlight, VENDOR_ITEM_REGULAR),
		list("Box of Flares", round(scale * 1), /obj/item/ammo_box/magazine/misc/flares, VENDOR_ITEM_REGULAR),
		list("M94 Marking Flare Pack", round(scale * 10), /obj/item/storage/box/flare, VENDOR_ITEM_REGULAR),
		list("M89-S Signal Flare Pack", round(scale * 1), /obj/item/storage/box/flare/signal, VENDOR_ITEM_REGULAR),
		list("M72A2 HIPF Starshell Grenade Packet", round(scale * 3), /obj/item/storage/box/packet/flare, VENDOR_ITEM_REGULAR),

		list("SIDEARMS", -1, null, null),
		list("M1911 Service Pistol", round(scale * 5), /obj/item/weapon/gun/pistol/m1911, VENDOR_ITEM_REGULAR),
		list("M48A4 Service Pistol", round(scale * 5), /obj/item/weapon/gun/pistol/m1911/socom, VENDOR_ITEM_REGULAR),
		list("HG45 Pistol", round(scale * 5), /obj/item/weapon/gun/pistol/highpower, VENDOR_ITEM_REGULAR),
		list("HG44 Pistol", round(scale * 5), /obj/item/weapon/gun/pistol/highpower/automag, VENDOR_ITEM_REGULAR),
		list("VP70 Combat Pistol", round(scale * 5), /obj/item/weapon/gun/pistol/vp70, VENDOR_ITEM_REGULAR),
		list("M44 Combat Revolver", round(scale * 5), /obj/item/weapon/gun/revolver/m44, VENDOR_ITEM_REGULAR),
		list("M4A3 Service Pistol", round(scale * 5), /obj/item/weapon/gun/pistol/m4a3, VENDOR_ITEM_REGULAR),
		list("VP78 pistol", round(scale * 5), /obj/item/weapon/gun/pistol/vp78, VENDOR_ITEM_REGULAR),
		list("Beretta 92FS M9 Pistol", round(scale * 5), /obj/item/weapon/gun/pistol/b92fs, VENDOR_ITEM_REGULAR),
		list("M82F Flare Gun", round(scale * 3), /obj/item/weapon/gun/flare, VENDOR_ITEM_REGULAR),

		list("SIDEARM MUNITIONS", -1, null, null),
		list("M1911/M48A4 Magazine", round(scale * 15), /obj/item/ammo_magazine/pistol/m1911, VENDOR_ITEM_REGULAR),
		list("HG45 Magazine", round(scale * 15), /obj/item/ammo_magazine/pistol/highpower, VENDOR_ITEM_REGULAR),
		list("HG44 Magazine", round(scale * 15), /obj/item/ammo_magazine/pistol/highpower/automag, VENDOR_ITEM_REGULAR),
		list("VP70 Magazine", round(scale * 15), /obj/item/ammo_magazine/pistol/vp70, VENDOR_ITEM_REGULAR),
		list("M44 Speedloader", round(scale * 15), /obj/item/ammo_magazine/revolver, VENDOR_ITEM_REGULAR),
		list("M4A3 Magazine", round(scale * 15), /obj/item/ammo_magazine/pistol, VENDOR_ITEM_REGULAR),
		list("VP78 Magazine", round(scale * 15), /obj/item/ammo_magazine/pistol/vp78, VENDOR_ITEM_REGULAR),
		list("Beretta 92FS Magazine", round(scale * 15), /obj/item/ammo_magazine/pistol/b92fs, VENDOR_ITEM_REGULAR),

		list("MISCELLANEOUS", -1, null, null),
		list("Fire Extinguisher (Portable)", round(scale * 5), /obj/item/tool/extinguisher/mini, VENDOR_ITEM_REGULAR),
		list("Roller Bed", round(scale * 2), /obj/item/roller, VENDOR_ITEM_REGULAR),
		list("Machete Scabbard (Full)", round(scale * 5), /obj/item/storage/large_holster/machete/full, VENDOR_ITEM_REGULAR),
		list("Tactical Binoculars", round(scale * 2), /obj/item/device/binoculars/range/designator/sergeant, VENDOR_ITEM_REGULAR),
		list("Spare PDT/L Battle Buddy Kit", round(scale * 3), /obj/item/storage/box/pdt_kit/advanced, VENDOR_ITEM_REGULAR),
		list("M13 Fighting Knife", round(scale * 25), /obj/item/weapon/knife/marine, VENDOR_ITEM_REGULAR),
		)

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/civilian_prep/populate_product_list(scale)
	listed_products = list(

		list("UNIFORM ARMOR PLATE INSERTION", -1, null, null),
		list("ASAPP/2 Armor Plate", round(scale * 16), /obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc, VENDOR_ITEM_MANDATORY),

		list("RATIONS", -1, null, null),
		list("W-Y Brand Ration Pack", round(scale * 8), /obj/item/storage/box/mre/wy, VENDOR_ITEM_REGULAR),
		list("UA Hmanitarian Daily Ration", round(scale * 8), /obj/item/storage/box/mre/hdr, VENDOR_ITEM_REGULAR),

		list("MEDICAL SUPPLIES", -1, null, null),
		list("Gauze", round(scale * 15), /obj/item/stack/medical/bruise_pack, VENDOR_ITEM_REGULAR),
		list("Ointment", round(scale * 15), /obj/item/stack/medical/ointment, VENDOR_ITEM_REGULAR),
		list("Splints", round(scale * 15), /obj/item/stack/medical/splint, VENDOR_ITEM_REGULAR),
		list("Emergency Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/emergency, VENDOR_ITEM_REGULAR),
		list("Bicaridine Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/bicaridine, VENDOR_ITEM_REGULAR),
		list("Kelotane Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/kelotane, VENDOR_ITEM_REGULAR),
		list("Tricordrazine Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/tricord, VENDOR_ITEM_REGULAR),
		list("Tramadol Injector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/tramadol, VENDOR_ITEM_REGULAR),

		list("TOOLS", -1, null, null),
		list("Screwdriver", round(scale * 5), /obj/item/tool/screwdriver, VENDOR_ITEM_REGULAR),
		list("Wirecutters", round(scale * 5), /obj/item/tool/wirecutters, VENDOR_ITEM_REGULAR),
		list("Crowbar", round(scale * 5), /obj/item/tool/crowbar, VENDOR_ITEM_REGULAR),
		list("Wrench", round(scale * 5), /obj/item/tool/wrench, VENDOR_ITEM_REGULAR),
		list("Multitool", round(scale * 2), /obj/item/device/multitool, VENDOR_ITEM_REGULAR),
		list("Welding Tool", round(scale * 3), /obj/item/tool/weldingtool, VENDOR_ITEM_REGULAR),

		list("EQUIPMENT", -1, null, null),
		list("Encrypted Hand-Held Radio", round(scale * 8), /obj/item/device/radio/marsoc_civilian, VENDOR_ITEM_MANDATORY),
		list("Combat Flashlight", round(scale * 8), /obj/item/device/flashlight/combat, VENDOR_ITEM_REGULAR),
		list("M94 Marking Flare Pack", round(scale * 10), /obj/item/storage/box/flare, VENDOR_ITEM_REGULAR),
		list("Binoculars", round(scale * 2), /obj/item/device/binoculars/civ, VENDOR_ITEM_REGULAR),
		list("Bowie Fighting Knife", round(scale * 5), /obj/item/weapon/knife/marine/bowie, VENDOR_ITEM_REGULAR),
		list("Kukri Utility Knife", round(scale * 5), /obj/item/weapon/knife/marine/bowie/kukri, VENDOR_ITEM_REGULAR),

		list("CLOTHING ACCESSORIES", -1, null, null),
		list("Drop Pouch", 4, /obj/item/clothing/accessory/storage/droppouch, VENDOR_ITEM_REGULAR),
		list("Leg Pouch", 4, /obj/item/clothing/accessory/storage/smallpouch, VENDOR_ITEM_REGULAR),
		list("Shoulder Holster", 4, /obj/item/clothing/accessory/storage/holster, VENDOR_ITEM_REGULAR),
		list("Waist Holster", 4, /obj/item/clothing/accessory/storage/holster/waist, VENDOR_ITEM_REGULAR),
		list("Knife Sheath", 4, /obj/item/clothing/accessory/storage/sheath, VENDOR_ITEM_REGULAR),

		list("POUCHES", -1, null, null),
		list("Pistol Pouch", floor(scale * 15), /obj/item/storage/pouch/pistol, VENDOR_ITEM_REGULAR),
		list("First-Aid Pouch", floor(scale * 15), /obj/item/storage/pouch/firstaid, VENDOR_ITEM_REGULAR),
		list("Flare Pouch (Full)", floor(scale * 15), /obj/item/storage/pouch/flare/full, VENDOR_ITEM_REGULAR),
		list("Tools Pouch", floor(scale * 15), /obj/item/storage/pouch/tools, VENDOR_ITEM_REGULAR),
		list("Magazine Pouch", floor(scale * 15), /obj/item/storage/pouch/magazine, VENDOR_ITEM_REGULAR),
		list("Medium General Pouch", floor(scale * 15), /obj/item/storage/pouch/general/medium, VENDOR_ITEM_REGULAR),
		list("Pistol Magazine Pouch", floor(scale * 15), /obj/item/storage/pouch/magazine/pistol, VENDOR_ITEM_REGULAR),
		list("Shotgun Shell Pouch", 15, /obj/item/storage/pouch/shotgun, VENDOR_ITEM_REGULAR),

		list("BELTS", -1, null, null),
		list("General Belt", 15, /obj/item/storage/belt, VENDOR_ITEM_REGULAR),
		list("Toolbelt Rig", 15, /obj/item/storage/belt/utility, VENDOR_ITEM_REGULAR),
		list("Pistol Holster Belt", 15, /obj/item/storage/belt/gun, VENDOR_ITEM_REGULAR),
		list("L70 Pattern Ammo Load Rig", 15, /obj/item/storage/belt/marine/rmc, VENDOR_ITEM_REGULAR),
		list("Type 41 Pattern Load Rig", 15, /obj/item/storage/belt/marine/upp, VENDOR_ITEM_REGULAR),
		list("Type 42 pattern Shotgun Shell Loading Rig", 15, /obj/item/storage/belt/shotgun/upp, VENDOR_ITEM_REGULAR),
		list("Type 41 Pattern Medical Storage Rig", 15, /obj/item/storage/belt/medical/upp, VENDOR_ITEM_REGULAR),
		list("L75 Pattern Medical Storage Rig", 15, /obj/item/storage/belt/medical/rmc, VENDOR_ITEM_REGULAR),
	)

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/civilian_prep
	name = "\improper Non-Standard Preparation Vendor"
	desc = "An automated supply rack with access to the ship's storage bays. This one lacks any markings or branding and seems to be packing a whole lot of non-standard equipment."
	icon_state = "prep"

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/utility
	name = "\improper ARMAT Systems Automated Element Utility MARSOC Vendor"
	icon_state = "intel_gear"

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/utility/populate_product_list(scale)
	listed_products = list(
		list("ELEMENT ARMAMENT KITS", 0, null, null, null),
		list("Heavy Pulse Rifle Equipment Box", 1, /obj/item/storage/box/guncase/heavy/hpr/marsoc, VENDOR_ITEM_REGULAR),
		list("M56D Heavy Machine Gun Case", 1, /obj/item/storage/box/guncase/m56d, VENDOR_ITEM_REGULAR),

		list("ELEMENT UTILITIES", 0, null, null, null),
		list("M83 SADAR", 8, /obj/item/prop/folded_anti_tank_sadar, VENDOR_ITEM_REGULAR),
		list("SIM-118 Anti-Air Missile Launcher", 1, /obj/item/weapon/gun/launcher/rocket/anti_air/uscm, VENDOR_ITEM_REGULAR),
		list("M717 Pocket Motion Detector", 1, /obj/item/device/motiondetector/m717, VENDOR_ITEM_REGULAR),
		list("Signal Tracking Device", 1, /obj/item/tool/signal_tracker, VENDOR_ITEM_REGULAR),
		)

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/foreign_weaponry
	name = "\improper ARMAT Systems Automated Non-Standard Weapon Storage Rack"
	desc = "An automated supply rack with access to the ship's storage bays. This one has the brand of ARMAT painted across it and looks to have been modified for a whole host of weaponry."
	icon_state = "antag_guns"

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/foreign_weaponry/populate_product_list(scale)
	listed_products = list(
		list("FOREIGN PRIMARY WEAPONS", -1, null, null),
		list("Type 71 Pulse Rifle (UPP)", 3, /obj/item/weapon/gun/rifle/type71, VENDOR_ITEM_REGULAR),
		list("KS-29 Riot Shotgun (UPP)", 2, /obj/item/weapon/gun/shotgun/pump/type23, VENDOR_ITEM_REGULAR),
		list("Type 64 Submachinegun (UPP)", 5, /obj/item/weapon/gun/smg/bizon, VENDOR_ITEM_REGULAR),
		list("NSG L23A1 Pulse Rifle (TWE)", 3, /obj/item/weapon/gun/rifle/nsg23/rmc, VENDOR_ITEM_REGULAR),
		list("L6A2 Submachinegun (TWE)", 3, /obj/item/weapon/gun/smg/m39/elite/rmc, VENDOR_ITEM_REGULAR),

		list("FOREIGN SECONDARY WEAPONS", -1, null, null),
		list("Type 73 Pistol (UPP)", 5, /obj/item/weapon/gun/pistol/t73, VENDOR_ITEM_REGULAR),
		list("ZHNK-72 Revolver (UPP)", 3, /obj/item/weapon/gun/revolver/upp, VENDOR_ITEM_REGULAR),

		list("FOREIGN PRIMARY MUNITIONS", -1, null, null),
		list("Type 71 HEAP magazine (UPP)", 64, /obj/item/ammo_magazine/rifle/type71/heap, VENDOR_ITEM_REGULAR),
		list("Heavy Buckshot Box (UPP)", 5, /obj/item/ammo_magazine/shotgun/buckshot/heavy, VENDOR_ITEM_REGULAR),
		list("Heavy Slug Shell Box (UPP)", 5, /obj/item/ammo_magazine/shotgun/slug/heavy, VENDOR_ITEM_REGULAR),
		list("Heavy Dragonsbreath Slug Shell Box (UPP)", 5, /obj/item/ammo_magazine/shotgun/slug/dragonsbreath, VENDOR_ITEM_REGULAR),
		list("Type 64 HEAP Helical Magazine (UPP)", 32, /obj/item/ammo_magazine/smg/bizon/heap, VENDOR_ITEM_REGULAR),
		list("NSG L23A1 HEAP Magazine (TWE)", 64, /obj/item/ammo_magazine/rifle/nsg23/heap, VENDOR_ITEM_REGULAR),

		list("FOREIGN SECONDARY MUNITIONS", -1, null, null),
		list("Type 73 Magazine (UPP)", 32, /obj/item/ammo_magazine/pistol/t73, VENDOR_ITEM_REGULAR),
		list("ZHNK-72 Speed Loader (UPP)", 32, /obj/item/ammo_magazine/revolver/upp, VENDOR_ITEM_REGULAR),
	)

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/civilian_weaponry
	name = "\improper ARMAT Systems Automated Non-Standard Civilian Armament Storage Rack"
	desc = "An automated supply rack with access to the ship's storage bays. This one has the brand of ARMAT painted across it and looks to have been modified for a whole host of weaponry."
	icon_state = "antag_guns"

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/marsoc/civilian_weaponry/populate_product_list(scale)
	listed_products = list(
		list("RIFLES", -1, null, null),
		list("M20A Pulse Rifle", 8, /obj/item/weapon/gun/rifle/m20a, VENDOR_ITEM_REGULAR),
		list("L42A Pulse Rifle", 8, /obj/item/weapon/gun/rifle/l42a, VENDOR_ITEM_REGULAR),
		list("ABR-40 Hunting Rifle", 8, /obj/item/weapon/gun/rifle/l42a/abr40, VENDOR_ITEM_REGULAR),
		list("M16 Assault Rifle", 8, /obj/item/weapon/gun/rifle/m16/no_attachments, VENDOR_ITEM_REGULAR),

		list("LIGHT MACHINE GUNS", -1, null, null),
		list("MK.7 ISR LMG", 2, /obj/item/weapon/gun/rifle/isr, VENDOR_ITEM_REGULAR),
		list("MAR-40 Battle Rifle", 2, /obj/item/weapon/gun/rifle/mar40, VENDOR_ITEM_REGULAR),

		list("SUBMACHINEGUNS", -1, null, null),
		list("MP5 Submachinegun", 8, /obj/item/weapon/gun/smg/mp5, VENDOR_ITEM_REGULAR),
		list("FN FP9000 Submachinegun", 8, /obj/item/weapon/gun/smg/fp9000/no_attachments, VENDOR_ITEM_REGULAR),
		list("Viper 9 Submachinegun", 8, /obj/item/weapon/gun/smg/m39, VENDOR_ITEM_REGULAR),
		list("MAC-15 Submachinegun", 8, /obj/item/weapon/gun/smg/mac15, VENDOR_ITEM_REGULAR),
		list("MP27 Submachinegun", 8, /obj/item/weapon/gun/smg/mp27, VENDOR_ITEM_REGULAR),
		list("Type-19 Submachinegun", 8, /obj/item/weapon/gun/smg/pps43, VENDOR_ITEM_REGULAR),
		list("PPSh-17b Submachinegun", 8, /obj/item/weapon/gun/smg/ppsh, VENDOR_ITEM_REGULAR),

		list("SHOTGUNS", -1, null, null),
		list("Spearhead Rival 78", 2, /obj/item/weapon/gun/shotgun/double, VENDOR_ITEM_REGULAR),
		list("MOU53 Break Action Shotgun", 2, /obj/item/weapon/gun/shotgun/double/mou53, VENDOR_ITEM_REGULAR),
		list("MP-122 'Olympiets' Hunting Shotgun", 2, /obj/item/weapon/gun/shotgun/double/upp, VENDOR_ITEM_REGULAR),
		list("Ithaca 37 Pump-Action Shotgun", 2, /obj/item/weapon/gun/shotgun/pump, VENDOR_ITEM_REGULAR),
		list("M1771 Shotgun", 2, /obj/item/weapon/gun/rifle/xm51, VENDOR_ITEM_REGULAR),

		list("SIDEARMS", -1, null, null),
		list("Hummingbird Pistol", 10, /obj/item/weapon/gun/pistol/clfpistol, VENDOR_ITEM_REGULAR),
		list("HG45 Pistol", round(scale * 10), /obj/item/weapon/gun/pistol/highpower, VENDOR_ITEM_REGULAR),
		list("HG44 Pistol", round(scale * 10), /obj/item/weapon/gun/pistol/highpower/automag, VENDOR_ITEM_REGULAR),
		list("VP78 Pistol", round(scale * 10), /obj/item/weapon/gun/pistol/vp78, VENDOR_ITEM_REGULAR),
		list("L54A2 Service Pistol", round(scale * 10), /obj/item/weapon/gun/pistol/l54, VENDOR_ITEM_REGULAR),
		list("CZ-81 Machine Pistol", round(scale * 10), /obj/item/weapon/gun/pistol/skorpion, VENDOR_ITEM_REGULAR),
		list("Vintage Desert Eagle", round(scale * 1), /obj/item/weapon/gun/pistol/heavy, VENDOR_ITEM_REGULAR),

		list("MISCELLANEOUS WEAPONRY", -1, null, null),
		list("R4T Lever-Action", 4, /obj/item/weapon/gun/lever_action/r4t, VENDOR_ITEM_REGULAR),
		list("Basira-Armstrong Bolt-Action Hunting Rifle", 2, /obj/item/weapon/gun/boltaction, VENDOR_ITEM_REGULAR),
		list("MAR-30 Battle Carbine", 8, /obj/item/weapon/gun/rifle/mar40/carbine, VENDOR_ITEM_REGULAR),


		list("RIFLE MUNITIONS", -1, null, null),
		list("M20A Magazine", 32, /obj/item/ammo_magazine/rifle/m20a, VENDOR_ITEM_REGULAR),
		list("L42A Magazine", 32, /obj/item/ammo_magazine/rifle/l42a, VENDOR_ITEM_REGULAR),
		list("ABR-40 Magazine", 32, /obj/item/ammo_magazine/rifle/l42a/abr40, VENDOR_ITEM_REGULAR),
		list("M16 Magazine", 32, /obj/item/ammo_magazine/rifle/m16, VENDOR_ITEM_REGULAR),

		list("LIGHT MACHINE GUN MUNITIONS", -1, null, null),
		list("ISR Box Magazine", 16, /obj/item/ammo_magazine/rifle/isr, VENDOR_ITEM_REGULAR),
		list("MAR Drum Magazine", 16, /obj/item/ammo_magazine/rifle/mar40/lmg, VENDOR_ITEM_REGULAR),

		list("SUBMACHINEGUN MUNITIONS", -1, null, null),
		list("MP5 Magazine", 64, /obj/item/ammo_magazine/smg/mp5, VENDOR_ITEM_REGULAR),
		list("FN FP9000 Magazine", 64, /obj/item/ammo_magazine/smg/fp9000, VENDOR_ITEM_REGULAR),
		list("Viper 9 Magazine", 64, /obj/item/ammo_magazine/smg/m39, VENDOR_ITEM_REGULAR),
		list("MAC-15 Magazine", 64, /obj/item/ammo_magazine/smg/mac15, VENDOR_ITEM_REGULAR),
		list("MP27 Magazine", 64, /obj/item/ammo_magazine/smg/mp27, VENDOR_ITEM_REGULAR),
		list("Type-19 Magazine", 64, /obj/item/ammo_magazine/smg/pps43, VENDOR_ITEM_REGULAR),
		list("PPSh-17b Magazine", 64, /obj/item/ammo_magazine/smg/ppsh, VENDOR_ITEM_REGULAR),

		list("SHOTGUN MUNITIONS", -1, null, null),
		list("Shotgun Shell Box (Buckshot)", 16, /obj/item/ammo_magazine/shotgun/buckshot, VENDOR_ITEM_REGULAR),
		list("Shotgun Shell Box (Slug)", 8, /obj/item/ammo_magazine/shotgun/slugs, VENDOR_ITEM_REGULAR),
		list("Shotgun Shell Box (Flechette)", 8, /obj/item/ammo_magazine/shotgun/flechette, VENDOR_ITEM_REGULAR),
		list("Shotgun Shell Box (M1771)", 8, /obj/item/ammo_magazine/shotgun/buckshot/light, VENDOR_ITEM_REGULAR),

		list("SIDEARM MUNITIONS", -1, null, null),
		list("Hummingbird Pistol Magazine", 64, /obj/item/ammo_magazine/pistol/clfpistol, VENDOR_ITEM_REGULAR),
		list("HG45 Pistol Magazine", round(scale * 64), /obj/item/ammo_magazine/pistol/highpower, VENDOR_ITEM_REGULAR),
		list("HG44 Pistol Magazine", round(scale * 64), /obj/item/ammo_magazine/pistol/highpower/automag, VENDOR_ITEM_REGULAR),
		list("VP78 Pistol Magazine", round(scale * 64), /obj/item/ammo_magazine/pistol/vp78, VENDOR_ITEM_REGULAR),
		list("L54A2 Service Pistol Magazine", round(scale * 64), /obj/item/ammo_magazine/pistol/l54, VENDOR_ITEM_REGULAR),
		list("CZ-81 Machine Pistol Magazine", round(scale * 64), /obj/item/ammo_magazine/pistol/skorpion, VENDOR_ITEM_REGULAR),
		list("Vintage Desert Eagle Magazine", round(scale * 8), /obj/item/ammo_magazine/pistol/heavy, VENDOR_ITEM_REGULAR),

		list("MISCELLANEOUS MUNITIONS", -1, null, null),
		list("R4T Lever-Action Round Box", 6, /obj/item/ammo_magazine/lever_action, VENDOR_ITEM_REGULAR),
		list("Basira-Armstrong Bolt-Action Hunting Rifle Magazine", 32, /obj/item/ammo_magazine/rifle/boltaction, VENDOR_ITEM_REGULAR),
		list("MAR-30 Battle Carbine Magazine", 32, /obj/item/ammo_magazine/rifle/mar40, VENDOR_ITEM_REGULAR),
	)
//--------------SQUAD ATTACHMENTS VENDOR--------------

/obj/structure/machinery/cm_vending/sorted/attachments/squad/marsoc
	name = "\improper ARMAT Systems Attachment Vendor"
	desc = "An automated supply rack hooked up to a small storage of weapons attachments. Christmas came early."
	req_access = null
	req_one_access = null
	hackable = TRUE
	vend_flags = VEND_CLUTTER_PROTECTION | VEND_TO_HAND | VEND_LIMITED_INVENTORY | VEND_STOCK_DYNAMIC

/obj/structure/machinery/cm_vending/sorted/attachments/squad/marsoc/populate_product_list(scale)
	listed_products = list(
		list("BARREL", -1, null, null),
		list("Extended Barrel", 15, /obj/item/attachable/extended_barrel, VENDOR_ITEM_REGULAR),
		list("Recoil Compensator", 15, /obj/item/attachable/compensator, VENDOR_ITEM_REGULAR),
		list("Suppressor", 15, /obj/item/attachable/suppressor, VENDOR_ITEM_REGULAR),
		list("Bayonet", 15, /obj/item/attachable/bayonet, VENDOR_ITEM_REGULAR),
		list("Barrel Charger", 15, /obj/item/attachable/heavy_barrel, VENDOR_ITEM_REGULAR),


		list("RAIL", -1, null, null),
		list("B8 Smart-Scope", 15, /obj/item/attachable/scope/mini_iff, VENDOR_ITEM_REGULAR),
		list("Magnetic Harness", 15, /obj/item/attachable/magnetic_harness, VENDOR_ITEM_REGULAR),
		list("S4 2x Telescopic Mini-Scope", 15, /obj/item/attachable/scope/mini, VENDOR_ITEM_REGULAR),
		list("S5 Red-Dot Sight", 15, /obj/item/attachable/reddot, VENDOR_ITEM_REGULAR),
		list("S6 Reflex Sight", 15, /obj/item/attachable/reflex, VENDOR_ITEM_REGULAR),
		list("S8 4x Telescopic Scope", 15, /obj/item/attachable/scope, VENDOR_ITEM_REGULAR),
		list("Rail Flashlight", 15, /obj/item/attachable/flashlight, VENDOR_ITEM_REGULAR),
		list("Two-Point Sling", 15, /obj/item/attachable/sling, VENDOR_ITEM_REGULAR),


		list("UNDERBARREL", -1, null, null),
		list("Angled Grip", 15, /obj/item/attachable/angledgrip, VENDOR_ITEM_REGULAR),
		list("Bipod", 15, /obj/item/attachable/bipod, VENDOR_ITEM_REGULAR),
		list("Burst Fire Assembly", 15, /obj/item/attachable/burstfire_assembly, VENDOR_ITEM_REGULAR),
		list("Gyroscopic Stabilizer", 15, /obj/item/attachable/gyro, VENDOR_ITEM_REGULAR),
		list("Laser Sight", 15, /obj/item/attachable/lasersight, VENDOR_ITEM_REGULAR),
		list("Advanced Mini Flamethrower", 15, /obj/item/attachable/attached_gun/flamer/advanced, VENDOR_ITEM_REGULAR),
		list("XM-VESG-1 Flamer Nozzle", 15, /obj/item/attachable/attached_gun/flamer_nozzle, VENDOR_ITEM_REGULAR),
		list("PN 30mm Underslung Grenade Launcher (NON-DETACHABLE)", 15, /obj/item/attachable/attached_gun/grenade/mk1, VENDOR_ITEM_REGULAR),
		list("PN 30mm Underslung Grenade Launcher (Green) ((NON-DETACHABLE))", 15, /obj/item/attachable/attached_gun/grenade/mk1/recon, VENDOR_ITEM_REGULAR),
		list("Underbarrel Extinguisher", 15, /obj/item/attachable/attached_gun/extinguisher, VENDOR_ITEM_REGULAR),
		list("Vertical Grip", 15, /obj/item/attachable/verticalgrip, VENDOR_ITEM_REGULAR),
		list("Underbarrel Flashlight Grip", 15, /obj/item/attachable/flashlight/grip, VENDOR_ITEM_REGULAR),


		list("STOCK", -1, null, null),
		list("M37 Wooden Stock", 15, /obj/item/attachable/stock/shotgun, VENDOR_ITEM_REGULAR),
		list("M39 Arm Brace", 15, /obj/item/attachable/stock/smg/collapsible/brace, VENDOR_ITEM_REGULAR),
		list("M39 Stock", 15, /obj/item/attachable/stock/smg, VENDOR_ITEM_REGULAR),
		list("M41A Solid Stock", 15, /obj/item/attachable/stock/rifle, VENDOR_ITEM_REGULAR),
		list("M41A Collapsible Stock", 15, /obj/item/attachable/stock/rifle/collapsible, VENDOR_ITEM_REGULAR),
		list("M44 Magnum Sharpshooter Stock", 15, /obj/item/attachable/stock/revolver, VENDOR_ITEM_REGULAR)
		)

/obj/structure/machinery/cm_vending/sorted/attachments/squad/marsoc/foreign_weaponry
	name = "\improper ARMAT Systems Non-Standard Attachment Vendor"
	desc = "An automated supply rack hooked up to a storage of non-standard weapons attachments. Christmas came early."

/obj/structure/machinery/cm_vending/sorted/attachments/squad/marsoc/foreign_weaponry/populate_product_list(scale)
	listed_products = list(
		list("RAIL", -1, null, null),
		list("PO-M 4x Optic (UPP)", 15, /obj/item/attachable/scope/upp, VENDOR_ITEM_REGULAR),
		list("1P93 2x Optic (UPP)", 15, /obj/item/attachable/scope/mini/upp, VENDOR_ITEM_REGULAR),
		list("EKP-9-M Red Dot Sight (UPP)", 15, /obj/item/attachable/reddot/upp, VENDOR_ITEM_REGULAR),
		list("PK-12 Reflex Sight (UPP)", 15, /obj/item/attachable/reflex/upp, VENDOR_ITEM_REGULAR),
		list("Zvezda Laser Module (UPP)", 15, /obj/item/attachable/lasersight/upp, VENDOR_ITEM_REGULAR),
		list("L4A5 SUMSA Mini-Scope (TWE)", 15, /obj/item/attachable/scope/mini/nsg23/rmc, VENDOR_ITEM_REGULAR),


		list("UNDERBARREL", -1, null, null),
		list("RK-5 Vertical Grip (UPP)", 15, /obj/item/attachable/verticalgrip/upp, VENDOR_ITEM_REGULAR),
		list("RK-9 Angled Grip (UPP)", 15, /obj/item/attachable/angledgrip/upp, VENDOR_ITEM_REGULAR),
		list("RK-5A Flashlight Grip (UPP)", 15, /obj/item/attachable/flashlight/grip/upp, VENDOR_ITEM_REGULAR),
		list("Type 83 Overslung Grenade Launcher (UPP)", 15, /obj/item/attachable/attached_gun/grenade/type71, VENDOR_ITEM_REGULAR),
		list("L34 30mm Underslung Grenade Launcher (TWE)", 15, /obj/item/attachable/attached_gun/grenade/nsg, VENDOR_ITEM_REGULAR),

	)

//------------ESSENTIAL SETS---------------

/obj/structure/machinery/cm_vending/sorted/uniform_supply/squad_prep/marsoc/civilian/populate_product_list(scale)
	listed_products = list(
		list("SHIRTS AND UNIFORMS", 0, null, null, null),
		list("White T-Shirt and Brown Jeans", 12, /obj/item/clothing/under/tshirt/w_br, null, VENDOR_ITEM_REGULAR),
		list("Gray T-Shirt and Blue Jeans", 12, /obj/item/clothing/under/tshirt/gray_blu, null, VENDOR_ITEM_REGULAR),
		list("Red T-Shirt and Black Jeans", 12, /obj/item/clothing/under/tshirt/r_bla, null, VENDOR_ITEM_REGULAR),
		list("Frontier Jumpsuit", 12, /obj/item/clothing/under/rank/synthetic/frontier, null, VENDOR_ITEM_REGULAR),
		list("UA Grey Jumpsuit", 12, /obj/item/clothing/under/colonist/ua_civvies, null, VENDOR_ITEM_REGULAR),
		list("UA Brown Jumpsuit", 12, /obj/item/clothing/under/colonist/wy_davisone, null, VENDOR_ITEM_REGULAR),
		list("UA Green Utility Uniform", 12, /obj/item/clothing/under/rank/synthetic/utility, null, VENDOR_ITEM_REGULAR),
		list("Grey Utilities", 12, /obj/item/clothing/under/rank/synthetic/utility/yellow, null, VENDOR_ITEM_REGULAR),
		list("Grey Utilities and Blue Jeans", 12, /obj/item/clothing/under/rank/synthetic/utility/red, null, VENDOR_ITEM_REGULAR),
		list("Blue Utilities and Brown Jeans", 12, /obj/item/clothing/under/rank/synthetic/utility/blue, null, VENDOR_ITEM_REGULAR),
		list("Light-Blue Boilersuit", 12, /obj/item/clothing/under/colonist/boilersuit, null, VENDOR_ITEM_REGULAR),
		list("Cyan Boilersuit", 12, /obj/item/clothing/under/colonist/boilersuit/cyan, null, VENDOR_ITEM_REGULAR),
		list("Dark-Blue Boilersuit", 12, /obj/item/clothing/under/colonist/boilersuit/darkblue, null, VENDOR_ITEM_REGULAR),
		list("Grey Boilersuit", 12, /obj/item/clothing/under/colonist/boilersuit/grey, null, VENDOR_ITEM_REGULAR),
		list("Khaki Boilersuit", 12, /obj/item/clothing/under/colonist/boilersuit/khaki, null, VENDOR_ITEM_REGULAR),
		list("White Boilersuit", 12, /obj/item/clothing/under/colonist/boilersuit/white, null, VENDOR_ITEM_REGULAR),
		list("Grey Workwear", 12, /obj/item/clothing/under/colonist/workwear, null, VENDOR_ITEM_REGULAR),
		list("Blue Workwear", 12, /obj/item/clothing/under/colonist/workwear/blue, null, VENDOR_ITEM_REGULAR),
		list("Green Workwear", 12, /obj/item/clothing/under/colonist/workwear/green, null, VENDOR_ITEM_REGULAR),
		list("Khaki Workwear", 12, /obj/item/clothing/under/colonist/workwear/khaki, null, VENDOR_ITEM_REGULAR),
		list("Pink Workwear", 12, /obj/item/clothing/under/colonist/workwear/pink, null, VENDOR_ITEM_REGULAR),
		list("White Service Uniform", 12, /obj/item/clothing/under/colonist/white_service, null, VENDOR_ITEM_REGULAR),
		list("Steward Clothes", 12, /obj/item/clothing/under/colonist/wy_joliet_shopsteward, null, VENDOR_ITEM_REGULAR),
		list("Red Dress Skirt", 12, /obj/item/clothing/under/blackskirt, null, VENDOR_ITEM_REGULAR),
		list("Blue Suit Pants", 12, /obj/item/clothing/under/liaison_suit/blue, null, VENDOR_ITEM_REGULAR),
		list("Brown Suit Pants", 12, /obj/item/clothing/under/liaison_suit/brown, null, VENDOR_ITEM_REGULAR),
		list("White Suit Pants", 12, /obj/item/clothing/under/liaison_suit/corporate_formal, null, VENDOR_ITEM_REGULAR),
		list("Hard-Worn Suit", 12, /obj/item/clothing/under/det/black, null, VENDOR_ITEM_REGULAR),

		list("GLASSES", 0, null, null, null),
		list("Marine RPG Glasses", 12, /obj/item/clothing/glasses/regular, null, VENDOR_ITEM_REGULAR),
		list("Prescription Glasses", 12, /obj/item/clothing/glasses/regular/hipster, null, VENDOR_ITEM_REGULAR),
		list("Sunglasses", 12, /obj/item/clothing/glasses/sunglasses, null, VENDOR_ITEM_REGULAR),
		list("BiMex Polarized Shades", 12, /obj/item/clothing/glasses/sunglasses/big, null, VENDOR_ITEM_REGULAR),
		list("BiMex Classic Ballistic Sunglasses", 12, /obj/item/clothing/glasses/sunglasses/big/classic, null, VENDOR_ITEM_REGULAR),
		list("BiMex Tactical Shades", 12, /obj/item/clothing/glasses/sunglasses/big/orange, null, VENDOR_ITEM_REGULAR),
		list("Aviator Shades", 12, /obj/item/clothing/glasses/sunglasses/aviator, null, VENDOR_ITEM_REGULAR),

		list("SHOES", 0, null, null, null),
		list("Boots", 12, /obj/item/clothing/shoes/marine/civilian, null, VENDOR_ITEM_REGULAR),
		list("Boots, Rugged", 12, /obj/item/clothing/shoes/combat, null, VENDOR_ITEM_REGULAR),
		list("Boots, Jackboots", 12, /obj/item/clothing/shoes/jackboots, null, VENDOR_ITEM_REGULAR),
		list("Shoes, Black", 12, /obj/item/clothing/shoes/black, null, VENDOR_ITEM_REGULAR),
		list("Shoes, Blue", 12, /obj/item/clothing/shoes/blue, null, VENDOR_ITEM_REGULAR),
		list("Shoes, Brown", 12, /obj/item/clothing/shoes/brown, null, VENDOR_ITEM_REGULAR),
		list("Shoes, Green", 12, /obj/item/clothing/shoes/green, null, VENDOR_ITEM_REGULAR),
		list("Shoes, Purple", 12, /obj/item/clothing/shoes/purple, null, VENDOR_ITEM_REGULAR),
		list("Shoes, Red", 12, /obj/item/clothing/shoes/red, null, VENDOR_ITEM_REGULAR),
		list("Shoes, White", 12, /obj/item/clothing/shoes/white, null, VENDOR_ITEM_REGULAR),
		list("Shoes, Yellow", 12, /obj/item/clothing/shoes/yellow, null, VENDOR_ITEM_REGULAR),
		list("Shoes, Laceup", 12, /obj/item/clothing/shoes/laceup, null, VENDOR_ITEM_REGULAR),
		list("Shoes, Laceup Brown", 12, /obj/item/clothing/shoes/laceup/brown, null, VENDOR_ITEM_REGULAR),
		list("Shoes, Reebok Stompers", 12, /obj/item/clothing/shoes/stompers, null, VENDOR_ITEM_REGULAR),

		list("HEADWEAR", 0, null, null, null),
		list("Beanie", 12, /obj/item/clothing/head/beanie, null, VENDOR_ITEM_REGULAR),
		list("Beret, Engineering", 12, /obj/item/clothing/head/beret/eng, null, VENDOR_ITEM_REGULAR),
		list("Beret, Purple", 12, /obj/item/clothing/head/beret/jan, null, VENDOR_ITEM_REGULAR),
		list("Beret, Red", 12, /obj/item/clothing/head/beret/cm/red, null, VENDOR_ITEM_REGULAR),
		list("Beret, Standard", 12, /obj/item/clothing/head/beret/cm, null, VENDOR_ITEM_REGULAR),
		list("Beret, Tan", 12, /obj/item/clothing/head/beret/cm/tan, null, VENDOR_ITEM_REGULAR),
		list("Beret, Green", 12, /obj/item/clothing/head/beret/cm, MARINE_CAN_BUY_HELMET, VENDOR_ITEM_REGULAR),
		list("Beret, Black", 12, /obj/item/clothing/head/beret/cm/black, null, VENDOR_ITEM_REGULAR),
		list("Beret, White", 12, /obj/item/clothing/head/beret/cm/white, null, VENDOR_ITEM_REGULAR),
		list("Ushanka", 12, /obj/item/clothing/head/ushanka, null, VENDOR_ITEM_REGULAR),
		list("Cap", 12, /obj/item/clothing/head/cmcap, null, VENDOR_ITEM_REGULAR),
		list("Cap, Khaki", 12, /obj/item/clothing/head/cmcap/khaki, null, VENDOR_ITEM_REGULAR),
		list("Cap, Snow", 12, /obj/item/clothing/head/cmcap/snow, null, VENDOR_ITEM_REGULAR),
		list("Cap, Weyland-Yutani", 12, /obj/item/clothing/head/cmcap/weyyu, null, VENDOR_ITEM_REGULAR),
		list("Boonie Hat", 12, /obj/item/clothing/head/cmcap/boonie, null, VENDOR_ITEM_REGULAR),
		list("Boonie Hat, Tan", 12, /obj/item/clothing/head/cmcap/boonie/tan, null, VENDOR_ITEM_REGULAR),
		list("Boonie Hat, Snow", 12, /obj/item/clothing/head/cmcap/boonie/snow, null, VENDOR_ITEM_REGULAR),
		list("Fedora", 12, /obj/item/clothing/head/fedora, null, VENDOR_ITEM_REGULAR),
		list("Headband, Brown", 12, /obj/item/clothing/head/headband/brown, VENDOR_ITEM_REGULAR),
		list("Headband, Gray", 12, /obj/item/clothing/head/headband/brown, VENDOR_ITEM_REGULAR),
		list("Headband, Red", 12, /obj/item/clothing/head/headband/red, VENDOR_ITEM_REGULAR),
		list("Headband, Green", 12, /obj/item/clothing/head/headband, VENDOR_ITEM_REGULAR),
		list("Headband, Tan", 12, /obj/item/clothing/head/headband/tan, VENDOR_ITEM_REGULAR),
		list("Bandana, Jungle", 12, /obj/item/clothing/head/cmbandana, VENDOR_ITEM_REGULAR),
		list("Bandana, Desert", 12, /obj/item/clothing/head/cmbandana/tan, VENDOR_ITEM_REGULAR),
		list("Beanie, Jungle", 12, /obj/item/clothing/head/beanie/green, VENDOR_ITEM_REGULAR),
		list("Beanie, Urban", 12, /obj/item/clothing/head/beanie/gray, VENDOR_ITEM_REGULAR),
		list("Beanie, Desert", 12, /obj/item/clothing/head/beanie/tan, VENDOR_ITEM_REGULAR),
		list("Durag, Black", 12, /obj/item/clothing/head/durag/black, VENDOR_ITEM_REGULAR),

		list("FACEWEAR", 0, null, null, null),
		list("Neckerchief, Standard", 12, /obj/item/clothing/mask/neckerchief, VENDOR_ITEM_REGULAR),
		list("Neckerchief, Black", 12, /obj/item/clothing/mask/neckerchief/black, VENDOR_ITEM_REGULAR),
		list("Neckerchief, Gray", 12, /obj/item/clothing/mask/neckerchief/gray, VENDOR_ITEM_REGULAR),
		list("Neckerchief, Red", 12, /obj/item/clothing/mask/neckerchief/red, VENDOR_ITEM_REGULAR),
		list("Neckerchief, Green", 12, /obj/item/clothing/mask/neckerchief/green, VENDOR_ITEM_REGULAR),

		list("SUIT", 0, null, null, null),
		list("Bomber Jacket, Brown", 12, /obj/item/clothing/suit/storage/bomber, null, VENDOR_ITEM_REGULAR),
		list("Bomber Jacket, Black", 12, /obj/item/clothing/suit/storage/bomber/alt, null, VENDOR_ITEM_REGULAR),
		list("Bomber Jacket, Grey", 12, /obj/item/clothing/suit/storage/jacket/marine/bomber/grey, null, VENDOR_ITEM_REGULAR),
		list("Bomber Jacket, Khaki", 12, /obj/item/clothing/suit/storage/jacket/marine/bomber, null, VENDOR_ITEM_REGULAR),
		list("Bomber Jacket, Red", 12, /obj/item/clothing/suit/storage/jacket/marine/bomber/red, null, VENDOR_ITEM_REGULAR),
		list("Windbreaker, Brown", 12, /obj/item/clothing/suit/storage/windbreaker/windbreaker_brown, null, VENDOR_ITEM_REGULAR),
		list("Windbreaker, Grey", 12, /obj/item/clothing/suit/storage/windbreaker/windbreaker_gray, null, VENDOR_ITEM_REGULAR),
		list("Windbreaker, Green", 12, /obj/item/clothing/suit/storage/windbreaker/windbreaker_green, null, VENDOR_ITEM_REGULAR),
		list("Windbreaker, First Responder", 12, /obj/item/clothing/suit/storage/windbreaker/windbreaker_fr, null, VENDOR_ITEM_REGULAR),
		list("Windbreaker, Exploration", 12, /obj/item/clothing/suit/storage/windbreaker/windbreaker_covenant, null, VENDOR_ITEM_REGULAR),
		list("Black Suit Jacket", 12, /obj/item/clothing/suit/storage/jacket/marine/corporate/black, null, VENDOR_ITEM_REGULAR),
		list("Grey Suit Jacket", 12, /obj/item/clothing/suit/storage/jacket/marine/corporate/grey, null, VENDOR_ITEM_REGULAR),
		list("Brown Suit Jacket", 12, /obj/item/clothing/suit/storage/jacket/marine/corporate/brown, null, VENDOR_ITEM_REGULAR),
		list("Blue Suit Jacket", 12, /obj/item/clothing/suit/storage/jacket/marine/corporate/blue, null, VENDOR_ITEM_REGULAR),
		list("Formal Suit Jacket", 12, /obj/item/clothing/suit/storage/jacket/marine/corporate/formal, null, VENDOR_ITEM_REGULAR),
		list("Brown Vest", 12, /obj/item/clothing/suit/storage/jacket/marine/vest, null, VENDOR_ITEM_REGULAR),
		list("Tan Vest", 12, /obj/item/clothing/suit/storage/jacket/marine/vest/tan, null, VENDOR_ITEM_REGULAR),
		list("Grey Vest", 12, /obj/item/clothing/suit/storage/jacket/marine/vest/grey, null, VENDOR_ITEM_REGULAR),

		list("BACKPACK", 0, null, null, null),
		list("Satchel, Leather", 12, /obj/item/storage/backpack/satchel, null, VENDOR_ITEM_REGULAR),
		list("Satchel, Black Leather", 12, /obj/item/storage/backpack/satchel/black, null, VENDOR_ITEM_REGULAR),
		list("Satchel, Blue Leather", 12, /obj/item/storage/backpack/satchel/blue, null, VENDOR_ITEM_REGULAR),

		list("ARMBANDS", 0, null, null, null),
		list("Armband, Red", 8, /obj/item/clothing/accessory/armband, null, VENDOR_ITEM_REGULAR),
		list("Armband, Purple", 8, /obj/item/clothing/accessory/armband/science, null, VENDOR_ITEM_REGULAR),
		list("Armband, Yellow", 8, /obj/item/clothing/accessory/armband/engine, null, VENDOR_ITEM_REGULAR),
		list("Armband, Green", 8, /obj/item/clothing/accessory/armband/medgreen, null, VENDOR_ITEM_REGULAR),
		list("Armband, White", 8, /obj/item/clothing/accessory/armband/med, null, VENDOR_ITEM_REGULAR),
	)

/obj/structure/machinery/cm_vending/sorted/uniform_supply/squad_prep/marsoc/civilian
	name = "\improper Civilian Clothing Storage Unit"
	desc = "An unbranded vendor connected deep into this vessels storage unit. It looks to contain an entire host of various civilian and casual clothing."
	icon_state = "civilian_clothing"

GLOBAL_LIST_INIT(cm_vending_gear_engi_marsoc, list(
		list("HELMET (CHOOSE 1)", 0, null, null, null),
		list("M09 Custom Helmet", 0, /obj/item/clothing/head/helmet/marine/sof, MARINE_CAN_BUY_HELMET, VENDOR_ITEM_REGULAR),

		list("BACKPACK (CHOOSE 1)", 0, null, null, null),
		list("MARSOC Backpack", 0, /obj/item/storage/backpack/marine/marsoc, MARINE_CAN_BUY_BACKPACK, VENDOR_ITEM_REGULAR),

		list("ENGINEER SET (MANDATORY)", 0, null, null, null),
		list("Essential Engineer Set", 0, /obj/effect/essentials_set/marsoc, MARINE_CAN_BUY_ESSENTIALS, VENDOR_ITEM_MANDATORY),

		list("HANDHELD DEFENSE (CHOOSE 1)", 0, null, null, null),
		list("UA 42-F Sentry Flamer Case", 0, /obj/item/storage/box/guncase/heavy/sentry/flamer, MARINE_CAN_BUY_ATTACHMENT, VENDOR_ITEM_MANDATORY),
		list("21S Overclocked Tesla Coil", 0, /obj/item/defenses/handheld/tesla_coil/stun, MARINE_CAN_BUY_ATTACHMENT, VENDOR_ITEM_MANDATORY),

		list("EXPLOSIVE DISPERSAL ARMAMENT (CHOOSE 1)", 0, null, null, null),
		list("M79 Grenade Launcher (Sawnoff)", 0, /obj/item/weapon/gun/launcher/grenade/m81/m79/modified/sawnoff, MARINE_CAN_BUY_SECONDARY, VENDOR_ITEM_RECOMMENDED),

		list("EXPLOSIVES", 0, null, null, null),
		list("M40 HEDP High Explosive Packet (x3 grenades)", 5, /obj/item/storage/box/packet/high_explosive, null, VENDOR_ITEM_REGULAR),
		list("M40 HIDP Incendiary Packet (x3 grenades)", 5, /obj/item/storage/box/packet/incendiary, null, VENDOR_ITEM_REGULAR),
		list("M40 WPDP White Phosphorus Packet (x3 grenades)", 5, /obj/item/storage/box/packet/phosphorus, null, VENDOR_ITEM_REGULAR),
		list("M40 HSDP Smoke Packet (x3 grenades)", 5, /obj/item/storage/box/packet/smoke, null, VENDOR_ITEM_REGULAR),
		list("M20 Mine Box (x5 mines)", 5, /obj/item/storage/box/explosive_mines, null, VENDOR_ITEM_REGULAR),
		list("M40 MFHS Metal Foam Grenade", 5, /obj/item/explosive/grenade/metal_foam, null, VENDOR_ITEM_REGULAR),
		list("G2 Electroshock Grenade Packet (x3 grenades)",  5, /obj/item/storage/box/packet/sebb, null, VENDOR_ITEM_REGULAR),

		list("ENGINEERING SUPPLIES", 0, null, null, null),
		list("Nailgun Magazine", 3, /obj/item/ammo_magazine/smg/nailgun, null, VENDOR_ITEM_REGULAR),
		list("Airlock Circuit Board", 2, /obj/item/circuitboard/airlock, null, VENDOR_ITEM_REGULAR),
		list("APC Circuit Board", 2, /obj/item/circuitboard/apc, null, VENDOR_ITEM_REGULAR),
		list("Entrenching Tool (ET)", 1, /obj/item/tool/shovel/etool, null, VENDOR_ITEM_REGULAR),
		list("High-Capacity Power Cell", 5, /obj/item/cell/high, null, VENDOR_ITEM_REGULAR),
		list("Metal x10", 4, /obj/item/stack/sheet/metal/small_stack, null, VENDOR_ITEM_RECOMMENDED),
		list("Plasteel x10", 6, /obj/item/stack/sheet/plasteel/small_stack, null, VENDOR_ITEM_RECOMMENDED),
		list("Plastic Explosive", 4, /obj/item/explosive/plastic, null, VENDOR_ITEM_REGULAR),
		list("Breaching Charge", 3, /obj/item/explosive/plastic/breaching_charge, null, VENDOR_ITEM_RECOMMENDED),
		list("Sandbags x25", 5, /obj/item/stack/sandbags/half_stack, null, VENDOR_ITEM_RECOMMENDED),
		list("ES-11 Mobile Fuel Canister", 5, /obj/item/tool/weldpack/minitank, null, VENDOR_ITEM_REGULAR),
	))

/obj/structure/machinery/cm_vending/gear/engi/marsoc
	name = "\improper ColMarTech MARSOC Sapper Gear Rack"
	desc = "An automated gear rack for MARSOC Sappers."
	vendor_role = list(JOB_SQUAD_SAPPER_MARSOC)

/obj/structure/machinery/cm_vending/gear/engi/marsoc/get_listed_products(mob/user)
	return GLOB.cm_vending_gear_engi_marsoc

//------------CLOTHING VENDOR---------------

/obj/effect/essentials_set/marsoc
	spawned_gear_list = list(
		/obj/item/clothing/accessory/storage/tool_webbing/tactical,
		/obj/item/storage/pouch/tools/tactical/marsoc,
		/obj/item/storage/box/guncase/heavy/sentry,
		/obj/item/storage/backpack/marine/satchel/big,
		/obj/item/weapon/gun/smg/nailgun/compact/tactical,
		/obj/item/ammo_magazine/smg/nailgun,
		/obj/item/ammo_magazine/smg/nailgun,
	)

// RMC engi-vendor

/obj/structure/machinery/cm_vending/clothing/medic/marsoc
	name = "\improper ColMarTech MARSOC Medical Equipment Rack"
	desc = "An automated rack hooked up to a colossal storage of SARC standard-issue equipment."
	vendor_role = list(JOB_SQUAD_SARC_MARSOC)

GLOBAL_LIST_INIT(cm_vending_clothing_marsoc_medic, list(
		list("HELMET (CHOOSE 1)", 0, null, null, null),
		list("M09 Custom Helmet", 0, /obj/item/clothing/head/helmet/marine/sof, MARINE_CAN_BUY_HELMET, VENDOR_ITEM_REGULAR),

		list("ARMOR PAINT (CHOOSE 1)", 0, null, null, null),
		list("Red Cross Paint", 0, /obj/item/clothing/accessory/paint/medic, MARINE_CAN_BUY_PAINT, VENDOR_ITEM_RECOMMENDED),
		list("Cross Paint", 0, /obj/item/clothing/accessory/paint/cross, MARINE_CAN_BUY_PAINT, VENDOR_ITEM_RECOMMENDED),
		list("Target Paint", 0, /obj/item/clothing/accessory/paint/target, MARINE_CAN_BUY_PAINT, VENDOR_ITEM_RECOMMENDED),

		list("OVERWATCH & HUD EQUIPMENT (CHOOSE 1)", 0, null, null, null),
		list("Mark 4 Battle Medic sight (NVG)", 0, /obj/item/clothing/glasses/night/medhud/no_wallhacks, MARINE_CAN_BUY_GLASSES, VENDOR_ITEM_REGULAR),

		list("BACKPACK (CHOOSE 1)", 0, null, null, null),
		list("MARSOC Backpack", 0, /obj/item/storage/backpack/marine/marsoc, MARINE_CAN_BUY_BACKPACK, VENDOR_ITEM_REGULAR),
		list("Logistics IMP Backpack", 0, /obj/item/storage/backpack/marine/satchel/big, MARINE_CAN_BUY_BACKPACK, VENDOR_ITEM_RECOMMENDED),
		list("Medical Backpack", 0, /obj/item/storage/backpack/marine/medic, MARINE_CAN_BUY_BACKPACK, VENDOR_ITEM_REGULAR),
		list("Medical Satchel", 0, /obj/item/storage/backpack/marine/satchel/medic, MARINE_CAN_BUY_BACKPACK, VENDOR_ITEM_REGULAR),

		list("BELT (CHOOSE 1)", 0, null, null, null),
		list("M276 Lifesaver Bag", 0, /obj/item/storage/belt/medical/lifesaver, MARINE_CAN_BUY_BELT, VENDOR_ITEM_RECOMMENDED),
		list("M276 Medical Storage Rig", 0, /obj/item/storage/belt/medical, MARINE_CAN_BUY_BELT, VENDOR_ITEM_RECOMMENDED),

		list("POUCHES (CHOOSE 2)", 0, null, null, null),
		list("Tactical Medical Pouch", 0, /obj/item/storage/pouch/medical/socmed, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_RECOMMENDED),
		list("Autoinjector Pouch", 0, /obj/item/storage/pouch/autoinjector, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),
		list("Pressurized Reagent Canister Pouch (Bicaridine)", 0, /obj/item/storage/pouch/pressurized_reagent_canister/bicaridine, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),
		list("Pressurized Reagent Canister Pouch (Kelotane)", 0, /obj/item/storage/pouch/pressurized_reagent_canister/kelotane, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),
		list("Pressurized Reagent Canister Pouch (Tricordrazine)", 0, /obj/item/storage/pouch/pressurized_reagent_canister/tricordrazine, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),
		list("Vial Pouch (Full)", 0, /obj/item/storage/pouch/vials/full, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),

		list("SURGICAL EQUIPMENT (CHOOSE 1)", 0, null, null, null),
		list("Surgical Webbing Vest (Blue)", 0, /obj/item/clothing/accessory/storage/surg_vest/blue/equipped, MARINE_CAN_BUY_KIT, VENDOR_ITEM_RECOMMENDED),
		list("Surgical Webbing Vest (Green)", 0, /obj/item/clothing/accessory/storage/surg_vest/equipped, MARINE_CAN_BUY_KIT, VENDOR_ITEM_RECOMMENDED),
		list("Surgical Drop Pouch (Black)", 0, /obj/item/clothing/accessory/storage/surg_vest/drop_black/equipped, MARINE_CAN_BUY_KIT, VENDOR_ITEM_RECOMMENDED),
		list("Surgical Drop Pouch (Blue)", 0, /obj/item/clothing/accessory/storage/surg_vest/drop_blue/equipped, MARINE_CAN_BUY_KIT, VENDOR_ITEM_RECOMMENDED),
		list("Surgical Drop Pouch (Green)", 0, /obj/item/clothing/accessory/storage/surg_vest/drop_green/equipped, MARINE_CAN_BUY_KIT, VENDOR_ITEM_RECOMMENDED),

		list("ACCESSORIES (CHOOSE 1)", 0, null, null, null),
		list("M3 Pattern Webbing", 0, /obj/item/clothing/accessory/storage/webbing/m3, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Magazine Webbing", 0, /obj/item/clothing/accessory/storage/webbing/m3/mag, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Shotgun Shell Webbing", 0, /obj/item/clothing/accessory/storage/webbing/m3/shotgun, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
		list("M3 Pattern M40 Webbing", 0, /obj/item/clothing/accessory/storage/webbing/m3/m40, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Small Pouch Webbing", 0, /obj/item/clothing/accessory/storage/webbing/m3/small, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_RECOMMENDED),
		list("Shoulder Holster", 0, /obj/item/clothing/accessory/storage/holster, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
		list("Drop Pouch", 0, /obj/item/clothing/accessory/storage/droppouch, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
	))

/obj/structure/machinery/cm_vending/clothing/medic/marsoc/get_listed_products(mob/user)
	return GLOB.cm_vending_clothing_marsoc_medic

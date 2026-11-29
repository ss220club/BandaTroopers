/obj/item/weapon/gun/rifle/m41aMK1/marsoc
	name = "\improper M41B pulse rifle"
	desc = "A modified weapons platform based on the highly regarded M41A. Designed with additional attachment mounts to be more versatile, it ultimately never took off due to patent issues. A limited amount still float around due to back-stock."
	current_mag = null
	starting_attachment_types = null
	attachable_allowed = list(
		/obj/item/attachable/scope,
		/obj/item/attachable/scope/upp,
		/obj/item/attachable/scope/mini_iff,
		/obj/item/attachable/scope/mini,
		/obj/item/attachable/scope/mini/upp,
		/obj/item/attachable/reddot,
		/obj/item/attachable/reddot/upp,
		/obj/item/attachable/scope/mini/nsg23/rmc,
		/obj/item/attachable/reflex,
		/obj/item/attachable/flashlight,
		/obj/item/attachable/sling,
		/obj/item/attachable/magnetic_harness,
		/obj/item/attachable/attached_gun/flamer,
		/obj/item/attachable/attached_gun/shotgun,
		/obj/item/attachable/attached_gun/grenade/mk1,
		/obj/item/attachable/attached_gun/grenade/type71,
		/obj/item/attachable/attached_gun/grenade/nsg,
		/obj/item/attachable/attached_gun/flamer_nozzle,
		/obj/item/attachable/suppressor,
		/obj/item/attachable/extended_barrel,
		/obj/item/attachable/compensator,
		/obj/item/attachable/heavy_barrel,
		/obj/item/attachable/stock/rifle,
		/obj/item/attachable/attached_gun/extinguisher,
		/obj/item/attachable/verticalgrip,
		/obj/item/attachable/angledgrip,
		/obj/item/attachable/flashlight/grip,
		/obj/item/attachable/verticalgrip/upp,
		/obj/item/attachable/angledgrip/upp,
		/obj/item/attachable/flashlight/grip/upp,
		/obj/item/attachable/gyro,
		/obj/item/attachable/lasersight,
		/obj/item/attachable/lasersight/upp,
		/obj/item/attachable/bipod,
		/obj/item/attachable/burstfire_assembly,
		/obj/item/attachable/bayonet,
		/obj/item/attachable/bayonet/canc,
		/obj/item/attachable/stock/rifle,
		/obj/item/attachable/stock/rifle/collapsible,
	)

/obj/item/weapon/gun/rifle/m41aMK1/marsoc/modified
	name = "\improper M41B pulse rifle"
	desc = "A modified weapons platform based on the highly regarded M41A. Designed with additional attachment mounts to be more versatile, it ultimately never took off due to patent issues. A limited amount still float around due to back-stock."
	current_mag = /obj/item/ammo_magazine/rifle/m41aMK1/heap
	random_spawn_chance = 100
	random_rail_chance = 50
	random_spawn_rail = list(
		/obj/item/attachable/reddot,
		/obj/item/attachable/reflex,
		/obj/item/attachable/magnetic_harness,
		/obj/item/attachable/sling,
		/obj/item/attachable/scope/mini,
	)
	random_under_chance = 100
	random_spawn_under = list(
		/obj/item/attachable/attached_gun/grenade/mk1/preloaded,
		/obj/item/attachable/attached_gun/flamer,
		/obj/item/attachable/attached_gun/shotgun,
	)
	random_muzzle_chance = 50
	random_spawn_muzzle = list(
		/obj/item/attachable/suppressor,
		/obj/item/attachable/bayonet,
		/obj/item/attachable/extended_barrel,
		/obj/item/attachable/compensator,
	)
	random_stock_chance = 100
	random_spawn_stock = list(
		/obj/item/attachable/stock/rifle/collapsible,
		/obj/item/attachable/stock/rifle,
	)

/obj/item/weapon/gun/rifle/m46c/marsoc/set_gun_config_values()
	..()
	set_fire_delay(FIRE_DELAY_TIER_10)
	set_burst_delay(FIRE_DELAY_TIER_10)
	set_burst_amount(BURST_AMOUNT_TIER_2)
	accuracy_mult = BASE_ACCURACY_MULT + HIT_ACCURACY_MULT_TIER_4
	accuracy_mult_unwielded = BASE_ACCURACY_MULT - HIT_ACCURACY_MULT_TIER_8
	scatter = SCATTER_AMOUNT_TIER_8
	burst_scatter_mult = SCATTER_AMOUNT_TIER_8
	scatter_unwielded = SCATTER_AMOUNT_TIER_2
	damage_mult = BASE_BULLET_DAMAGE_MULT
	recoil_unwielded = RECOIL_AMOUNT_TIER_2
	fa_max_scatter = SCATTER_AMOUNT_TIER_8

/obj/item/weapon/gun/rifle/m46c/marsoc
	name = "\improper XM46A/2 pulse rifle"
	desc = "An experimental iteration of what was already a rarely utilized weapon, which of course drew interest from a few parties. The XM46A/2 was unfortunately designed upon the basis of its predecessor taking off, which it never did. This weapons platform exchanges its prowess of slinging rounds down range with something of arguably even greater value: The ability to customize almost every exterior feature of its chassis with attachments."
	starting_attachment_types = null
	attachable_allowed = list(
		/obj/item/attachable/scope,
		/obj/item/attachable/scope/upp,
		/obj/item/attachable/scope/mini_iff,
		/obj/item/attachable/scope/mini,
		/obj/item/attachable/scope/mini/upp,
		/obj/item/attachable/reddot,
		/obj/item/attachable/reddot/upp,
		/obj/item/attachable/scope/mini/nsg23/rmc,
		/obj/item/attachable/reflex,
		/obj/item/attachable/flashlight,
		/obj/item/attachable/sling,
		/obj/item/attachable/magnetic_harness,
		/obj/item/attachable/attached_gun/flamer,
		/obj/item/attachable/attached_gun/shotgun,
		/obj/item/attachable/attached_gun/grenade/mk1,
		/obj/item/attachable/attached_gun/grenade/type71,
		/obj/item/attachable/attached_gun/grenade/nsg,
		/obj/item/attachable/attached_gun/flamer_nozzle,
		/obj/item/attachable/suppressor,
		/obj/item/attachable/extended_barrel,
		/obj/item/attachable/compensator,
		/obj/item/attachable/heavy_barrel,
		/obj/item/attachable/stock/rifle,
		/obj/item/attachable/attached_gun/extinguisher,
		/obj/item/attachable/verticalgrip,
		/obj/item/attachable/angledgrip,
		/obj/item/attachable/flashlight/grip,
		/obj/item/attachable/verticalgrip/upp,
		/obj/item/attachable/angledgrip/upp,
		/obj/item/attachable/flashlight/grip/upp,
		/obj/item/attachable/gyro,
		/obj/item/attachable/lasersight,
		/obj/item/attachable/lasersight/upp,
		/obj/item/attachable/bipod,
		/obj/item/attachable/burstfire_assembly,
		/obj/item/attachable/bayonet,
		/obj/item/attachable/bayonet/canc,
		/obj/item/attachable/stock/rifle,
		/obj/item/attachable/stock/rifle/collapsible,
	)

/obj/item/weapon/gun/rifle/m46c/marsoc/unloaded
	current_mag = null

//-------------------------------------------------------
//MAR-40 AK CLONE //AK47 and FN FAL together as one.

/obj/item/weapon/gun/rifle/m16/no_attachments
	random_spawn_chance = 0

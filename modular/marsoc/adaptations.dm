// Preserve legacy SOF squads; expose the new MARSOC element separately.
/datum/squad/marine/marsoc
	squad_type = "Element"
	roundstart = TRUE
	active = TRUE
	locked = FALSE
	max_positions = 8
	squad_type_datum = /datum/squad_type/marsoc_element
	max_engineers = 1
	max_medics = 1
	max_smartgun = 1
	max_specialists = 1
	max_tl = 1
	max_leaders = 1

/obj/item/prop/helmetgarb/helmet_nvg/marsoc
	cell_max_charge = 9999999

/obj/item/weapon/gun/smg/m39/elite/pve
	flags_gun_features = GUN_AUTO_EJECTOR|GUN_CAN_POINTBLANK|GUN_AMMO_COUNTER|GUN_AUTO_EJECT_CASINGS

/obj/item/weapon/gun/launcher/grenade/m81/m79/modified
	valid_munitions = list(/obj/item/explosive/grenade)

/obj/item/weapon/gun/smg/fp9000/Initialize(mapload)
	attachable_allowed = attachable_allowed.Copy()
	attachable_allowed |= /obj/item/attachable/suppressor
	return ..()

/proc/is_marsoc_operator(mob/living/user)
	return user?.job in GLOB.ROLES_AI_MARSOC

/obj/structure/closet/secure_closet/marine_personal/marsoc
	squad_type = SQUAD_MRR

/datum/squad_type/marsoc_element
	role_comm_restore_titles = list(JOB_SQUAD_LEADER = "EL", JOB_SQUAD_TEAM_LEADER = "AEL", JOB_SQUAD_ENGI = "SPR", JOB_SQUAD_MEDIC = "ARC", JOB_SQUAD_SMARTGUN = "HWO", JOB_SQUAD_SPECIALIST = "SWO", JOB_SQUAD_MARINE = "ELM")

// Source PR routes the Styx crew to its own element before general USCM balancing.
/datum/authority/branch/role/proc/try_assign_marsoc_element(mob/living/carbon/human/human)
	if(get_active_ship_platoon_type() != /datum/squad/marine/marsoc || human.faction != FACTION_MARINE)
		return FALSE
	if(!(GET_DEFAULT_ROLE(human.job) in list(JOB_SQUAD_LEADER, JOB_SQUAD_TEAM_LEADER, JOB_SQUAD_MEDIC, JOB_SQUAD_ENGI, JOB_SQUAD_SMARTGUN, JOB_SQUAD_SPECIALIST, JOB_SQUAD_MARINE)))
		return FALSE
	var/datum/squad/marine/marsoc/element = squads_by_type[/datum/squad/marine/marsoc]
	if(!element)
		return FALSE
	return element.put_marine_in_squad(human)

/datum/squad/marine/marsoc/put_marine_in_squad(mob/living/carbon/human/human, obj/item/card/id/card)
	. = ..()
	if(. && GET_DEFAULT_ROLE(human.job) != JOB_SQUAD_LEADER && human.assigned_fireteam != "SQ1")
		assign_fireteam("SQ1", human)

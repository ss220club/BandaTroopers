/datum/equipment_preset/uscm/pfc/marsoc
	name = "MARSOC Element Member"
	flags = EQUIPMENT_PRESET_START_OF_ROUND|EQUIPMENT_PRESET_MARINE

	access = list(ACCESS_MARINE_PREP)
	languages = list(LANGUAGE_ENGLISH, LANGUAGE_TSL)
	assignment = JOB_SQUAD_ELEMENT_MEMBER_MARSOC
	rank = JOB_SQUAD_ELEMENT_MEMBER_MARSOC
	paygrades = list(PAY_SHORT_ME3 = JOB_PLAYTIME_TIER_0)
	role_comm_title = "ELM"
	skills = /datum/skills/marsoc
	minimap_icon = "private"

//*****************************************************************************************************/

/datum/equipment_preset/uscm/sg/marsoc
	name = "MARSOC Heavy Weapons Operator"
	flags = EQUIPMENT_PRESET_START_OF_ROUND|EQUIPMENT_PRESET_MARINE

	access = list(ACCESS_MARINE_PREP, ACCESS_MARINE_SMARTPREP)
	languages = list(LANGUAGE_ENGLISH, LANGUAGE_TSL)
	assignment = JOB_SQUAD_HEAVY_WEAPONS_OPERATOR_MARSOC
	rank = JOB_SQUAD_HEAVY_WEAPONS_OPERATOR_MARSOC
	paygrades = list(PAY_SHORT_ME4 = JOB_PLAYTIME_TIER_0)
	role_comm_title = "HWO"
	skills = /datum/skills/marsoc
	minimap_icon = "smartgunner"

//*****************************************************************************************************/

/datum/equipment_preset/uscm/spec/marsoc
	name = "MARSOC Special Weapons Operator"
	flags = EQUIPMENT_PRESET_START_OF_ROUND|EQUIPMENT_PRESET_MARINE

	access = list(ACCESS_MARINE_PREP, ACCESS_MARINE_SPECPREP)
	languages = list(LANGUAGE_ENGLISH, LANGUAGE_TSL)
	assignment = JOB_SQUAD_SPECIAL_WEAPONS_OPERATOR_MARSOC
	rank = JOB_SQUAD_SPECIAL_WEAPONS_OPERATOR_MARSOC
	paygrades = list(PAY_SHORT_ME4 = JOB_PLAYTIME_TIER_0)
	role_comm_title = "SWO"
	skills = /datum/skills/marsoc
	minimap_icon = "spec"

//*****************************************************************************************************/

/datum/equipment_preset/uscm/medic/marsoc
	name = "MARSOC SARC"
	flags = EQUIPMENT_PRESET_START_OF_ROUND|EQUIPMENT_PRESET_MARINE

	access = list(ACCESS_MARINE_PREP, ACCESS_MARINE_MEDPREP, ACCESS_MARINE_MEDBAY)
	languages = list(LANGUAGE_ENGLISH, LANGUAGE_TSL)
	assignment = JOB_SQUAD_SARC_MARSOC
	rank = JOB_SQUAD_SARC_MARSOC
	paygrades = list(PAY_SHORT_ME5 = JOB_PLAYTIME_TIER_0)
	role_comm_title = "ARC"
	skills = /datum/skills/marsoc/medic
	minimap_icon = "medic"

//*****************************************************************************************************/

/datum/equipment_preset/uscm/tl/marsoc
	name = "MARSOC Assistant Element Lead"
	flags = EQUIPMENT_PRESET_EXTRA|EQUIPMENT_PRESET_MARINE

	access = list(ACCESS_MARINE_PREP, ACCESS_MARINE_TL_PREP, ACCESS_MARINE_DROPSHIP)
	languages = list(LANGUAGE_ENGLISH, LANGUAGE_TSL)
	assignment = JOB_SQUAD_ASSISTANT_ELEMENT_LEAD_MARSOC
	rank = JOB_SQUAD_ASSISTANT_ELEMENT_LEAD_MARSOC
	paygrades = list(PAY_SHORT_ME6 = JOB_PLAYTIME_TIER_0)
	role_comm_title = "AEL"
	skills = /datum/skills/marsoc/assist_lead
	minimap_icon = "tl"

/*****************************************************************************************************/

/datum/equipment_preset/uscm/engineer/marsoc
	name = "MARSOC Sapper"
	flags = EQUIPMENT_PRESET_EXTRA|EQUIPMENT_PRESET_MARINE

	access = list(ACCESS_MARINE_PREP, ACCESS_MARINE_ENGPREP, ACCESS_CIVILIAN_ENGINEERING)
	languages = list(LANGUAGE_ENGLISH, LANGUAGE_TSL)
	assignment = JOB_SQUAD_SAPPER_MARSOC
	rank = JOB_SQUAD_SAPPER_MARSOC
	paygrades = list(PAY_SHORT_ME5 = JOB_PLAYTIME_TIER_0)
	role_comm_title = "SPR"
	skills = /datum/skills/marsoc/engineer

	minimap_icon = "engi"

//*****************************************************************************************************/

/datum/equipment_preset/uscm/leader/marsoc
	name = "MARSOC Element Lead"
	flags = EQUIPMENT_PRESET_EXTRA|EQUIPMENT_PRESET_MARINE
	access = list(ACCESS_MARINE_PREP, ACCESS_MARINE_LEADER, ACCESS_MARINE_DROPSHIP)
	languages = list(LANGUAGE_ENGLISH, LANGUAGE_TSL)
	assignment = JOB_SQUAD_ELEMENT_LEADER_MARSOC
	rank = JOB_SQUAD_ELEMENT_LEADER_MARSOC
	paygrades = list(PAY_SHORT_ME7 = JOB_PLAYTIME_TIER_0)
	role_comm_title = "EL"
	minimum_age = 27
	skills = /datum/skills/marsoc/leader
	minimap_icon = "soctl"

//*****************************************************************************************************/
// ERT members that spawn with full gear from DEFCON

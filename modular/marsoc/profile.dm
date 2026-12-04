/datum/modular_ship_platoon_profile/marsoc
	platoon_type = /datum/squad/marine/marsoc

/datum/modular_ship_platoon_profile/marsoc/initialize_profile()
	platoon_label = SQUAD_MRR
	family_types = list(/datum/squad/marine/marsoc)
	role_mappings = list(
		/datum/job/marine/leader/ai/marsoc = JOB_SQUAD_LEADER,
		/datum/job/marine/tl/ai/marsoc = JOB_SQUAD_TEAM_LEADER,
		/datum/job/marine/medic/ai/marsoc = JOB_SQUAD_MEDIC,
		/datum/job/marine/engineer/ai/marsoc = JOB_SQUAD_ENGI,
		/datum/job/marine/smartgunner/ai/marsoc = JOB_SQUAD_SMARTGUN,
		/datum/job/marine/specialist/ai/marsoc = JOB_SQUAD_SPECIALIST,
		/datum/job/marine/standard/ai/marsoc = JOB_SQUAD_MARINE,
	)
	lowpop_roles = GLOB.ROLES_AI_MARSOC
	distress_roles = lowpop_roles + GLOB.ROLES_GROUND
	preview_presets = list(
		JOB_SQUAD_LEADER = /datum/equipment_preset/uscm/leader/marsoc,
		JOB_SQUAD_ELEMENT_LEADER_MARSOC = /datum/equipment_preset/uscm/leader/marsoc,
		JOB_SQUAD_TEAM_LEADER = /datum/equipment_preset/uscm/tl/marsoc,
		JOB_SQUAD_ASSISTANT_ELEMENT_LEAD_MARSOC = /datum/equipment_preset/uscm/tl/marsoc,
		JOB_SQUAD_MEDIC = /datum/equipment_preset/uscm/medic/marsoc,
		JOB_SQUAD_SARC_MARSOC = /datum/equipment_preset/uscm/medic/marsoc,
		JOB_SQUAD_ENGI = /datum/equipment_preset/uscm/engineer/marsoc,
		JOB_SQUAD_SAPPER_MARSOC = /datum/equipment_preset/uscm/engineer/marsoc,
		JOB_SQUAD_SMARTGUN = /datum/equipment_preset/uscm/sg/marsoc,
		JOB_SQUAD_HEAVY_WEAPONS_OPERATOR_MARSOC = /datum/equipment_preset/uscm/sg/marsoc,
		JOB_SQUAD_SPECIALIST = /datum/equipment_preset/uscm/spec/marsoc,
		JOB_SQUAD_SPECIAL_WEAPONS_OPERATOR_MARSOC = /datum/equipment_preset/uscm/spec/marsoc,
		JOB_SQUAD_MARINE = /datum/equipment_preset/uscm/pfc/marsoc,
		JOB_SQUAD_ELEMENT_MEMBER_MARSOC = /datum/equipment_preset/uscm/pfc/marsoc,
	)
	cryo_reinforcement_titles = list(
		JOB_SQUAD_LEADER = JOB_SQUAD_ELEMENT_LEADER_MARSOC,
		JOB_SQUAD_TEAM_LEADER = JOB_SQUAD_ASSISTANT_ELEMENT_LEAD_MARSOC,
		JOB_SQUAD_MEDIC = JOB_SQUAD_SARC_MARSOC,
		JOB_SQUAD_ENGI = JOB_SQUAD_SAPPER_MARSOC,
		JOB_SQUAD_SMARTGUN = JOB_SQUAD_HEAVY_WEAPONS_OPERATOR_MARSOC,
		JOB_SQUAD_SPECIALIST = JOB_SQUAD_SPECIAL_WEAPONS_OPERATOR_MARSOC,
		JOB_SQUAD_MARINE = JOB_SQUAD_ELEMENT_MEMBER_MARSOC,
	)
	cryo_reinforcement_presets = list(
		JOB_SQUAD_LEADER = /datum/equipment_preset/uscm/leader/marsoc,
		JOB_SQUAD_TEAM_LEADER = /datum/equipment_preset/uscm/tl/marsoc,
		JOB_SQUAD_MEDIC = /datum/equipment_preset/uscm/medic/marsoc,
		JOB_SQUAD_ENGI = /datum/equipment_preset/uscm/engineer/marsoc,
		JOB_SQUAD_SMARTGUN = /datum/equipment_preset/uscm/sg/marsoc,
		JOB_SQUAD_SPECIALIST = /datum/equipment_preset/uscm/spec/marsoc,
		JOB_SQUAD_MARINE = /datum/equipment_preset/uscm/pfc/marsoc,
	)

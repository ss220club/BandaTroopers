/datum/modular_ship_platoon_profile/warhammer/initialize_profile()
	role_mappings = GLOB.platoon_to_jobs[platoon_type]
	lowpop_roles = GLOB.platoon_to_role_list[platoon_type]
	distress_roles = lowpop_roles + GLOB.ROLES_GROUND
	manifest_picture = /atom/movable/screen/text/screen_text/picture/starting/imperial
	intro_picture = /atom/movable/screen/text/screen_text/picture/imperial_guard
	if(platoon_type == /datum/squad/marine/imperial)
		family_types = list(/datum/squad/marine/imperial, /datum/squad/marine/imperial/secondary)
		family_secondary_types = list(/datum/squad/marine/imperial/secondary)
		platoon_label = SQUAD_IMPPLT
		preview_presets = list(
			JOB_SQUAD_LEADER = /datum/equipment_preset/imperial_guard/sl,
			JOB_IMPPLAT_LEADER = /datum/equipment_preset/imperial_guard/sl,
			JOB_SQUAD_TEAM_LEADER = /datum/equipment_preset/imperial_guard/guardsman/tl,
			JOB_IMPPLAT_FTL = /datum/equipment_preset/imperial_guard/guardsman/tl,
			JOB_SQUAD_MEDIC = /datum/equipment_preset/imperial_guard/medicae,
			JOB_IMPPLAT_MEDICAE = /datum/equipment_preset/imperial_guard/medicae,
			JOB_SQUAD_RTO = /datum/equipment_preset/imperial_guard/vox_operator,
			JOB_IMPPLAT_VOX = /datum/equipment_preset/imperial_guard/vox_operator,
			JOB_SQUAD_MARINE = /datum/equipment_preset/imperial_guard/guardsman,
			JOB_IMPPLAT_STANDARD = /datum/equipment_preset/imperial_guard/guardsman,
			JOB_SQUAD_SPECIALIST = /datum/equipment_preset/imperial_guard/specialist/plasma,
			JOB_IMPPLAT_SPECIALIST = /datum/equipment_preset/imperial_guard/specialist/plasma,
		)
	else
		family_types = list(/datum/squad/marine/stormtrooper, /datum/squad/marine/stormtrooper/secondary)
		family_secondary_types = list(/datum/squad/marine/stormtrooper/secondary)
		platoon_label = SQUAD_STRMPLT
		preview_presets = list(
			JOB_SQUAD_LEADER = /datum/equipment_preset/stormtrooper/rifleman/sl,
			JOB_STRMPLAT_LEADER = /datum/equipment_preset/stormtrooper/rifleman/sl,
			JOB_SQUAD_TEAM_LEADER = /datum/equipment_preset/stormtrooper/rifleman/tl,
			JOB_STRMPLAT_FTL = /datum/equipment_preset/stormtrooper/rifleman/tl,
			JOB_SQUAD_MEDIC = /datum/equipment_preset/stormtrooper/rifleman/medicae,
			JOB_STRMPLAT_MEDICAE = /datum/equipment_preset/stormtrooper/rifleman/medicae,
			JOB_SQUAD_MARINE = /datum/equipment_preset/stormtrooper/rifleman,
			JOB_STRMPLAT_STANDARD = /datum/equipment_preset/stormtrooper/rifleman,
			JOB_SQUAD_SPECIALIST = /datum/equipment_preset/stormtrooper/rifleman/volleygunner,
			JOB_STRMPLAT_SPECIALIST = /datum/equipment_preset/stormtrooper/rifleman/volleygunner,
		)

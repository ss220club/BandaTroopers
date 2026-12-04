/datum/job/marine/specialist/ai/marsoc/get_total_positions(latejoin = 0)
	return latejoin ? total_positions : spawn_positions

/datum/job/marine/specialist/ai/marsoc
	title = JOB_SQUAD_SPECIAL_WEAPONS_OPERATOR_MARSOC
	disp_title = JOB_SQUAD_SPECIAL_WEAPONS_OPERATOR_MARSOC
	total_positions = 1
	spawn_positions = 1
	gear_preset = /datum/equipment_preset/uscm/spec/marsoc
	job_options = list(null)

/obj/effect/landmark/start/marine/spec/marsoc
	name = JOB_SQUAD_SPECIAL_WEAPONS_OPERATOR_MARSOC
	squad = SQUAD_MRR
	job = /datum/job/marine/specialist/ai/marsoc

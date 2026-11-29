/datum/job/marine/smartgunner/ai/marsoc
	title = JOB_SQUAD_HEAVY_WEAPONS_OPERATOR_MARSOC
	disp_title = JOB_SQUAD_HEAVY_WEAPONS_OPERATOR_MARSOC
	total_positions = 1
	spawn_positions = 1
	gear_preset = /datum/equipment_preset/uscm/sg/marsoc
	job_options = list(null)

/obj/effect/landmark/start/marine/smartgunner/marsoc
	name = JOB_SQUAD_HEAVY_WEAPONS_OPERATOR_MARSOC
	squad = SQUAD_MRR
	job = /datum/job/marine/smartgunner/ai/marsoc

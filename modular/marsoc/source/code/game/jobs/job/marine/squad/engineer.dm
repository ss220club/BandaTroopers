/datum/job/marine/engineer/ai/marsoc
	title = JOB_SQUAD_SAPPER_MARSOC
	disp_title = JOB_SQUAD_SAPPER_MARSOC
	total_positions = 1
	spawn_positions = 1
	gear_preset = /datum/equipment_preset/uscm/engineer/marsoc
	job_options = list(null)

/obj/effect/landmark/start/marine/engineer/marsoc
	name = JOB_SQUAD_SAPPER_MARSOC
	squad = SQUAD_MRR
	job = /datum/job/marine/engineer/ai/marsoc

//Having to add a /ai subtype before the /rmc one, might as well make it viable for use

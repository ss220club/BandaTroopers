/datum/job/marine/leader/ai/marsoc
	title = JOB_SQUAD_ELEMENT_LEADER_MARSOC
	disp_title = JOB_SQUAD_ELEMENT_LEADER_MARSOC
	total_positions = 1
	spawn_positions = 1
	gear_preset = /datum/equipment_preset/uscm/leader/marsoc
	job_options = list(null)

/obj/effect/landmark/start/marine/leader/marsoc
	name = JOB_SQUAD_ELEMENT_LEADER_MARSOC
	squad = SQUAD_MRR
	job = /datum/job/marine/leader/ai/marsoc

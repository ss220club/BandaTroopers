/datum/job/marine/standard/ai/marsoc
	title = JOB_SQUAD_ELEMENT_MEMBER_MARSOC
	disp_title = JOB_SQUAD_ELEMENT_MEMBER_MARSOC
	total_positions = 2
	spawn_positions = 2
	gear_preset = /datum/equipment_preset/uscm/pfc/marsoc
	job_options = list(null)

/obj/effect/landmark/start/marine/marsoc
	name = JOB_SQUAD_ELEMENT_MEMBER_MARSOC
	squad = SQUAD_MRR
	job = /datum/job/marine/standard/ai/marsoc

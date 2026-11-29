/datum/job/marine/standard/ai/imperial
	title = JOB_IMPPLAT_STANDARD
	disp_title = JOB_IMPPLAT_STANDARD
	gear_preset = /datum/equipment_preset/uscm/imperial
	job_options = null
	total_positions = 4
	spawn_positions = 4
	supervisors = "the squad leader and team leader"
	entry_message_body = "You are a rank and file guardsman of the Astra Militarum, better known as the Imperial Guard. You are the frontlines of the imperium, easily disposable and trained just enough to only die within a few hours of your deployment on average. Glory to the Imperium of Man!</b>"
	prime_priority = FALSE


/obj/effect/landmark/start/marine/imperial
	name = JOB_IMPPLAT_STANDARD
	squad = SQUAD_IMPPLT
	job = /datum/job/marine/standard/ai/imperial


/datum/job/marine/standard/ai/vox
	total_positions = 1
	spawn_positions = 1
	title = JOB_IMPPLAT_VOX
	disp_title = JOB_IMPPLAT_VOX
	gear_preset = /datum/equipment_preset/uscm/imperial/vox
	job_options = list(null)
	supervisors = "the squad leader"
	entry_message_body = "You are a vox operator of the Astra Militarum, better known as the Imperial Guard. Second in command of the average squad, the Vox Operator is in charge of communication between the overall platoon element and the squad.</b>"

	prime_priority = FALSE


/obj/effect/landmark/start/marine/vox
	name = JOB_IMPPLAT_VOX
	squad = SQUAD_IMPPLT
	job = /datum/job/marine/standard/ai/vox


/datum/job/marine/standard/ai/stormtrooper
	title = JOB_STRMPLAT_STANDARD
	disp_title = JOB_STRMPLAT_STANDARD
	gear_preset = /datum/equipment_preset/uscm/stormtrooper
	job_options = null
	total_positions = 4
	spawn_positions = 4
	supervisors = "the squad leader and team leader"
	entry_message_body = "You are a standard soldier of some of the Astra Militarum's best, the Stormtroopers. You are the elite among the standard unaugmented human soldiers that the Imperium has to offer, and are expected to complete the objectives no matter the cost. Glory to the Imperium of Man!</b>"
	prime_priority = FALSE


/obj/effect/landmark/start/marine/stormtrooper
	name = JOB_STRMPLAT_STANDARD
	squad = SQUAD_STRMPLT
	job = /datum/job/marine/standard/ai/stormtrooper

#undef CPL_VARIANT
#undef LCPL_VARIANT
#undef PFC_VARIANT
#undef SR_PVT_VARIANT
#undef PVT_VARIANT

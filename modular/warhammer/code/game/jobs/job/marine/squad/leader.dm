/datum/job/marine/leader/ai/imperial
	title = JOB_IMPPLAT_LEADER
	disp_title = JOB_IMPPLAT_LEADER
	gear_preset = /datum/equipment_preset/uscm/imperial/sl
	job_options = null
	supervisors = "high command"
	entry_message_body = "You are a squad leader of the Astra Militarum, better known as the Imperial Guard. You are responsible for your imperial guard squad, who are the first and last line of defence for the Imperium.</b>"


/obj/effect/landmark/start/marine/leader/imperial
	name = JOB_IMPPLAT_LEADER
	squad = SQUAD_IMPPLT
	job = /datum/job/marine/leader/ai/imperial


/datum/job/marine/leader/ai/stormtrooper
	title = JOB_STRMPLAT_LEADER
	disp_title = JOB_STRMPLAT_LEADER
	gear_preset = /datum/equipment_preset/uscm/stormtrooper/sl
	job_options = null
	supervisors = "high command"
	entry_message_body = "You are a squad leader of some of the Astra Militarum's best, the Stormtroopers. You are responsible for your squad, and the mission at hand.</b>"


/obj/effect/landmark/start/marine/leader/stormtrooper
	name = JOB_STRMPLAT_LEADER
	squad = SQUAD_STRMPLT
	job = /datum/job/marine/leader/ai/stormtrooper

#undef MSSGT_VARIANT
#undef GYSGT_VARIANT
#undef SGTMJR_VARIANT
#undef SSGT_VARIANT
#undef SRSGT_VARIANT

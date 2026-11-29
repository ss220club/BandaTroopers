/datum/emote/living/carbon/human/warcry/proc/get_warhammer_warcry_sound(mob/living/user)
	if(!ishumansynth_strict(user) || user.faction != FACTION_IMPERIAL_GUARD)
		return
	var/mob/living/carbon/human/guard = user
	if(guard.job == JOB_IMP_CMR)
		return pick('modular/warhammer/sound/forward-you-dogs-to-victory.mp3', 'modular/warhammer/sound/press-the-attack-you-dogs.mp3')
	return 'modular/warhammer/sound/for_the_emperor.mp3'

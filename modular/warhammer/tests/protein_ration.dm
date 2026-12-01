#ifdef UNIT_TESTS
/datum/unit_test/protein_ration_type4
#ifdef PROTEIN_RATION_TESTS
	focus = TRUE
#endif

/datum/unit_test/protein_ration_type4/Run()
	var/mob/living/carbon/human/eater = allocate(/mob/living/carbon/human)
	var/obj/item/reagent_container/food/snacks/protein_ration_type4/ration = allocate(/obj/item/reagent_container/food/snacks/protein_ration_type4)
	eater.put_in_hands(ration)
	var/turf/floor = get_turf(eater)
	var/list/wrappers_before = list()
	for(var/obj/item/trash/protein_ration_type4/wrapper in floor)
		wrappers_before += wrapper
	for(var/stage in 1 to 2)
		if(!ration.package)
			TEST_FAIL("Ration became edible before the second tear")
		if(ration.attack(eater, eater))
			TEST_FAIL("Wrapped ration could be eaten")
		ration.attack_self(eater)
		if((ration.reagents.total_volume) != (30))
			TEST_FAIL("Opening consumed food")
		if((ration.loc) != (eater))
			TEST_FAIL("Opening removed the ration from its owner's hand")
		var/list/new_wrappers = list()
		for(var/obj/item/trash/protein_ration_type4/wrapper in floor)
			if(!(wrapper in wrappers_before))
				new_wrappers += wrapper
		if((length(new_wrappers)) != (stage == 2 ? 1 : 0))
			TEST_FAIL("Wrapper must fall only on the second tear")
		if(stage == 2)
			for(var/obj/item/trash/protein_ration_type4/wrapper in new_wrappers)
				if(!(wrapper.icon_state in icon_states(wrapper.icon)))
					TEST_FAIL("Wrapper sprite missing")
				qdel(wrapper)
	if(ration.package)
		TEST_FAIL("Unwrapped ration is still inedible")
	if((ration.icon_state) != ("shit"))
		TEST_FAIL("Unwrapped ration does not use the bare bar sprite")
	if((ration.opening_stage) != (2))
		TEST_FAIL("Opening did not complete in two activations")
	for(var/state in list("shitbrick", "shitbrick_o", "shitbrick_e", "shit"))
		if(!(state in icon_states(ration.icon)))
			TEST_FAIL("Supplied ration sprite [state] missing")
	for(var/hand in list(WEAR_L_HAND, WEAR_R_HAND))
		if(!(ration.get_icon_state(eater, hand) in icon_states(ration.item_icons[hand])))
			TEST_FAIL("Ration hand sprite missing")
#endif

/obj/item/reagent_container/food/snacks/protein_ration_type4
	name = "Протеиновый паёк тип 4"
	desc = "Плотный питательный батончик в прочной упаковке. На вкус — как крахмал."
	icon = 'modular/warhammer/icons/shitbrick.dmi'
	icon_state = "shitbrick"
	item_state = "candy"
	w_class = SIZE_SMALL
	flags_atom = FPRINT
	package = TRUE
	bitesize = 5
	/// Zero is sealed, one is partially opened, two is ready to eat.
	var/opening_stage = 0

/obj/item/reagent_container/food/snacks/protein_ration_type4/Initialize()
	. = ..()
	reagents.add_reagent("nutriment", 30)

/obj/item/reagent_container/food/snacks/protein_ration_type4/attack_self(mob/user)
	if(!package)
		return ..()
	if(loc != user || user.is_mob_incapacitated())
		return

	playsound(loc, 'sound/effects/pageturn2.ogg', 15, TRUE)
	opening_stage++
	if(opening_stage == 1)
		icon_state = "shitbrick_o"
		to_chat(user, SPAN_NOTICE("Вы надрываете упаковку пайка. Нужно оторвать оставшуюся часть."))
	else
		package = FALSE
		icon_state = "shit"
		new /obj/item/trash/protein_ration_type4(get_turf(user))
		to_chat(user, SPAN_NOTICE("Вы снимаете остаток упаковки. Обёртка падает на пол, оставляя батончик в руке."))
	update_icon()

/obj/item/reagent_container/food/snacks/protein_ration_type4/attackby(obj/item/tool, mob/user)
	if(package && istype(tool, /obj/item/tool/kitchen/utensil))
		to_chat(user, SPAN_WARNING("Сначала полностью снимите упаковку."))
		return
	return ..()

/obj/item/reagent_container/food/snacks/protein_ration_type4/On_Consume(mob/eater)
	to_chat(eater, SPAN_NOTICE("Паёк на вкус как крахмал."))
	return ..()

/obj/item/trash/protein_ration_type4
	name = "Обёртка от протеинового пайка"
	desc = "Пустая обёртка от протеинового пайка тип 4."
	icon = 'modular/warhammer/icons/shitbrick.dmi'
	icon_state = "shitbrick_e"
	item_state = "paper"
	item_icons = list(
		WEAR_L_HAND = 'icons/mob/humans/onmob/items_lefthand_0.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/items_righthand_0.dmi',
	)

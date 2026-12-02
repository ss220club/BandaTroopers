/// Bounded planner: each job is one directed edge, never a filled rectangle.
/datum/dima_bot/proc/plan_fortifications(turf/anchor, facing)
	var/list/jobs = list()
	if(!anchor)
		return jobs
	var/area/room = get_area(anchor)
	if(room.ceiling == CEILING_NONE)
		for(var/direction in GLOB.cardinals)
			for(var/offset in -2 to 2)
				var/turf/tile = locate(anchor.x + (direction == EAST ? 2 : direction == WEST ? -2 : offset), anchor.y + (direction == NORTH ? 2 : direction == SOUTH ? -2 : offset), anchor.z)
				if(buildable_edge(tile, direction))
					jobs += list(list("tile" = tile, "dir" = direction, "gate" = direction == facing && offset == 0))
		return jobs
	var/list/queue = list(anchor)
	var/list/visited = list(anchor)
	var/list/edges = list()
	var/index = 1
	while(index <= length(queue) && index <= 169 && length(jobs) < 24)
		var/turf/tile = queue[index++]
		for(var/direction in GLOB.cardinals)
			var/turf/next = get_step(tile, direction)
			if(!next || get_dist(next, anchor) > 6 || !istype(next, /turf/open) || next.density || istype(next, /turf/open/space))
				continue
			var/obj/structure/machinery/door/door = locate() in next
			var/area/next_room = get_area(next)
			var/turf/left_side = get_step(next, turn(direction, 90))
			var/turf/right_side = get_step(next, turn(direction, -90))
			var/narrow_opening = left_side?.density && right_side?.density
			if(door || narrow_opening || next_room != room || next_room.ceiling == CEILING_NONE)
				var/key = "[REF(tile)]-[direction]"
				if(!(key in edges) && buildable_edge(tile, direction))
					edges += key
					jobs += list(list("tile" = tile, "dir" = direction, "gate" = !!door))
				continue
			if(!(next in visited) && length(queue) < 169)
				visited += next
				queue += next
	// A room larger than the bounded flood gets a single local fallback line.
	if(!length(jobs) && length(queue) >= 169)
		for(var/offset in -2 to 2)
			var/turf/tile = locate(anchor.x + (facing & (NORTH|SOUTH) ? offset : facing == EAST ? 2 : -2), anchor.y + (facing & (EAST|WEST) ? offset : facing == NORTH ? 2 : -2), anchor.z)
			if(buildable_edge(tile, facing))
				jobs += list(list("tile" = tile, "dir" = facing, "gate" = offset == 0))
	return jobs

/datum/dima_bot/proc/buildable_edge(turf/open/tile, direction)
	if(!istype(tile) || (locate(/obj/structure/blocker/anti_cade) in tile) || tile.density || !tile.allow_construction || istype(tile, /turf/open/space))
		return FALSE
	for(var/atom/movable/obstacle in tile)
		if(istype(obstacle, /obj/structure/barricade) && obstacle.dir == direction)
			return FALSE
		if(obstacle.density && !(obstacle.flags_atom & ON_BORDER))
			return FALSE
	var/turf/adjacent = get_step(tile, direction)
	if(!istype(adjacent, /turf/open) || adjacent.density)
		return FALSE
	for(var/obj/structure/barricade/other in adjacent)
		if(other.dir == turn(direction, 180))
			return FALSE
	return TRUE

/datum/dima_bot/proc/material_amount(material_type)
	var/total = 0
	for(var/obj/item/stack/stack in owned_items())
		if(istype(stack, material_type))
			total += stack.amount
	return total

/datum/dima_bot/proc/build_material(gate)
	if(material_amount(/obj/item/stack/sheet/metal) >= (gate ? 6 : 4))
		return /obj/item/stack/sheet/metal
	if(material_amount(/obj/item/stack/sheet/plasteel) >= (gate ? 8 : 6))
		return /obj/item/stack/sheet/plasteel
	if(material_amount(/obj/item/stack/sandbags) >= 5)
		return /obj/item/stack/sandbags

/// No sleep between final validation, material consumption and creation.
/datum/dima_bot/proc/build_edge(list/job)
	var/turf/tile = job["tile"]
	var/direction = job["dir"]
	if(!bot || QDELETED(bot) || get_dist(bot, tile) > 1 || !buildable_edge(tile, direction) || MODE_HAS_TOGGLEABLE_FLAG(MODE_NO_MAKE_BARRICADES))
		return FALSE
	var/material = build_material(job["gate"])
	if(!material)
		return FALSE
	var/cost = material == /obj/item/stack/sandbags ? 5 : material == /obj/item/stack/sheet/metal ? (job["gate"] ? 6 : 4) : (job["gate"] ? 8 : 6)
	var/remaining = cost
	for(var/obj/item/stack/stack in owned_items())
		if(!istype(stack, material))
			continue
		var/used = min(remaining, stack.amount)
		stack.use(used)
		remaining -= used
		if(!remaining)
			break
	var/obj/structure/barricade/built
	if(material == /obj/item/stack/sandbags)
		built = new /obj/structure/barricade/sandbags(tile, bot, direction, 5)
	else
		var/barricade_type = material == /obj/item/stack/sheet/metal ? (job["gate"] ? /obj/structure/barricade/plasteel/metal : /obj/structure/barricade/metal) : (job["gate"] ? /obj/structure/barricade/plasteel : /obj/structure/barricade/metal/plasteel)
		built = new barricade_type(tile)
		built.setDir(direction)
		if(istype(built, /obj/structure/barricade/plasteel))
			var/obj/structure/barricade/plasteel/folding = built
			if(folding.closed)
				folding.open(folding)
		built.add_fingerprint(bot)
	return TRUE

/datum/dima_bot/proc/construction_step()
	set waitfor = FALSE
	if(working || order != "build")
		return
	if(build_index > length(build_plan))
		finish_work("Оборона готова. Больше проходов не вижу.")
		return
	var/list/job = build_plan[build_index]
	var/turf/tile = job["tile"]
	if(!buildable_edge(tile, job["dir"]))
		build_index++
		return
	if(!build_material(job["gate"]))
		finish_work("Материалы закончились.")
		return
	if(get_dist(bot, tile) > 1)
		brain.move_to_next_turf(tile)
		if(++build_failures >= 60)
			build_index++
			build_failures = 0
		return
	working = TRUE
	var/generation = order_generation
	if(do_after(bot, 3 SECONDS, INTERRUPT_ALL, BUSY_ICON_BUILD, tile) && generation == order_generation && order == "build" && !brain.in_combat && !brain.current_target)
		build_edge(job)
		build_index++
		build_failures = 0
	working = FALSE

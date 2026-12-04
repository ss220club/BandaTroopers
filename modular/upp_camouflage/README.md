# UPP map camouflage

Full CM-PVE PR1255 content, pinned to 17bcf055ce93567aecb208c4793069770c46e127. Shared DMI sheets are merged by state, preserving other factions; the unrelated source PMC helmet alteration is intentionally not applied.

Source snow (s_), desert (d_) and jungle (j_) artwork is selected before clothing derives worn states. Classic forest maps use jungle; urban/default retain standard UPP art. Source coats provide snow/desert only, retaining base art on forest maps. Service/civilian/reserve/SOF descendants with distinct source states retain their gear.

Focused runtime matrix: 13 equipment types across six map styles, inventory and male/female worn states, all uniform sleeve variants, armor attachments and specialized descendants. Compile via tools/build/build.bat dm-test -DUPP_CAMOUFLAGE_TESTS.

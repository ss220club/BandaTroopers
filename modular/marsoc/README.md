# MARSOC Element / USS Styx

Source: https://github.com/cmss13-devs/cmss13-pve/pull/1322
Pinned head: 5bd6d3e918ec791d73989c305281d33f14f324df; source base: 6fba7509d675d173698bc105788be546eb10f45a. All 55 source paths are accounted for in port_manifest.json.

Select USS Styx in ship selection. Config: maps/styx.json. DMM: maps/map_files/styx/styx.dmm (exact source map bytes). The roster has one Element Lead, Assistant Element Lead, SARC, Sapper, Heavy Weapons Operator and Special Weapons Operator, plus two Element Members. Original role presets, skills, gear, fourteen vendor catalogues, weapon racks, civilian-operation supplies and Cyclone dropship are retained.

## Target adaptations

- Preserve old SOF/FORECON/USCM professions, rank choices and specialist refunds instead of applying incidental source removals.
- Route source role titles through target canonical job contracts, ship profiles, spawn/latejoin resolution and linked personal lockers. Normalize source landmark job fields to job datums. Preserve source single tactical element and leader/assistant assignments.
- Keep the current M3 plate slot identifier and all other slots. Existing plates retain their indestructible bonus protection. Only the new MARSOC plate uses the source ballistic absorption, equipment signals, damage state and 15 health/second regeneration. Acid/armor-ignoring shots bypass it; removing it unregisters protection.
- Isolate conflicting source plate inventory art, preserving current shared plate artwork. Merge shared patch/rack/vendor DMI changes by named state.
- Resolve source worn/hand sheet changes for lighter fatigues, radios, goggles, medical supplies and two catalogue shotguns. Use exact source shared hand frames where provided; plates/patch/tools without source hand frames use hand-sized versions of their own artwork. Legacy ammo aliases are corrected only for MARSOC operators.
- Align the pyro kit catalogue label with the target specialist registry (Pyro Set). Preserve the specialization skill gate for unrelated operators.

## Verification

Build via tools/build/build.bat build. Static map type checking: tools/build/build.bat dm -DMARSOC_MAP_COMPILE_CHECK. Focused runtime build: tools/build/build.bat dm-test -DMARSOC_PORT_TESTS; select Styx before running the test world. The focused test exercises every new item, all vendor entries/containers, held/wielded weapons and ammunition, all rack depletion states, seven role mappings/presets, leader/assistant assignment, roundstart/latejoin and preplaced locker matching, Cyclone presence, real ballistic plate signals, regeneration and removal. Selecting SS Petr runs preservation checks for its roster, legacy SOF, marine engineers/plates and unrestricted faction loadouts.

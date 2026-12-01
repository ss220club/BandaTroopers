# Full Warhammer 40K port

Source: [CM-PVE PR1295](https://github.com/cmss13-devs/cmss13-pve/pull/1295), pinned head `f4ff3ac39a4677a22126af9963a8ab80f90913c8`.
Feature baseline: Dima player launch build `7290b38f69` plus universal loadout faction policy `a809fede0f` (identical cherry-pick `6e20b260a4`). Existing Rust Rat, SS Petr, persistence, traders, multiz, survivor content and other modules remain included.

## Content

The complete source delta covers 131 files: equipment, ammunition, attachments, melee weapons, all Guard/Stormtrooper/Traitor presets and AI, faction HUD/radio, jobs, lockers, racks, vendors, command and tactical interfaces, paygrades, two ship maps and nine weapon sounds. The source-to-destination inventory is in `port_manifest.json`.

New business logic is included by `_warhammer.dme`; the small upstream changes connect existing registries and interfaces. Shared DMI sheets were merged by named state. All 7205 existing states retain their metadata and visible pixels. Added/isolated states: 186; source flamer hand states are named `imperial_flamer` and `imperial_flamer_w` to keep existing flamer artwork.

The user's additional `for_the_emperor.mp3` is the Guard faction's `*warcry` sound. It takes precedence over language-specific cries only for human Guard characters. Commissars (JOB_IMP_CMR) randomly use `forward-you-dogs-to-victory.mp3` or `press-the-attack-you-dogs.mp3`. Other factions retain their original routing. The canceled `13-attack.mp3` is not included.

## Compatibility adaptations

- Allocate Imperial minimap bit20 and HUD slot33, retaining all existing faction identifiers.
- Radio shortcuts `:7` Guard, `:8` Stormtrooper, `:9` Traitor; existing Rust Rat shortcut stays intact.
- Fix the source specialist define typo, duplicate leader landmark, and duplicate Imperial/stormtrooper mapping key.
- Connect both squads to the existing ship-profile/auxiliary APIs and preserve their display titles and role-specific character previews.
- Register gun stats artwork using each imported weapon's own sprite.
- Guard empty energy magazines and dispose replaced magazine objects; use the correct plasma-action datum.
- Give the Imperial overwatch console its own minimap flag.
- Ammunition uses exact directional hand frames extracted from the pinned source PR (generic_mag, generic_mag_e, flametank, flametank_e and box), isolated in modular DMI sheets. Inventory artwork is never enlarged onto the character for these types. Other imported items without source hand frames retain the inventory-art adapter. Both normal and wielded weapon hand states are checked.
- Mark the pre-existing implicit `/datum/equipment_preset/corpse/wy` namespace abstract; concrete manager presets retain their flags and equipment.

## Starting the separate build

Build using `tools/build/build.bat build`. Run this checkout's `colonialmarines.dmb`; it is separate from `C:/GitHub/BandaTrooper-kloyn`.
The ship configs are `maps/lance_of_asricus.json` and `maps/outpost_tertius_decimus.json`. Both are registered in `map_config/shipmaps.txt`. Copy either config to local `data/next_ship.json` before startup to select it; the delivered local checkout selects Lance of Asricus.

## Verification

- Both complete DMM files compile through `tools/build/build.bat dm -DWARHAMMER_MAP_COMPILE_CHECK`.
- `tools/build/build.bat dm -DCIBUILDING -DWARHAMMER_PORT_TESTS` builds the focused integrity test; run with the BYOND console `dd.exe`, `-trusted -params run_tests=1`.
- Integrity test covers all 90 introduced item types (including implicit subtype declarations), worn/in-hand states, empty magazines, 36 complete preset applications, all typepaths on both maps, energy-weapon unloading, plasma mode toggles, faction-independent loadout registry and Guard battlecry isolation.
- PASS: both ship configurations loaded and started test rounds without runtime errors. Final exhaustive hand/wielded rendering and battlecry run passed.
- Production delivery is rebuilt without CIBUILDING/UNIT_TESTS after successful validation.

Existing unrelated map-config warnings (legacy LV/ice-colony preset aliases/weather) and offline StickyBan synchronization warnings are not introduced by this port. They are not evidence of successful port validation and are kept distinct from runtime/test failures.

## Player-test fixes (2026-11-29)

- Both equipment vendors stock exactly 10 filled medical packets and use Halo injector artwork. Both clothing vendors stock exactly 2 filled medical pouches. Module-specific subtypes remove UNSC branding without changing Halo gear elsewhere.
- M4A3 pistols are removed from these vendors; other equipment and presets remain available.
- Both specialist lockers accept their actual faction specialist job titles, offer a kit on first interaction even if unlocked, unlock/open after selection, and reject repeated claims. Original source kit contents are retained.
- Focused runtime checks exercise all introduced ammunition full/empty in both actual hands, all imported item/gun appearances, complete presets, vendor quantities and contents, and successful one-time specialist kit dispensing. Engine-generated hand snapshots are kept under local output/warhammer-port.

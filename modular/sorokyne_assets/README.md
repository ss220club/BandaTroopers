# Original Sorokyne Strata sprites

Source: RU-CMSS13/cmss13-pve PR119, pinned head 23ed791ab2c8c33218c1fcd49872b1b02c3e2a40.

Restores omitted original inventory and on-body states for UPP Army/SOF helmets, berets, armor and supporting clothing. The three Army armor variants point to their own original sprites, not generic UPP substitutes. Missing clothing states are appended to the existing shared DMI sheets; existing clothing states and animation metadata are preserved exactly. Explicit AK-only placeholder states are restored from source as described below. Source separator labels are excluded.

`source_manifest.json` records per-state pixel-and-metadata hashes. `import_sprites.py` checks every original target state remains byte-equivalent as decoded RGBA frames, then verifies each added state's frames and timing against the source. It changes no art, scale or palette.

Focused engine verification: build via tools/build/build with CIBUILDING and SOROKYNE_ASSET_TESTS; run DreamDaemon unit tests. Checks actual inventory/worn/hand routing, AK4047 carry states, stock attachment and all full/empty magazine variants.

The source has no dedicated Army/SOF clothing hand states in either legacy hand sheet. Local adapters use existing small CM clothing hand representations only for these imported items; distinct original inventory and worn art remains intact. The imported lower-case PaP uniform is explicitly routed to the original groundside military worn sheet.

AK4047 restoration also replaces explicitly scoped AK-only placeholder frames in inventory, magazines, stock, hands and carry sheets with original source frames. All non-AK states remain unchanged. The gun and magazines no longer point to Type71 artwork; weapon balance, caliber, ammo capacity and damage are preserved.

Verified: focused DreamDaemon test PASS with no runtime errors; official build wrapper 0 errors/0 warnings.

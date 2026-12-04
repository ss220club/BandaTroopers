# Dima’s Bot

Game Master → Dima’s Bot: select rifleman, medic or technician and place on an open tile. Right-click cancels placement. All three are USCM and remain USCM when claimed.

Point at a bot with Leadership 1 or higher. The bot must see you. Y opens a compact TGUI order window. Pointing elsewhere keeps the selected bot; selecting an already-owned bot does not reset its active order. Without a selected bot Y uses your existing binding. Each click rechecks owner, Leadership and visibility. An occupied bot can be claimed only by its current commander or someone with strictly higher Leadership. «Отправить в подчинение» arms a single point selection for 30 seconds: point at another visible player with Leadership 1 or higher. Explicit delegation can lower rank. The new owner receives Y controls immediately; the previous owner loses authority and pending work is interrupted.

- Follow («Пошли за мной», cancels Stay): stays near commander; does not pursue enemies on its own.
- Stay: prohibits voluntary movement, including casualty evacuation and flanking. Seven or more visible enemies cancel Stay; escaping a burning tile also takes priority.
- Guard: patrols within five tiles of the issue position; the movement hook also constrains medical movement.
- Medic / heal: actual analyzer first, dressings, splints, then appropriate medicines from carried stock. Conscious patients can receive real tablets from carried pill bottles; pending doses block repeat medication. Containers and reusable injectors are stowed in the backpack first.
- Technician / build: closes detected room exits with single directed edges; outdoors places one 5×5 perimeter, including a folding gate if metal/plasteel is available. Filled sandbags work without metal. Costs use real carried stacks; blocked or duplicate edges spend nothing. Unreachable jobs time out. No material is generated during construction.

Visible fallen living allies trigger rescue. A nearby skilled allied medic takes priority; other bots call and cover. Without one, non-medics try to drag the casualty five tiles from where it was first observed down, then dress wounds and use safe injectors. A blocked route or restrictive stay/guard order can prevent evacuation; bots never teleport patients. Injured bots seek a visible allied medic when their movement orders allow it. Calls and pain lines are rate limited.

Medicine safety: every ingredient is checked against bloodstream amounts and overdose thresholds immediately before transfer. Active medicines are not stacked. A shared component on the patient tracks delayed pills given by any Dima bot until the actual native ingestion vessel delivers or is deleted, including timer lag. Engine ingestion by unrelated players/legacy AI has no pending-dose signal; its still-unabsorbed pills cannot be observed by this module. This module does not replace the shared chemistry engine.

No existing AI, point, keyboard, weapon or chemistry implementation is changed. New controllers use a Dima-specific subtype of the standard human AI brain and native resources. The only upstream hooks are Game Master data/actions/click placement. Shared AI actions return zero weight for brains without this controller. Per-projectile gun signals block unsafe shots, including burst fire, and only on Dima bot-owned weapons.

Verification: BUILD wrapper with CIBUILDING+DIMA_BOT_TESTS, then DreamDaemon focused runtime. Production DMB must be rebuilt without those test flags before delivery.

Give interaction: right-click Give / normal item-offer key on a Dima bot. The bot accepts into real carried storage or a free hand; armor, backpack, belt and pouch offers replace the worn slot. Storage replacements stage and capacity-check all previous contents; failure rolls back, success drops the empty old item. Generic automatic looting is disabled. Only compatible loaded ammunition and inactive compatible launcher grenades can be picked up; magazines donated by Dima bots are reserved for players.

Share ammunition: an authenticated Y command drops one loaded compatible spare magazine only when at least two such spares were present before the command. The loaded gun magazine is excluded. It preserves the standing movement order.

Technician repairs use real carried welding fuel, filled sandbags or a nailgun with matching sheets. Outside combat automatic repair searches five tiles; «Почини баррикады» searches ten tiles around the command position. Stay/Guard movement limits still apply and combat interrupts work.

New bots are male, with randomized English names written in Cyrillic and natural hair colors. Nearby actual gunfire, hostile human/xeno contact, hugs, gifts and injury have separate response banks. The original idle bank runs every ten minutes, with a separate extra bank every twenty minutes, without repetition. Hungry bots open and consume real carried ration food. Smoking checks run every 30–40 minutes using actual cigarettes and ignition supplies. After requested supplies arrive, one cigarette is worn and lit and the donated packet with the rest is dropped. No food, cigarettes or medicine is created by these behaviors.

## Additional orders

- «Укрепи позицию и поставь турель»: wire existing nearby barricades from carried stock, then deploy the actual carried handheld sentry. Last visible enemy direction is remembered; without one, face north. Building ends with this phase too.
- «Пополни припасы»: collect compatible magazines (up to six spares) and inactive launcher grenades (up to four) from ground, ammo boxes or open crates within five tiles. Point at a different source within thirty seconds to redirect the search. No locked boxes or personal inventories are looted.
- «Перенеси ящик»: point at an unanchored crate/box within thirty seconds. The bot uses a native pull and follows the commander. «Поставить ящик» releases it.
- «Возьми раненого»: point at an injured living ally. Native fireman carry puts the ally on the bot's back; a carried pistol/revolver is selected if available. «Положи раненого» releases the ally.
- «Как ты?»: a spoken health, ammunition, order and waiting report; no separate status panel.

One or two visible enemies do not trigger pursuit or retreat. Three or four cause backpedaling; five or more increase retreat speed. Tactical movement stays within six tiles of the commander, returning to its former position after twenty seconds without visible enemies. Blocked movement has a twelve-second progress watchdog and an oscillation limit; failure holds position until another order. Fire tiles are vetoed with a bounded safe detour and emergency escape.

Underbarrel launchers use actual compatible inactive grenades and native reload/fire operations. Launching requires more than five visible clustered hostiles and no ally in the blast area or firing line; checks run again before launch. Grenades are never fabricated. Canister rounds are excluded from autonomous launcher use.

## GM equipment

The GM tab has separate built-in preset and custom equipment sections. Selected equipment applies to subsequently spawned bots; USCM identity and bot role remain. To save a custom kit, name it and click an existing Dima bot. The bounded equipment tree stores types, quantities, magazines, attachments, clothing accessories, storage contents and reagents in `data/dima_bot_loadouts.sav`. Grab objects, offhand placeholders and active grenades cannot be saved. Filled containers are emptied before restoring saved contents, preventing duplicate default stock.

Bots receive a random male TTS seed and component at creation. Actual audio still requires the server's existing TTS service and player TTS preferences to be enabled.

## Close combat and posture

Adjacent or overlapping enemies are attacked through the native gun attack with Harm (fourth intent), avoiding the mouse-click route used for player firing. After combat the bot returns to Help (first intent). Existing humans/AI keep their original actions.

Manual sitting, buckling and rest are retained. The AI pauses while a player possesses the bot. A subsequent movement order unbuckles and requests standing, respecting the native rest cooldown and stand-up behavior. Other AI brains are unchanged.

Default specialist backpacks reserve finite space for magazines/grenades alongside tools and medicine. Deployed grenade boxes use their native `boom_box` contents, while magazine boxes use `item_box`; both transfer the real contents without creating replacements. Launcher preparation briefly owns the movement action so retreat cannot move the shooter out of range before wielding completes; preparation has a timeout.

# Dima’s Bot

Game Master → Dima’s Bot: select rifleman, medic or technician and place on an open tile. Right-click cancels placement. All three are USCM and remain USCM when claimed.

Point at a bot with Leadership 1 or higher. The bot must see you. Y opens a translucent map overlay; point elsewhere to deselect. Without a selected bot Y uses your existing binding. Each click rechecks owner, Leadership and visibility. An occupied bot can be claimed only by its current commander or someone with strictly higher Leadership. «Отправить в подчинение» arms a single point selection for 30 seconds: point at another visible player with Leadership 1 or higher. Explicit delegation can lower rank. The new owner receives Y controls immediately; the previous owner loses authority and pending work is interrupted.

- Follow («Пошли за мной», cancels Stay): stays near commander; does not pursue enemies on its own.
- Stay: prohibits all voluntary movement, including casualty evacuation and flanking.
- Guard: patrols within five tiles of the issue position; the movement hook also constrains medical movement.
- Medic / heal: actual analyzer first, dressings, splints, then appropriate medicines from carried stock.
- Technician / build: closes detected room exits with single directed edges; outdoors places one 5×5 perimeter, including a folding gate if metal/plasteel is available. Filled sandbags work without metal. Costs use real carried stacks; blocked or duplicate edges spend nothing. Unreachable jobs time out. No material is generated during construction.

Visible fallen living allies trigger rescue. A nearby skilled allied medic takes priority; other bots call and cover. Without one, non-medics try to drag the casualty five tiles from where it was first observed down, then dress wounds and use safe injectors. A blocked route or restrictive stay/guard order can prevent evacuation; bots never teleport patients. Injured bots seek a visible allied medic when their movement orders allow it. Calls and pain lines are rate limited.

Medicine safety: every ingredient is checked against bloodstream amounts and overdose thresholds immediately before transfer. Active medicines are not stacked. A shared component on the patient tracks delayed pills given by any Dima bot until the actual native ingestion vessel delivers or is deleted, including timer lag. Engine ingestion by unrelated players/legacy AI has no pending-dose signal; its still-unabsorbed pills cannot be observed by this module. This module does not replace the shared chemistry engine.

No existing AI, point, keyboard, weapon or chemistry implementation is changed. New controllers use the standard human AI brain and resources. The only upstream hooks are Game Master data/actions/click placement. Shared AI actions return zero weight for brains without this controller. Per-projectile gun signals block unsafe shots, including burst fire, and only on Dima bot-owned weapons.

Verification: BUILD wrapper with CIBUILDING+DIMA_BOT_TESTS, then DreamDaemon focused runtime. Production DMB must be rebuilt without those test flags before delivery.

Give interaction: right-click Give / normal item-offer key on a Dima bot. The bot accepts into real carried storage or a free hand; armor, backpack, belt and pouch offers replace the worn slot. Storage replacements stage and capacity-check all previous contents; failure rolls back, success drops the empty old item. Generic automatic looting is disabled. Only loose loaded compatible ammunition can be picked up; magazines donated by Dima bots are reserved for players.

Share ammunition: an authenticated Y command drops one loaded compatible spare magazine only when at least two such spares were present before the command. The loaded gun magazine is excluded. It preserves the standing movement order.

Technician repairs use real carried welding fuel, filled sandbags or a nailgun with matching sheets. Outside combat automatic repair searches five tiles; «Почини баррикады» searches ten tiles around the command position. Stay/Guard movement limits still apply and combat interrupts work.

New bots are male, with randomized Russian names and natural hair colors. Nearby actual gunfire, hostile human/xeno contact, hugs, gifts and injury have separate response banks. Idle remarks run every ten minutes without repetition, then stop. Hungry bots open and consume real carried ration food. Smoking checks run every 30–40 minutes using actual cigarettes and ignition supplies. After requested supplies arrive, one cigarette is worn and lit and the donated packet with the rest is dropped. No food, cigarettes or medicine is created by these behaviors.

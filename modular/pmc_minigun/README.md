# PMC Minigun

Separate `/obj/item/weapon/gun/minigun/pmc` and compatible `/obj/item/ammo_magazine/minigun/pmc` drum. The original minigun and UPP version retain their existing art and behavior.

Artwork by sir.crow/crowford, submitted by Mary-Marilyn in [CM-SS13 PR #13488](https://github.com/cmss13-devs/cmss13/pull/13488), pinned to `3aa94446608449f6aebb30d0fd56e879afdd3ab0`.

The source inventory, loaded/empty drum, hand, wielded, back, suit-storage and lineart frames are preserved. Only the new model uses the source 64-pixel hand width. Shared lineart contains a separate `pmc_painless` alias; the original `painless` state is preserved.

Fire rate, damage, capacity, recoil and reload behavior inherit the existing minigun. No faction restriction or vendor placement is added.

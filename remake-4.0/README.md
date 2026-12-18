# EAWR Remake 4.0 Patch

## Needs

Forces of Corruption and these Steam Workshop mods (app 32470), in the versions the patch was made for:

| Workshop id | Mod | Workshop update |
| --- | --- | --- |
| 1770851727 | Empire at War: Remake 4.0 [OFFICIAL] | 2023-08-19 |
| 2794270450 | Empire at War Remake: Clone Wars Holdout Factions Submod | 2026-10-10 |
| 3229239424 | French Fried Taters EAW Remake + CW Holdouts SubMod | 2026-12-14 |

## Load order

Lowest priority first: 1770851727, 2794270450, 3229239424, then this patch. The patch must win over all three.

## What it changes

The unit filter buttons become a per-player view in Revised (no pause, no unit locks, co-op partners keep their own
filter). It also adds two missing multiplayer plot files, fixes a missing brace in the Rebel unit table, and adds
three script functions without which the AI built nothing on asteroids. Large ships guard and follow closer: `Space_Guard_Range` 2000 -> 750 in GameConstants.xml (stock
Forces of Corruption's value; the owner may adjust it there).
The multiplayer lobbies show eight player rows instead of three: `Guidialogs.rc` (the Holdout submod's copy) has rows 4-8
of `IDD_LAN_STAGING_DIALOG` and `IDD_INTERNET_STAGING_DIALOG` uncommented (name, faction, color, team, accept, and the
status icons of the internet lobby; the mods ship them commented out).

## Install

Copy the `EAWR-Remake4-Patch` folder into the game's `corruption/Mods/` folder.

## Rebuild

Needs Python 3 and the three mods downloaded. From this folder:

    python build_patch.py --workshop <steamapps/workshop/content/32470> --out <new folder>/EAWR-Remake4-Patch

The script also writes a zip of the result beside the output folder. It starts from the `EAWR-Remake4-Patch` folder
here (`--base` picks another): files it does not regenerate are carried over unchanged. The filter block it appends
to the filter scripts is `eawr_tray_block.lua`. It stops if a `PGBase.lua` of either submod has changed; check the
patch against the new mod version before updating the hashes in the script.

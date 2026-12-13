# Map Layout — First Greybox

## Status
**Pass 1: visual blockout committed.** This is an original layout inspired by the broad idea of biome progression, not a copied map.

## Scope of this pass
- Central Laboratory hub with a visual spawn point.
- Fifteen permanent biome platforms arranged in a serpentine progression route.
- One physically separate event island.
- Simple themed landmarks, boundary pillars, route surfaces, and zone-name signs.
- Static, anchored geometry only.

## Biome order
1. Forest
2. Lake
3. Desert
4. Jungle
5. Snow
6. Volcano
7. Abyss Ocean
8. Prehistoric
9. Stormlands
10. Cosmic
11. Cherry Blossom
12. Titan Temple
13. Angels and Demons
14. Enchanted Forest
15. Alien Planet

The event island is a separate reserved space. Its theme and event content can change later.

## Layout notes
- The permanent zones are arranged in three rows of five.
- The route snakes left-to-right, then right-to-left, then left-to-right.
- The Central Laboratory sits beside the Forest entrance and acts as the visual starting hub.
- Every biome is currently a simple raised square platform with a small number of recognizable themed shapes.
- Roads are visual guideways only. They do not enforce progression or movement rules.

## Deliberately not included
No stealing, test tube pickups, incubation, Slop Monster spawning, guardians, currency, upgrades, PvP, events, saving, UI, or other gameplay functionality.

## How to inspect in Roblox Studio
1. Pull/sync the latest `main` branch through the existing Rojo workflow.
2. Confirm `MapBuilder.server.lua` appears under `ServerScriptService`.
3. Press **Play** once. The script creates a folder named `SlopMonsterMap` in `Workspace`.
4. Stop the test and inspect the generated geometry in Edit mode if you want to select individual parts; the map is regenerated when Play starts.
5. Use the Explorer folder names to find each biome and the Central Laboratory.

## Review checklist
- Is the hub in the right place and the right size?
- Do you want a different arrangement (straight line, ring, islands, or this grid route)?
- Are the platforms too small, too large, or too far apart?
- Which biome should receive the first detailed art pass?
- Should the event island remain separate?

## Technical note
The builder deletes and recreates only `Workspace.SlopMonsterMap` when it runs. It does not delete unrelated Workspace content. All generated parts are anchored. The script is a temporary greybox generator; the approved layout can later be converted into a polished Studio-built map.

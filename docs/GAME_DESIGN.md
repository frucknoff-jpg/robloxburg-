# Steal a Slop Monster — Game Design & Production Plan

## Product vision

Build an original Roblox multiplayer steal-and-collect simulator named **Steal a Slop Monster**. It takes broad inspiration from the steal / escape / incubate / collect / earn / upgrade loop documented in `REFERENCE_RESEARCH.md`, while using original world design, models, naming, UI, code, sounds, and economy.

## Non-negotiable content rules

- Do not copy the reference game's map, exact geometry, terrain layout, assets, creature meshes, textures, animations, UI, sounds, code, or proprietary names.
- Use the user's capsule / test-tube theme in place of eggs.
- Create all Slop Monster models in Roblox Studio first. Do not import copied models from the reference experience.
- Each zone gets an original guardian based on the strongest Slop Monster in that zone's roster. The guardian is a separate NPC role/model implementation even if it shares a visual family with that zone's strongest specimen.
- Keep gameplay systems configurable and data-driven so zone counts, rosters, odds, costs, speeds, and event timings can be changed without rewriting systems.

## Core gameplay loop

1. Train mobility / Speed at the player's lab.
2. Unlock a zone by meeting its Speed threshold.
3. Enter the zone and locate a capsule or test tube.
4. Take the container; the zone guardian detects and pursues the carrier.
5. Return to the player's lab before being caught or interrupted.
6. Put the container into an incubation chamber.
7. Reveal a Slop Monster specimen after the incubation completes.
8. Place specimens in containment pods / display slots to earn passive currency.
9. Spend currency on training, lab capacity, movement, and utility upgrades.
10. Progress to harder zones with better specimen pools and higher risk.
11. Support multiplayer theft and counterplay with clear, fair rules and server-authoritative validation.

## Main systems (planned)

- PlayerData: profile load/save, versioned schema, safe defaults, data migration.
- ZoneService: unlock gates, zone access, spawn points, return routes, zone configuration.
- ContainerService: spawn pools, pickup ownership, carry state, weight / movement penalty, loss on failure.
- GuardianService: detection, chase, attack, return-to-post, cooldown, pathfinding, target validation.
- IncubationService: incubation slots, timers, completion, server-authoritative reveal and rewards.
- SpecimenService: inventory, placement, equip/display slots, mutations, rarity, income.
- EconomyService: passive earnings, purchases, rate limiting, server validation.
- TrainingService: treadmill or training object interactions, Speed progression, trails / multipliers.
- BaseService: plot assignment, containment capacity, upgrades, theft defense.
- PvPService: steal rules, protection windows, safe zones, anti-exploit validation.
- EventService: scheduled events, event state, event currency, objectives, bosses, rewards.
- UI: mobile-first HUD, inventory, shop, lab, incubation, zone gate, event status, collection index.
- Analytics / balancing: configurable rewards, progression curves, event metrics.

## World and content plan

The reference research identifies a public baseline of 15 permanent zones plus rotating limited-time/event areas as of Dec 2026. This is inspiration for a scalable content roadmap, not a requirement to copy every biome name or their exact presentation.

Our zone themes and map layout must be original. Build a compact hub with player labs, then a readable progression route that branches into distinct original environments. Each zone needs:
- A clear entry / unlock gate.
- A unique visual identity and traversal landmarks.
- Capsule / test-tube spawn points.
- A guardian patrol / spawn location.
- At least one fair escape route back to the hub.
- A zone-specific specimen roster.
- A zone guardian based on that roster's strongest original creature.
- Configurable Speed gate, container weights, reward rates, and spawn cadence.

## Model-first workflow in Roblox Studio

1. Establish a dedicated Studio folder / model library for Slop Monsters.
2. Create a consistent scale guide and pivot convention.
3. Block out each model with Parts / MeshParts available in Studio; use original shapes, silhouettes, proportions, materials, and colors.
4. Build idle, movement, reaction, and guardian attack animations after silhouettes are approved.
5. Use CollectionService tags and attributes for model metadata rather than hard-coded name checks.
6. Create capsule / test-tube container models with rarity / zone variations.
7. Create one guardian prototype and test navigation / pursuit before producing all guardians.
8. Keep visual models separate from gameplay controllers so models can be replaced without breaking systems.

## Repository layout target

```
docs/
  REFERENCE_RESEARCH.md
  GAME_DESIGN.md
  SYSTEMS.md
  CONTENT_CATALOG.md
  EVENT_CATALOG.md
  TEST_PLAN.md
src/
  ReplicatedStorage/
    Shared/
    Config/
    Remotes/
  ServerScriptService/
    Services/
    Bootstrap.server.lua
  StarterPlayer/
    StarterPlayerScripts/
      Controllers/
      Bootstrap.client.lua
```

The actual Rojo project mapping is defined by `default.project.json`; adjust the layout only with matching Rojo mapping changes.

## Development milestones

### Milestone 0 — Reference and project baseline
- Research source register created.
- Distinguish confirmed public facts from community-reported claims.
- Confirm repository and Rojo project structure.
- Live reference verification still outstanding.

### Milestone 1 — Studio model prototype
- Establish model scale / style guide.
- Build first 3–5 original Slop Monster blockouts directly in Roblox Studio.
- Build capsule and test tube prototypes.
- Build one original guardian prototype.
- Review silhouettes and readability before mass-producing content.

### Milestone 2 — Playable vertical slice
- One player plot / lab.
- One zone, one container, one guardian.
- Pickup, chase, escape/failure, incubation, specimen reveal.
- Passive income and one Speed upgrade.
- Save / load player state.

### Milestone 3 — Multiplayer and progression
- Multiple player labs.
- Server-authoritative stealing and defense.
- More zones and specimen rosters.
- Inventory, collection index, rarity and mutation systems.
- Economy balancing and exploit resistance.

### Milestone 4 — Events and polish
- Reusable event framework.
- Event currency, objectives, boss / guardian variants, timed rewards.
- Mobile / console UI and performance testing.
- Tutorial, sound, feedback, onboarding and live balancing.

## Definition of done

A system is not complete merely because it works in a local solo test. It must be tested in a published private Roblox server with at least two clients, survive player disconnect/rejoin, validate all rewards on the server, and have its setup / configuration / test procedure documented.

## Current status

- Repository identified: `frucknoff-jpg/robloxburg-`.
- Default branch: `main`.
- Rojo 7.7.1 and Rokit 1.2.0 were previously installed locally; `rokit init`, `rokit add rojo-rbx/rojo`, and `rokit install` succeeded.
- Roblox Studio previously failed to open place ID `95206881`, including a Baseplate attempt. The Rojo plugin was downloaded and connected to the experience. Treat this as a Studio/place access issue, not a game-code issue.
- The repository's existing scaffold includes `default.project.json` mapping `src/ReplicatedStorage`, `src/ServerScriptService`, and `src/StarterPlayer/StarterPlayerScripts`.
- No game systems or 3D models are marked complete by this plan.

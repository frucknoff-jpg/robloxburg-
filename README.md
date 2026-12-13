# Steal a Slop Monster

An original Roblox steal-and-collect simulator built with Roblox Studio and Rojo.

## Project vision

Players steal capsules and test tubes from dangerous zones, escape the zone guardian, incubate the container in their laboratory, collect Slop Monsters, earn passive currency, upgrade their lab and mobility, and unlock more challenging zones.

The project takes broad inspiration from the gameplay genre of Roblox's Steal An Egg, but uses original maps, creature designs, models, UI, sounds, code, names, and progression tuning. We do not copy the reference game's proprietary map or assets.

## Documentation

- [Reference research](docs/REFERENCE_RESEARCH.md) — dated public research, biome / creature baseline, event history, source quality, and outstanding verification.
- [Game design and production plan](docs/GAME_DESIGN.md) — project vision, core loop, systems, Studio modeling workflow, milestones, and current status.

## Requirements

- Roblox Studio
- Rojo 7.x
- Rokit (recommended for tool management)
- A terminal (PowerShell, Command Prompt, or a terminal in VS Code)

## Connect the project to Roblox Studio

1. Clone this repository:
   `git clone https://github.com/frucknoff-jpg/robloxburg-.git`
2. Open a terminal in the cloned project folder.
3. Start the Rojo server:
   `rojo serve`
4. In Roblox Studio, open a place you own, open the Rojo plugin, and connect to the local Rojo server.
5. Keep `rojo serve` running while editing files.

See [Rojo documentation](https://rojo.space/docs/) for setup and troubleshooting.

## Project layout

- `src/ServerScriptService` — server-only scripts
- `src/StarterPlayer/StarterPlayerScripts` — per-player client scripts
- `src/ReplicatedStorage` — shared modules and assets
- `default.project.json` — Rojo DataModel mapping
- `docs/` — project and research documentation

## Development status

The repository is an initial Rojo scaffold. The game's map, original Slop Monster models, UI, and gameplay systems still need to be created and tested in Roblox Studio. See the documentation milestones before implementation.

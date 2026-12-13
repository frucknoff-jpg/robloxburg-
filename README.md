# Roblox Game

A Roblox game project managed with [Rojo](https://rojo.space/).

## Requirements

- Roblox Studio
- Rojo 7.x
- A terminal (PowerShell, Command Prompt, or a terminal in VS Code)

## Connect the project to Roblox Studio

1. Install Rojo by following the official guide: https://rojo.space/docs/
2. Clone this repository:
   `git clone https://github.com/frucknoff-jpg/robloxburg-.git`
3. Open a terminal in the cloned project folder.
4. Start the Rojo server:
   `rojo serve`
5. In Roblox Studio, install the Rojo plugin from the official Rojo website.
6. Open a place in Roblox Studio, open the Rojo plugin, and connect to the local Rojo server.
7. Keep `rojo serve` running while you edit files. Changes in the mapped folders will sync into Studio.

## Project layout

- `src/ServerScriptService` — server-only scripts
- `src/StarterPlayer/StarterPlayerScripts` — per-player client scripts
- `src/ReplicatedStorage` — shared modules and assets
- `default.project.json` — Rojo DataModel mapping

## Notes

This repository contains the initial code scaffold. The 3D map, models, UI assets, and game-specific systems still need to be created and tested in Roblox Studio.

-- Client entry point. Runs separately for each player.
local Players = game:GetService("Players")
local player = Players.LocalPlayer

print(string.format("[Game] Client initialized for %s.", player.Name))

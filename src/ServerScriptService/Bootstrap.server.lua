-- Server entry point. Runs once when the Roblox server starts.
local Players = game:GetService("Players")

local function onPlayerAdded(player: Player)
	print(string.format("[Game] %s joined the server.", player.Name))
end

Players.PlayerAdded:Connect(onPlayerAdded)

for _, player in Players:GetPlayers() do
	onPlayerAdded(player)
end

print("[Game] Server initialized.")

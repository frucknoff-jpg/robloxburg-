-- Steal a Slop Monster
-- STATIC MAP ONLY. All generated BaseParts are anchored.
-- The map uses a central safe-zone walkway, two long player-plot rows,
-- and one straight progression corridor through all 15 biomes.

local Workspace = game:GetService("Workspace")
local MAP_NAME = "SlopMonsterMap"

local oldMap = Workspace:FindFirstChild(MAP_NAME)
if oldMap then oldMap:Destroy() end

local map = Instance.new("Folder")
map.Name = MAP_NAME
map.Parent = Workspace

local function folder(name, parent)
	local f = Instance.new("Folder")
	f.Name = name
	f.Parent = parent or map
	return f
end

local function part(name, size, position, color, material, parent, shape)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.Position = position
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	if shape then p.Shape = shape end
	p.Parent = parent or map
	return p
end

local function sign(parent, text, position, width, color)
	local board = part(text .. " Sign", Vector3.new(width or 70, 14, 2), position, color, Enum.Material.SmoothPlastic, parent)
	board.CanCollide = false
	local gui = Instance.new("SurfaceGui")
	gui.Name = "SignSurface"
	gui.Face = Enum.NormalId.Front
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	gui.PixelsPerStud = 30
	gui.Parent = board
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = string.upper(text)
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextScaled = true
	label.Font = Enum.Font.GothamBold
	label.Parent = gui
	return board
end

local function tree(parent, x, z, trunkColor, leafColor, scale)
	scale = scale or 1
	part("Tree Trunk", Vector3.new(5, 18, 5) * scale, Vector3.new(x, 10 * scale, z), trunkColor, Enum.Material.Wood, parent)
	part("Tree Crown", Vector3.new(19, 19, 19) * scale, Vector3.new(x, 23 * scale, z), leafColor, Enum.Material.Grass, parent, Enum.PartType.Ball)
end

local function rock(parent, x, z, color, scale)
	scale = scale or 1
	local p = part("Rock", Vector3.new(15, 10, 13) * scale, Vector3.new(x, 6 * scale, z), color, Enum.Material.Slate, parent)
	p.Orientation = Vector3.new(0, (x * 3 + z) % 360, 8)
end

local function crystal(parent, x, z, color, scale)
	scale = scale or 1
	local p = part("Crystal", Vector3.new(8, 27, 8) * scale, Vector3.new(x, 14 * scale, z), color, Enum.Material.Neon, parent)
	p.Orientation = Vector3.new(0, 22, 10)
	part("Crystal Base", Vector3.new(15, 3, 15) * scale, Vector3.new(x, 2, z), color, Enum.Material.Glass, parent)
end

local zones = {
	{name="Forest", ground=Color3.fromRGB(91, 151, 75), accent=Color3.fromRGB(45, 103, 49), kind="forest"},
	{name="Lake", ground=Color3.fromRGB(91, 166, 190), accent=Color3.fromRGB(35, 112, 160), kind="water"},
	{name="Desert", ground=Color3.fromRGB(222, 187, 119), accent=Color3.fromRGB(170, 117, 58), kind="desert"},
	{name="Jungle", ground=Color3.fromRGB(56, 125, 70), accent=Color3.fromRGB(25, 78, 42), kind="forest"},
	{name="Snow", ground=Color3.fromRGB(207, 229, 241), accent=Color3.fromRGB(124, 180, 213), kind="snow"},
	{name="Volcano", ground=Color3.fromRGB(92, 61, 57), accent=Color3.fromRGB(255, 91, 34), kind="volcano"},
	{name="Abyss Ocean", ground=Color3.fromRGB(34, 75, 121), accent=Color3.fromRGB(55, 196, 215), kind="water"},
	{name="Prehistoric", ground=Color3.fromRGB(143, 128, 82), accent=Color3.fromRGB(83, 116, 57), kind="desert"},
	{name="Stormlands", ground=Color3.fromRGB(86, 91, 119), accent=Color3.fromRGB(189, 201, 230), kind="storm"},
	{name="Cosmic", ground=Color3.fromRGB(54, 43, 111), accent=Color3.fromRGB(190, 105, 255), kind="cosmic"},
	{name="Cherry Blossom", ground=Color3.fromRGB(231, 177, 198), accent=Color3.fromRGB(160, 96, 139), kind="cherry"},
	{name="Titan Temple", ground=Color3.fromRGB(157, 145, 122), accent=Color3.fromRGB(238, 202, 121), kind="temple"},
	{name="Angels and Demons", ground=Color3.fromRGB(125, 94, 132), accent=Color3.fromRGB(246, 211, 160), kind="temple"},
	{name="Enchanted Forest", ground=Color3.fromRGB(77, 122, 106), accent=Color3.fromRGB(112, 255, 199), kind="forest"},
	{name="Alien Planet", ground=Color3.fromRGB(88, 69, 139), accent=Color3.fromRGB(128, 255, 100), kind="cosmic"},
}

-- CENTRAL SAFE ZONE
local hub = folder("00 - Central Safe Zone")
local grass = Color3.fromRGB(91, 166, 79)
local darkGreen = Color3.fromRGB(44, 111, 53)
local pathColor = Color3.fromRGB(205, 205, 190)

part("Safe Zone Grass Foundation", Vector3.new(590, 8, 930), Vector3.new(0, -4, 420), grass, Enum.Material.Grass, hub)
part("Main Safe Zone Walkway", Vector3.new(64, 1, 900), Vector3.new(0, 0.5, 420), pathColor, Enum.Material.Concrete, hub)

-- Two long rows of individual player plots, facing the central walkway.
local plotCount = 8
for row = 1, 2 do
	local plotX = (row == 1) and -172 or 172
	for index = 1, plotCount do
		local plotZ = 35 + (index - 1) * 108
		local plot = folder(string.format("Player Plot %02d - Row %d", index, row), hub)
		local plotColor = (index % 2 == 0) and Color3.fromRGB(113, 184, 91) or Color3.fromRGB(101, 173, 83)
		part("Plot Grass Floor", Vector3.new(104, 2, 94), Vector3.new(plotX, 1, plotZ), plotColor, Enum.Material.Grass, plot)
		-- Low perimeter fences; the side facing the walkway has a clear entrance gap.
		local fence = Color3.fromRGB(235, 235, 220)
		part("Back Fence", Vector3.new(104, 12, 4), Vector3.new(plotX, 7, plotZ + 47), fence, Enum.Material.Wood, plot)
		part("Outer Side Fence", Vector3.new(4, 12, 94), Vector3.new(plotX + ((row == 1) and -50 or 50), 7, plotZ), fence, Enum.Material.Wood, plot)
		part("Inner Fence Front", Vector3.new(35, 12, 4), Vector3.new(plotX + ((row == 1) and 34 or -34), 7, plotZ - 47), fence, Enum.Material.Wood, plot)
		part("Inner Fence Back", Vector3.new(35, 12, 4), Vector3.new(plotX + ((row == 1) and -34 or 34), 7, plotZ - 47), fence, Enum.Material.Wood, plot)
		local postX = plotX + ((row == 1) and 50 or -50)
		for _, dz in ipairs({-45, 0, 45}) do
			part("Fence Post", Vector3.new(6, 15, 6), Vector3.new(postX, 8, plotZ + dz), Color3.fromRGB(116, 83, 56), Enum.Material.Wood, plot)
		end
		local plotSignX = plotX + ((row == 1) and 0 or 0)
		sign(plot, "PLAYER " .. string.format("%02d", index + (row - 1) * plotCount), Vector3.new(plotSignX, 18, plotZ + 35), 52, darkGreen)
	end
end

-- Safe-zone landmark buildings and stations are decorative placeholders only.
part("Slop Laboratory Building", Vector3.new(120, 52, 92), Vector3.new(0, 28, -190), Color3.fromRGB(211, 224, 229), Enum.Material.Metal, hub)
part("Laboratory Roof", Vector3.new(134, 9, 106), Vector3.new(0, 58, -190), Color3.fromRGB(49, 111, 139), Enum.Material.Metal, hub)
part("Laboratory Entrance", Vector3.new(24, 34, 3), Vector3.new(0, 19, -237), Color3.fromRGB(65, 137, 157), Enum.Material.Glass, hub)
sign(hub, "SLOP LABORATORY", Vector3.new(0, 78, -242), 120, Color3.fromRGB(39, 91, 120))

local stationData = {
	{name="TRAINING", x=-205, color=Color3.fromRGB(78, 153, 88)},
	{name="UPGRADES", x=205, color=Color3.fromRGB(74, 125, 190)},
}
for _, station in ipairs(stationData) do
	part(station.name .. " Pavilion", Vector3.new(100, 22, 70), Vector3.new(station.x, 12, -65), station.color, Enum.Material.SmoothPlastic, hub)
	sign(hub, station.name, Vector3.new(station.x, 30, -102), 76, station.color)
end

-- STRAIGHT PROGRESSION CORRIDOR: continuous ground, central road, and side walls.
local route = folder("01 - Straight Biome Progression")
local zoneLength = 230
local routeStartZ = 1010
local routeWidth = 460
local roadWidth = 58
local routeEndZ = routeStartZ + (#zones * zoneLength)
local routeCenterZ = (routeStartZ + routeEndZ) / 2
part("Continuous Biome Ground", Vector3.new(routeWidth, 8, #zones * zoneLength), Vector3.new(0, -4, routeCenterZ), Color3.fromRGB(91, 139, 78), Enum.Material.Grass, route)
part("Straight Main Road", Vector3.new(roadWidth, 1, #zones * zoneLength), Vector3.new(0, 0.5, routeCenterZ), Color3.fromRGB(91, 94, 98), Enum.Material.Asphalt, route)
part("Left Corridor Wall", Vector3.new(8, 42, #zones * zoneLength), Vector3.new(-routeWidth/2, 21, routeCenterZ), Color3.fromRGB(91, 104, 91), Enum.Material.Concrete, route)
part("Right Corridor Wall", Vector3.new(8, 42, #zones * zoneLength), Vector3.new(routeWidth/2, 21, routeCenterZ), Color3.fromRGB(91, 104, 91), Enum.Material.Concrete, route)

for index, zone in ipairs(zones) do
	local startZ = routeStartZ + (index - 1) * zoneLength
	local centerZ = startZ + zoneLength / 2
	local zoneFolder = folder(string.format("%02d - %s", index, zone.name), route)
	-- Colored side terrain frames each biome while keeping the route continuous.
	part("Biome Left Ground", Vector3.new((routeWidth - roadWidth) / 2, 2, zoneLength - 2), Vector3.new(-((routeWidth + roadWidth) / 4), 1, centerZ), zone.ground, Enum.Material.Ground, zoneFolder)
	part("Biome Right Ground", Vector3.new((routeWidth - roadWidth) / 2, 2, zoneLength - 2), Vector3.new((routeWidth + roadWidth) / 4, 1, centerZ), zone.ground, Enum.Material.Ground, zoneFolder)
	sign(zoneFolder, string.format("%02d  %s", index, zone.name), Vector3.new(0, 25, startZ + 18), 100, zone.accent)

	-- Themed landmarks stay beside the walkable central road.
	if zone.kind == "forest" then
		tree(zoneFolder, -145, centerZ + 35, Color3.fromRGB(91, 64, 43), zone.accent, 1.35)
		tree(zoneFolder, 145, centerZ - 35, Color3.fromRGB(91, 64, 43), zone.accent, 1.2)
		tree(zoneFolder, -175, centerZ - 65, Color3.fromRGB(91, 64, 43), zone.accent, 0.9)
	elseif zone.kind == "water" then
		part("Water Pool", Vector3.new(112, 2, 76), Vector3.new(-145, 2, centerZ), zone.accent, Enum.Material.Glass, zoneFolder)
		rock(zoneFolder, 145, centerZ - 40, Color3.fromRGB(74, 91, 105), 1.4)
		part("Waterfall Column", Vector3.new(18, 40, 18), Vector3.new(165, 21, centerZ + 48), zone.accent, Enum.Material.Neon, zoneFolder)
	elseif zone.kind == "desert" then
		for n = 1, 3 do
			part("Sandstone Spire", Vector3.new(16, 30 + n * 7, 16), Vector3.new(-175 + n * 28, 18 + n * 3, centerZ + 30), zone.accent, Enum.Material.Sandstone, zoneFolder)
		end
		rock(zoneFolder, 150, centerZ - 45, zone.accent, 1.5)
	elseif zone.kind == "snow" then
		part("Ice Arch Left", Vector3.new(12, 48, 12), Vector3.new(-155, 25, centerZ + 25), zone.accent, Enum.Material.Ice, zoneFolder)
		part("Ice Arch Right", Vector3.new(12, 48, 12), Vector3.new(-85, 25, centerZ + 25), zone.accent, Enum.Material.Ice, zoneFolder)
		part("Ice Arch Top", Vector3.new(82, 10, 12), Vector3.new(-120, 49, centerZ + 25), zone.accent, Enum.Material.Ice, zoneFolder)
		rock(zoneFolder, 150, centerZ - 42, zone.ground, 1.5)
	elseif zone.kind == "volcano" then
		part("Lava Feature", Vector3.new(115, 2, 22), Vector3.new(145, 3, centerZ), zone.accent, Enum.Material.Neon, zoneFolder)
		rock(zoneFolder, -150, centerZ - 38, Color3.fromRGB(48, 43, 43), 2)
	elseif zone.kind == "storm" then
		part("Storm Obelisk", Vector3.new(25, 62, 25), Vector3.new(145, 32, centerZ), zone.accent, Enum.Material.Metal, zoneFolder)
		part("Obelisk Beacon", Vector3.new(9, 20, 9), Vector3.new(145, 73, centerZ), zone.accent, Enum.Material.Neon, zoneFolder)
	elseif zone.kind == "cosmic" then
		crystal(zoneFolder, -150, centerZ + 30, zone.accent, 1.1)
		crystal(zoneFolder, 150, centerZ - 30, zone.accent, 0.9)
		part("Cosmic Orb", Vector3.new(34, 34, 34), Vector3.new(145, 44, centerZ + 48), zone.accent, Enum.Material.Neon, zoneFolder, Enum.PartType.Ball)
	elseif zone.kind == "temple" then
		part("Temple Pillar Left", Vector3.new(18, 55, 18), Vector3.new(-155, 28, centerZ), zone.accent, Enum.Material.Marble, zoneFolder)
		part("Temple Pillar Right", Vector3.new(18, 55, 18), Vector3.new(155, 28, centerZ), zone.accent, Enum.Material.Marble, zoneFolder)
		part("Temple Crossbeam", Vector3.new(330, 12, 18), Vector3.new(0, 55, centerZ), zone.accent, Enum.Material.Marble, zoneFolder)
	elseif zone.kind == "cherry" then
		tree(zoneFolder, -145, centerZ + 25, Color3.fromRGB(103, 76, 66), zone.accent, 1.35)
		tree(zoneFolder, 145, centerZ - 30, Color3.fromRGB(103, 76, 66), zone.accent, 1.2)
	end
end

-- Separate event grounds, connected visually by a labeled side branch.
local event = folder("EVENT - Rotating Event Grounds")
local eventCenter = Vector3.new(850, 0, 1030)
part("Event Grounds Floor", Vector3.new(260, 8, 260), eventCenter + Vector3.new(0, -4, 0), Color3.fromRGB(117, 145, 171), Enum.Material.Snow, event)
part("Event Grounds Surface", Vector3.new(250, 2, 250), eventCenter + Vector3.new(0, 1, 0), Color3.fromRGB(140, 170, 196), Enum.Material.Snow, event)
sign(event, "ROTATING EVENT GROUNDS", eventCenter + Vector3.new(0, 22, -95), 130, Color3.fromRGB(69, 111, 154))
crystal(event, eventCenter.X - 65, eventCenter.Z + 20, Color3.fromRGB(115, 220, 255), 1)
crystal(event, eventCenter.X + 65, eventCenter.Z + 20, Color3.fromRGB(181, 145, 255), 1.2)

-- Final safety pass: every BasePart in this generated map is anchored,
-- including any future decorative parts added above.
local anchoredCount = 0
for _, descendant in ipairs(map:GetDescendants()) do
	if descendant:IsA("BasePart") then
		descendant.Anchored = true
		anchoredCount += 1
	end
end

print(string.format("Steal a Slop Monster map rebuilt: two plot rows, straight 15-biome corridor, %d anchored parts. Static map only.", anchoredCount))

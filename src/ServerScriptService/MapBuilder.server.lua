-- Steal a Slop Monster
-- Static, ground-level arena inspired by the readable layout of Steal An Egg.
-- The hub, player plots, training, shops, progression route and biome gates
-- are built together as one connected map. Every BasePart is anchored.

local Workspace = game:GetService("Workspace")
local MAP_NAME = "SlopMonsterMap"

local previous = Workspace:FindFirstChild(MAP_NAME)
if previous then previous:Destroy() end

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

local function ball(name, diameter, position, color, material, parent)
	return part(name, Vector3.new(diameter, diameter, diameter), position, color, material, parent, Enum.PartType.Ball)
end

local function sign(parent, text, position, width, color)
	local board = part(text .. " Sign", Vector3.new(width or 54, 12, 2), position, color, Enum.Material.SmoothPlastic, parent)
	board.CanCollide = false
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	gui.PixelsPerStud = 28
	gui.Parent = board
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = string.upper(text)
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextScaled = true
	label.Font = Enum.Font.GothamBlack
	label.Parent = gui
	return board
end

local function tree(parent, x, z, trunkColor, leafColor, scale)
	scale = scale or 1
	part("Tree Trunk", Vector3.new(4, 14, 4) * scale, Vector3.new(x, 7 * scale, z), trunkColor, Enum.Material.Wood, parent)
	ball("Tree Canopy", 17 * scale, Vector3.new(x, 17 * scale, z), leafColor, Enum.Material.Grass, parent)
end

local function rock(parent, x, z, color, scale)
	scale = scale or 1
	local p = part("Rock", Vector3.new(13, 8, 11) * scale, Vector3.new(x, 4 * scale, z), color, Enum.Material.Slate, parent)
	p.Orientation = Vector3.new(4, (x * 3 + z) % 360, 8)
end

local function tube(parent, x, z, tint, labelText)
	-- Test tubes are the ONLY incubation containers used in this game.
	part("Test Tube Rack", Vector3.new(30, 3, 12), Vector3.new(x, 2, z), Color3.fromRGB(65, 73, 83), Enum.Material.Metal, parent)
	for i = -1, 1 do
		local tubePart = part("Slop Monster Test Tube", Vector3.new(6, 20, 6), Vector3.new(x + i * 9, 13, z), tint, Enum.Material.Glass, parent, Enum.PartType.Cylinder)
		tubePart.Orientation = Vector3.new(0, 0, 90)
		tubePart.Transparency = 0.28
		tubePart.CanCollide = false
		part("Test Tube Cap", Vector3.new(7, 3, 7), Vector3.new(x + i * 9, 24, z), Color3.fromRGB(220, 225, 230), Enum.Material.Metal, parent)
		ball("Slop Sample", 5, Vector3.new(x + i * 9, 9, z), tint, Enum.Material.Neon, parent)
	end
	if labelText then sign(parent, labelText, Vector3.new(x, 31, z - 8), 48, tint) end
end

local grass = Color3.fromRGB(94, 170, 78)
local deepGrass = Color3.fromRGB(55, 123, 58)
local path = Color3.fromRGB(210, 211, 194)
local trim = Color3.fromRGB(238, 232, 205)
local wood = Color3.fromRGB(126, 88, 56)

-- One broad connected foundation: no floating islands or disconnected biome pads.
local hub = folder("00 - Safe Zone Hub")
part("Main Grass Arena", Vector3.new(760, 8, 800), Vector3.new(0, -4, -5), grass, Enum.Material.Grass, hub)
part("Central Safe Zone Walkway", Vector3.new(82, 1, 760), Vector3.new(0, 0.5, -5), path, Enum.Material.Concrete, hub)
part("Walkway Center Stripe", Vector3.new(4, 0.3, 720), Vector3.new(0, 1.2, -5), Color3.fromRGB(245, 220, 116), Enum.Material.Neon, hub)

-- Player plots: two orderly rows facing the shared walkway.
-- Eight plots give the server room while retaining the reference game's layout.
local plotPositions = {-270, -90, 90, 270}
for row = 1, 2 do
	local plotX = row == 1 and -190 or 190
	for index, plotZ in ipairs(plotPositions) do
		local plotNumber = index + (row - 1) * #plotPositions
		local plot = folder(string.format("Player Plot %02d", plotNumber), hub)
		local floorColor = plotNumber % 2 == 0 and Color3.fromRGB(112, 190, 91) or Color3.fromRGB(101, 177, 83)
		part("Plot Lawn", Vector3.new(126, 2, 126), Vector3.new(plotX, 1, plotZ), floorColor, Enum.Material.Grass, plot)

		local innerX = row == 1 and plotX + 63 or plotX - 63
		local outerX = row == 1 and plotX - 63 or plotX + 63
		part("Plot Back Fence", Vector3.new(126, 11, 4), Vector3.new(plotX, 7, plotZ + 63), trim, Enum.Material.Wood, plot)
		part("Plot Outer Fence", Vector3.new(4, 11, 126), Vector3.new(outerX, 7, plotZ), trim, Enum.Material.Wood, plot)
		part("Plot Inner Fence A", Vector3.new(4, 11, 43), Vector3.new(innerX, 7, plotZ - 41.5), trim, Enum.Material.Wood, plot)
		part("Plot Inner Fence B", Vector3.new(4, 11, 43), Vector3.new(innerX, 7, plotZ + 41.5), trim, Enum.Material.Wood, plot)
		for _, dz in ipairs({-61, 0, 61}) do
			part("Fence Post", Vector3.new(6, 14, 6), Vector3.new(outerX, 8, plotZ + dz), wood, Enum.Material.Wood, plot)
		end
		sign(plot, "PLAYER " .. string.format("%02d", plotNumber), Vector3.new(plotX, 17, plotZ + 48), 54, deepGrass)

		-- Fenced pet pen and decorative test-tube incubation station.
		local penX = row == 1 and plotX - 23 or plotX + 23
		part("Pet Pen Floor", Vector3.new(66, 1, 68), Vector3.new(penX, 2.5, plotZ - 13), Color3.fromRGB(129, 194, 101), Enum.Material.Grass, plot)
		part("Pen Back Rail", Vector3.new(66, 7, 3), Vector3.new(penX, 6, plotZ + 21), trim, Enum.Material.Wood, plot)
		part("Pen Outer Rail", Vector3.new(3, 7, 68), Vector3.new(row == 1 and plotX - 56 or plotX + 56, 6, plotZ - 13), trim, Enum.Material.Wood, plot)
		part("Pen Front Rail", Vector3.new(66, 7, 3), Vector3.new(penX, 6, plotZ - 47), trim, Enum.Material.Wood, plot)
		tube(plot, penX, plotZ - 5, Color3.fromRGB(105, 220, 180), "INCUBATION")
		
		-- Treadmill beside the pen, facing the central path.
		local treadmillX = row == 1 and plotX + 35 or plotX - 35
		part("Treadmill Base", Vector3.new(34, 3, 18), Vector3.new(treadmillX, 3, plotZ + 39), Color3.fromRGB(55, 62, 70), Enum.Material.Metal, plot)
		part("Treadmill Belt", Vector3.new(27, 1, 13), Vector3.new(treadmillX, 5, plotZ + 39), Color3.fromRGB(30, 34, 39), Enum.Material.SmoothPlastic, plot)
		part("Treadmill Console", Vector3.new(5, 13, 5), Vector3.new(treadmillX, 9, plotZ + 30), Color3.fromRGB(63, 155, 220), Enum.Material.SmoothPlastic, plot)
		sign(plot, "TRAIN SPEED", Vector3.new(treadmillX, 19, plotZ + 28), 42, Color3.fromRGB(48, 119, 176))
	end
end

-- Spawn in the middle of the hub, looking toward the biome route.
local spawn = Instance.new("SpawnLocation")
spawn.Name = "Safe Zone Spawn"
spawn.Size = Vector3.new(12, 1, 12)
spawn.Position = Vector3.new(0, 2, -320)
spawn.Anchored = true
spawn.Neutral = true
spawn.Duration = 0
spawn.Color = Color3.fromRGB(255, 232, 120)
spawn.Material = Enum.Material.Neon
spawn.Parent = hub

-- Compact, readable service row at the front of the progression route.
local services = folder("Hub Shops and Machines", hub)
local serviceData = {
	{name="SELL", x=-260, color=Color3.fromRGB(68, 181, 104)},
	{name="FUSE MACHINE", x=-130, color=Color3.fromRGB(145, 105, 205)},
	{name="SLOP LAB", x=0, color=Color3.fromRGB(61, 153, 190)},
	{name="TRAILS SHOP", x=130, color=Color3.fromRGB(225, 157, 61)},
	{name="UPGRADES", x=260, color=Color3.fromRGB(69, 126, 205)},
}
for _, item in ipairs(serviceData) do
	part(item.name .. " Kiosk", Vector3.new(82, 18, 42), Vector3.new(item.x, 10, 285), item.color, Enum.Material.SmoothPlastic, services)
	part(item.name .. " Awning", Vector3.new(92, 5, 50), Vector3.new(item.x, 21, 285), Color3.fromRGB(48, 54, 62), Enum.Material.Metal, services)
	sign(services, item.name, Vector3.new(item.x, 32, 263), 76, item.color)
end

-- Main route: a broad, straight, continuous lane. Biomes are distinct side zones,
-- not floating islands. Each biome has a gate, name sign and large readable props.
local route = folder("01 - Biome Progression Road")
local zones = {
	{name="FOREST", ground=Color3.fromRGB(99, 160, 76), accent=Color3.fromRGB(48, 117, 52), kind="forest"},
	{name="LAKE", ground=Color3.fromRGB(95, 174, 199), accent=Color3.fromRGB(36, 123, 171), kind="water"},
	{name="DESERT", ground=Color3.fromRGB(224, 190, 126), accent=Color3.fromRGB(176, 119, 59), kind="desert"},
	{name="JUNGLE", ground=Color3.fromRGB(56, 129, 70), accent=Color3.fromRGB(27, 82, 43), kind="jungle"},
	{name="SNOW", ground=Color3.fromRGB(207, 231, 243), accent=Color3.fromRGB(126, 184, 216), kind="snow"},
	{name="VOLCANO", ground=Color3.fromRGB(83, 62, 59), accent=Color3.fromRGB(255, 91, 35), kind="volcano"},
	{name="ABYSS OCEAN", ground=Color3.fromRGB(34, 78, 128), accent=Color3.fromRGB(53, 205, 221), kind="water"},
	{name="PREHISTORIC", ground=Color3.fromRGB(145, 130, 87), accent=Color3.fromRGB(89, 119, 58), kind="dino"},
	{name="STORMLANDS", ground=Color3.fromRGB(86, 91, 119), accent=Color3.fromRGB(191, 205, 230), kind="storm"},
	{name="COSMIC", ground=Color3.fromRGB(53, 43, 112), accent=Color3.fromRGB(193, 105, 255), kind="cosmic"},
	{name="CHERRY BLOSSOM", ground=Color3.fromRGB(232, 179, 202), accent=Color3.fromRGB(165, 94, 139), kind="cherry"},
	{name="TITAN TEMPLE", ground=Color3.fromRGB(158, 146, 123), accent=Color3.fromRGB(238, 203, 122), kind="temple"},
	{name="ANGELS & DEMONS", ground=Color3.fromRGB(129, 97, 135), accent=Color3.fromRGB(246, 211, 160), kind="temple"},
	{name="ENCHANTED FOREST", ground=Color3.fromRGB(76, 125, 107), accent=Color3.fromRGB(111, 255, 199), kind="forest"},
	{name="ALIEN PLANET", ground=Color3.fromRGB(86, 68, 140), accent=Color3.fromRGB(134, 255, 100), kind="cosmic"},
}
local routeStart = 390
local segmentLength = 150
local routeWidth = 620
local roadWidth = 92
local routeEnd = routeStart + #zones * segmentLength
local routeCenter = (routeStart + routeEnd) / 2
part("Continuous Route Foundation", Vector3.new(routeWidth, 8, routeEnd - routeStart), Vector3.new(0, -4, routeCenter), grass, Enum.Material.Grass, route)
part("Main Biome Road", Vector3.new(roadWidth, 1, routeEnd - routeStart), Vector3.new(0, 0.5, routeCenter), Color3.fromRGB(87, 91, 96), Enum.Material.Asphalt, route)
part("Road Center Marking", Vector3.new(3, 0.25, routeEnd - routeStart), Vector3.new(0, 1.1, routeCenter), Color3.fromRGB(242, 205, 86), Enum.Material.Neon, route)
part("Left Outer Boundary", Vector3.new(10, 34, routeEnd - routeStart), Vector3.new(-routeWidth / 2, 17, routeCenter), Color3.fromRGB(74, 91, 74), Enum.Material.Concrete, route)
part("Right Outer Boundary Front", Vector3.new(10, 34, 740), Vector3.new(routeWidth / 2, 17, routeStart + 370), Color3.fromRGB(74, 91, 74), Enum.Material.Concrete, route)
part("Right Outer Boundary Back", Vector3.new(10, 34, routeEnd - (routeStart + 820)), Vector3.new(routeWidth / 2, 17, routeStart + 820 + (routeEnd - (routeStart + 820)) / 2), Color3.fromRGB(74, 91, 74), Enum.Material.Concrete, route)

for index, zone in ipairs(zones) do
	local startZ = routeStart + (index - 1) * segmentLength
	local centerZ = startZ + segmentLength / 2
	local area = folder(string.format("%02d - %s", index, zone.name), route)
	part("Biome Left Terrain", Vector3.new((routeWidth - roadWidth) / 2, 2, segmentLength - 2), Vector3.new(-(routeWidth + roadWidth) / 4, 1, centerZ), zone.ground, Enum.Material.Ground, area)
	part("Biome Right Terrain", Vector3.new((routeWidth - roadWidth) / 2, 2, segmentLength - 2), Vector3.new((routeWidth + roadWidth) / 4, 1, centerZ), zone.ground, Enum.Material.Ground, area)

	-- Matching gateway arch at each biome entrance.
	local gateZ = startZ + 8
	part("Biome Gate Left Pillar", Vector3.new(10, 34, 10), Vector3.new(-roadWidth / 2 - 8, 17, gateZ), zone.accent, Enum.Material.SmoothPlastic, area)
	part("Biome Gate Right Pillar", Vector3.new(10, 34, 10), Vector3.new(roadWidth / 2 + 8, 17, gateZ), zone.accent, Enum.Material.SmoothPlastic, area)
	part("Biome Gate Header", Vector3.new(roadWidth + 34, 8, 10), Vector3.new(0, 35, gateZ), zone.accent, Enum.Material.SmoothPlastic, area)
	sign(area, string.format("%02d  %s", index, zone.name), Vector3.new(0, 48, gateZ - 6), 106, zone.accent)

	-- Large props are kept to the sides so the road remains open and readable.
	if zone.kind == "forest" then
		tree(area, -205, centerZ - 28, wood, zone.accent, 1.5)
		tree(area, 205, centerZ + 25, wood, zone.accent, 1.45)
		tree(area, -255, centerZ + 42, wood, zone.accent, 1.1)
		tree(area, 255, centerZ - 40, wood, zone.accent, 1.1)
	elseif zone.kind == "water" then
		part("Lake Water", Vector3.new(150, 2, 72), Vector3.new(-205, 2, centerZ), zone.accent, Enum.Material.Glass, area)
		rock(area, 205, centerZ - 35, Color3.fromRGB(83, 100, 111), 1.5)
		part("Waterfall", Vector3.new(18, 34, 18), Vector3.new(245, 19, centerZ + 30), zone.accent, Enum.Material.Neon, area)
	elseif zone.kind == "desert" then
		for n = 1, 4 do
			part("Sandstone Spire", Vector3.new(15, 26 + n * 5, 15), Vector3.new(-260 + n * 25, 16 + n * 2, centerZ + 25), zone.accent, Enum.Material.Sandstone, area)
		end
		rock(area, 210, centerZ - 36, zone.accent, 1.7)
	elseif zone.kind == "jungle" then
		tree(area, -205, centerZ - 28, wood, zone.accent, 1.8)
		tree(area, 205, centerZ + 28, wood, zone.accent, 1.7)
		rock(area, -255, centerZ + 42, zone.accent, 1.3)
	elseif zone.kind == "snow" then
		part("Ice Spire Left", Vector3.new(15, 42, 15), Vector3.new(-215, 22, centerZ), zone.accent, Enum.Material.Ice, area)
		part("Ice Spire Right", Vector3.new(15, 52, 15), Vector3.new(220, 27, centerZ + 25), zone.accent, Enum.Material.Ice, area)
		rock(area, -265, centerZ - 35, zone.ground, 1.6)
	elseif zone.kind == "volcano" then
		part("Lava Flow", Vector3.new(140, 2, 24), Vector3.new(205, 3, centerZ), zone.accent, Enum.Material.Neon, area)
		rock(area, -215, centerZ - 28, Color3.fromRGB(47, 42, 42), 2)
		part("Volcano Vent", Vector3.new(42, 38, 42), Vector3.new(-245, 19, centerZ + 35), Color3.fromRGB(54, 47, 45), Enum.Material.Slate, area)
	elseif zone.kind == "dino" then
		rock(area, -205, centerZ - 28, Color3.fromRGB(82, 91, 60), 2)
		rock(area, 205, centerZ + 28, Color3.fromRGB(82, 91, 60), 2)
		part("Fossil Monument", Vector3.new(12, 48, 12), Vector3.new(255, 24, centerZ), zone.accent, Enum.Material.Slate, area)
	elseif zone.kind == "storm" then
		part("Storm Obelisk", Vector3.new(22, 54, 22), Vector3.new(215, 28, centerZ), zone.accent, Enum.Material.Metal, area)
		ball("Storm Beacon", 18, Vector3.new(215, 63, centerZ), Color3.fromRGB(225, 235, 255), Enum.Material.Neon, area)
	elseif zone.kind == "cosmic" then
		part("Cosmic Crystal", Vector3.new(16, 48, 16), Vector3.new(-215, 25, centerZ - 25), zone.accent, Enum.Material.Neon, area)
		part("Cosmic Crystal", Vector3.new(16, 58, 16), Vector3.new(215, 30, centerZ + 25), zone.accent, Enum.Material.Neon, area)
		ball("Cosmic Orb", 34, Vector3.new(255, 36, centerZ - 35), zone.accent, Enum.Material.Neon, area)
	elseif zone.kind == "cherry" then
		tree(area, -205, centerZ - 25, Color3.fromRGB(103, 76, 66), zone.accent, 1.5)
		tree(area, 205, centerZ + 25, Color3.fromRGB(103, 76, 66), zone.accent, 1.4)
	elseif zone.kind == "temple" then
		part("Temple Pillar Left", Vector3.new(18, 52, 18), Vector3.new(-225, 26, centerZ), zone.accent, Enum.Material.Marble, area)
		part("Temple Pillar Right", Vector3.new(18, 52, 18), Vector3.new(225, 26, centerZ), zone.accent, Enum.Material.Marble, area)
		part("Temple Crossbeam", Vector3.new(440, 10, 18), Vector3.new(0, 52, centerZ), zone.accent, Enum.Material.Marble, area)
	end
end

-- Event arena branches off the main road and stays physically connected to it.
local events = folder("02 - Event Arena")
local eventZ = routeStart + 5 * segmentLength + 75
part("Event Branch", Vector3.new(180, 1, 22), Vector3.new(390, 0.5, eventZ), path, Enum.Material.Concrete, events)
part("Event Grounds", Vector3.new(210, 2, 190), Vector3.new(505, 1, eventZ + 95), Color3.fromRGB(117, 145, 171), Enum.Material.Slate, events)
part("Event Backdrop", Vector3.new(210, 32, 8), Vector3.new(505, 17, eventZ + 190), Color3.fromRGB(64, 87, 123), Enum.Material.Slate, events)
sign(events, "LIVE EVENTS", Vector3.new(505, 42, eventZ + 184), 130, Color3.fromRGB(74, 131, 191))
ball("Event Core", 32, Vector3.new(505, 19, eventZ + 95), Color3.fromRGB(120, 220, 255), Enum.Material.Neon, events)

-- Decorative perimeter walls frame the playable world without boxing the road in.
local boundary = folder("03 - Arena Boundary")
part("Hub Rear Wall", Vector3.new(760, 32, 10), Vector3.new(0, 16, -405), Color3.fromRGB(80, 111, 75), Enum.Material.Concrete, boundary)
part("Hub Left Wall", Vector3.new(10, 32, 800), Vector3.new(-380, 16, -5), Color3.fromRGB(80, 111, 75), Enum.Material.Concrete, boundary)
part("Hub Right Wall", Vector3.new(10, 32, 800), Vector3.new(380, 16, -5), Color3.fromRGB(80, 111, 75), Enum.Material.Concrete, boundary)

-- Final safety pass: every generated physical part stays anchored.
local anchoredCount = 0
for _, descendant in ipairs(map:GetDescendants()) do
	if descendant:IsA("BasePart") then
		descendant.Anchored = true
		anchoredCount += 1
	end
end

print(string.format("Steal a Slop Monster map rebuilt: hub, 8 fenced plots, treadmills, test-tube incubators, 5 service kiosks, 15 connected biomes, event branch; %d anchored parts.", anchoredCount))

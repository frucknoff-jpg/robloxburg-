-- Steal a Slop Monster
-- MAP BLOCKOUT ONLY. This script creates static, anchored geometry.
-- It intentionally contains no gameplay systems or interactive mechanics.

local Workspace = game:GetService("Workspace")

local MAP_NAME = "SlopMonsterMap"
local existing = Workspace:FindFirstChild(MAP_NAME)
if existing then
	existing:Destroy()
end

local map = Instance.new("Folder")
map.Name = MAP_NAME
map.Parent = Workspace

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

local function modelFolder(name)
	local folder = Instance.new("Folder")
	folder.Name = name
	folder.Parent = map
	return folder
end

local function labelPart(parent, text, position, color)
	local sign = part(text .. " Sign", Vector3.new(54, 2, 10), position, color, Enum.Material.SmoothPlastic, parent)
	sign.CanCollide = false
	local gui = Instance.new("SurfaceGui")
	gui.Name = "ZoneName"
	gui.Face = Enum.NormalId.Front
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	gui.PixelsPerStud = 35
	gui.Parent = sign
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = string.upper(text)
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextScaled = true
	label.Font = Enum.Font.GothamBold
	label.Parent = gui
	return sign
end

local function tree(parent, x, z, trunkColor, leafColor, scale)
	scale = scale or 1
	part("Tree Trunk", Vector3.new(5, 18, 5) * scale, Vector3.new(x, 13 * scale, z), trunkColor, Enum.Material.Wood, parent)
	part("Tree Crown", Vector3.new(17, 17, 17) * scale, Vector3.new(x, 25 * scale, z), leafColor, Enum.Material.Grass, parent, Enum.PartType.Ball)
end

local function rock(parent, x, z, color, scale)
	scale = scale or 1
	local r = part("Rock", Vector3.new(13, 10, 12) * scale, Vector3.new(x, 9 * scale, z), color, Enum.Material.Slate, parent)
	r.Orientation = Vector3.new(0, (x * 7 + z * 3) % 360, 8)
end

local function crystal(parent, x, z, color, scale)
	scale = scale or 1
	local c = part("Crystal", Vector3.new(7, 25, 7) * scale, Vector3.new(x, 15 * scale, z), color, Enum.Material.Neon, parent)
	c.Shape = Enum.PartType.Block
	c.Orientation = Vector3.new(0, 20, 12)
	part("Crystal Base", Vector3.new(13, 3, 13) * scale, Vector3.new(x, 2, z), color, Enum.Material.Glass, parent)
end

local function tower(parent, x, z, bodyColor, trimColor)
	part("Landmark Tower", Vector3.new(22, 48, 22), Vector3.new(x, 28, z), bodyColor, Enum.Material.Slate, parent)
	part("Tower Roof", Vector3.new(30, 8, 30), Vector3.new(x, 56, z), trimColor, Enum.Material.Metal, parent)
	part("Tower Beacon", Vector3.new(7, 18, 7), Vector3.new(x, 69, z), trimColor, Enum.Material.Neon, parent)
end

local zones = {
	{name="Forest", color=Color3.fromRGB(79, 145, 76), accent=Color3.fromRGB(40, 92, 48), kind="forest"},
	{name="Lake", color=Color3.fromRGB(75, 160, 190), accent=Color3.fromRGB(30, 95, 145), kind="water"},
	{name="Desert", color=Color3.fromRGB(220, 177, 103), accent=Color3.fromRGB(166, 111, 53), kind="desert"},
	{name="Jungle", color=Color3.fromRGB(49, 125, 76), accent=Color3.fromRGB(24, 78, 47), kind="forest"},
	{name="Snow", color=Color3.fromRGB(205, 226, 239), accent=Color3.fromRGB(120, 165, 196), kind="snow"},
	{name="Volcano", color=Color3.fromRGB(95, 55, 51), accent=Color3.fromRGB(255, 92, 34), kind="volcano"},
	{name="Abyss Ocean", color=Color3.fromRGB(28, 68, 115), accent=Color3.fromRGB(44, 180, 207), kind="water"},
	{name="Prehistoric", color=Color3.fromRGB(137, 120, 75), accent=Color3.fromRGB(81, 111, 54), kind="desert"},
	{name="Stormlands", color=Color3.fromRGB(80, 83, 111), accent=Color3.fromRGB(180, 190, 220), kind="storm"},
	{name="Cosmic", color=Color3.fromRGB(49, 39, 104), accent=Color3.fromRGB(177, 93, 255), kind="cosmic"},
	{name="Cherry Blossom", color=Color3.fromRGB(225, 166, 190), accent=Color3.fromRGB(151, 91, 133), kind="forest"},
	{name="Titan Temple", color=Color3.fromRGB(150, 139, 117), accent=Color3.fromRGB(235, 197, 112), kind="temple"},
	{name="Angels and Demons", color=Color3.fromRGB(121, 91, 125), accent=Color3.fromRGB(241, 205, 151), kind="temple"},
	{name="Enchanted Forest", color=Color3.fromRGB(71, 112, 100), accent=Color3.fromRGB(105, 255, 196), kind="forest"},
	{name="Alien Planet", color=Color3.fromRGB(83, 65, 133), accent=Color3.fromRGB(114, 255, 94), kind="cosmic"},
}

local TILE_SIZE = 220
local SPACING = 300
local START_X = -600
local START_Z = -300

local zonePositions = {}
for index, zone in ipairs(zones) do
	local row = math.floor((index - 1) / 5)
	local colInRow = (index - 1) % 5
	local col = (row % 2 == 0) and colInRow or (4 - colInRow)
	local x = START_X + col * SPACING
	local z = START_Z + row * SPACING
	zonePositions[index] = Vector3.new(x, 0, z)

	local folder = modelFolder(string.format("%02d - %s", index, zone.name))
	part("Biome Ground", Vector3.new(TILE_SIZE, 12, TILE_SIZE), Vector3.new(x, -6, z), zone.color, Enum.Material.Slate, folder)
	part("Biome Surface", Vector3.new(TILE_SIZE - 10, 2, TILE_SIZE - 10), Vector3.new(x, 1, z), zone.color, Enum.Material.Ground, folder)
	part("Entry Marker", Vector3.new(38, 2, 12), Vector3.new(x, 3, z - 100), zone.accent, Enum.Material.Neon, folder)
	labelPart(folder, zone.name, Vector3.new(x, 15, z - 86), zone.accent)

	-- Four simple perimeter markers make each biome boundary readable.
	for _, offset in ipairs({
		Vector3.new(-96, 10, -96), Vector3.new(96, 10, -96),
		Vector3.new(-96, 10, 96), Vector3.new(96, 10, 96),
	}) do
		part("Boundary Pillar", Vector3.new(8, 20, 8), Vector3.new(x + offset.X, offset.Y, z + offset.Z), zone.accent, Enum.Material.Slate, folder)
	end

	if zone.kind == "forest" then
		tree(folder, x - 58, z + 20, Color3.fromRGB(92, 63, 42), zone.accent, 1.2)
		tree(folder, x + 58, z + 30, Color3.fromRGB(92, 63, 42), zone.accent, 1)
		tree(folder, x + 5, z + 72, Color3.fromRGB(92, 63, 42), zone.accent, 0.85)
	elseif zone.kind == "water" then
		part("Water Feature", Vector3.new(92, 1, 62), Vector3.new(x, 3, z + 30), zone.accent, Enum.Material.Glass, folder)
		part("Waterfall Pillar", Vector3.new(18, 34, 18), Vector3.new(x + 65, 18, z - 42), zone.accent, Enum.Material.Neon, folder)
		rock(folder, x - 66, z - 40, Color3.fromRGB(75, 88, 102), 1.2)
	elseif zone.kind == "desert" then
		for n = 1, 3 do
			local px = x - 65 + n * 55
			part("Sandstone Spire", Vector3.new(15, 30 + n * 5, 15), Vector3.new(px, 17 + n * 2, z + 35), zone.accent, Enum.Material.Sandstone, folder)
		end
		rock(folder, x - 68, z - 55, zone.accent, 1.4)
	elseif zone.kind == "snow" then
		part("Ice Arch Left", Vector3.new(12, 48, 12), Vector3.new(x - 28, 25, z + 35), zone.accent, Enum.Material.Ice, folder)
		part("Ice Arch Right", Vector3.new(12, 48, 12), Vector3.new(x + 28, 25, z + 35), zone.accent, Enum.Material.Ice, folder)
		part("Ice Arch Top", Vector3.new(68, 10, 12), Vector3.new(x, 49, z + 35), zone.accent, Enum.Material.Ice, folder)
		rock(folder, x + 70, z - 48, zone.color, 1.5)
	elseif zone.kind == "volcano" then
		part("Lava Channel", Vector3.new(100, 2, 18), Vector3.new(x, 3, z + 35), zone.accent, Enum.Material.Neon, folder)
		rock(folder, x - 58, z - 38, Color3.fromRGB(48, 42, 42), 2)
		rock(folder, x + 58, z - 38, Color3.fromRGB(48, 42, 42), 1.6)
	elseif zone.kind == "storm" then
		tower(folder, x, z + 25, Color3.fromRGB(48, 52, 72), zone.accent)
		part("Storm Platform", Vector3.new(76, 4, 76), Vector3.new(x, 4, z - 48), Color3.fromRGB(56, 61, 82), Enum.Material.Metal, folder)
	elseif zone.kind == "cosmic" then
		for n = 1, 3 do crystal(folder, x - 65 + n * 55, z + 28, zone.accent, 0.8 + n * 0.12) end
		part("Floating Monument", Vector3.new(32, 32, 32), Vector3.new(x, 42, z - 55), zone.accent, Enum.Material.Neon, folder, Enum.PartType.Ball)
	elseif zone.kind == "temple" then
		tower(folder, x - 35, z + 20, zone.accent, Color3.fromRGB(235, 207, 150))
		tower(folder, x + 35, z + 20, zone.accent, Color3.fromRGB(235, 207, 150))
		part("Temple Bridge", Vector3.new(92, 8, 20), Vector3.new(x, 15, z + 20), zone.color, Enum.Material.Marble, folder)
	end
end

-- Main laboratory hub: a separate safe-looking visual area, with no gameplay scripts.
local hub = modelFolder("00 - Central Laboratory Hub")
local hubCenter = Vector3.new(-600, 0, -600)
part("Hub Foundation", Vector3.new(270, 16, 270), hubCenter + Vector3.new(0, -8, 0), Color3.fromRGB(75, 91, 111), Enum.Material.Metal, hub)
part("Hub Floor", Vector3.new(250, 2, 250), hubCenter + Vector3.new(0, 1, 0), Color3.fromRGB(164, 177, 188), Enum.Material.Concrete, hub)
part("Central Lab Building", Vector3.new(94, 48, 76), hubCenter + Vector3.new(0, 26, 15), Color3.fromRGB(205, 218, 224), Enum.Material.Metal, hub)
part("Lab Roof", Vector3.new(108, 8, 90), hubCenter + Vector3.new(0, 54, 15), Color3.fromRGB(60, 104, 130), Enum.Material.Metal, hub)
part("Lab Door", Vector3.new(18, 30, 2), hubCenter + Vector3.new(0, 17, -24), Color3.fromRGB(45, 80, 103), Enum.Material.Glass, hub)
for _, offset in ipairs({-38, 38}) do
	part("Lab Window", Vector3.new(18, 20, 2), hubCenter + Vector3.new(offset, 27, -24), Color3.fromRGB(105, 220, 235), Enum.Material.Glass, hub)
end
labelPart(hub, "Central Laboratory", hubCenter + Vector3.new(0, 72, -45), Color3.fromRGB(43, 91, 120))

local spawn = Instance.new("SpawnLocation")
spawn.Name = "Visual Spawn Point"
spawn.Size = Vector3.new(18, 2, 18)
spawn.Position = hubCenter + Vector3.new(0, 3, -92)
spawn.Anchored = true
spawn.Neutral = true
spawn.Duration = 0
spawn.Color = Color3.fromRGB(90, 220, 190)
spawn.Material = Enum.Material.Neon
spawn.Parent = hub

-- A simple road follows the biome order in a serpentine route.
local roadColor = Color3.fromRGB(70, 78, 88)
local function roadBetween(a, b, name)
	local midpoint = (a + b) / 2
	local delta = b - a
	local length = delta.Magnitude
	local road = part(name, Vector3.new(26, 2, length + 16), Vector3.new(midpoint.X, 2, midpoint.Z), roadColor, Enum.Material.Asphalt, map)
	road.CFrame = CFrame.lookAt(road.Position, Vector3.new(b.X, road.Position.Y, b.Z))
	return road
end

roadBetween(hubCenter, zonePositions[1], "Hub to Forest Road")
for i = 1, #zonePositions - 1 do
	roadBetween(zonePositions[i], zonePositions[i + 1], "Biome Route " .. i)
end

-- Event area is deliberately separate from the permanent progression route.
local event = modelFolder("EVENT - Rotating Event Grounds")
local eventCenter = Vector3.new(900, 0, 600)
part("Event Island Foundation", Vector3.new(220, 14, 220), eventCenter + Vector3.new(0, -7, 0), Color3.fromRGB(78, 91, 112), Enum.Material.Slate, event)
part("Event Island Surface", Vector3.new(210, 2, 210), eventCenter + Vector3.new(0, 1, 0), Color3.fromRGB(126, 151, 173), Enum.Material.Snow, event)
labelPart(event, "Event Grounds", eventCenter + Vector3.new(0, 16, -82), Color3.fromRGB(67, 105, 144))
crystal(event, 0 + eventCenter.X - 55, eventCenter.Z + 20, Color3.fromRGB(115, 220, 255), 1)
crystal(event, eventCenter.X + 55, eventCenter.Z + 20, Color3.fromRGB(175, 145, 255), 1.2)
tower(event, eventCenter.X, eventCenter.Z + 55, Color3.fromRGB(74, 84, 106), Color3.fromRGB(120, 210, 255))

print("Steal a Slop Monster map blockout created. Static geometry only; no gameplay systems are included.")

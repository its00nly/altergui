local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local Terrain = workspace.Terrain

local ExtraTools = {}

export type BuildDeps = {
	track: (session: any, inst: Instance) -> (),
	okResult: (data: any) -> string,
	errResult: (msg: string) -> string,
	withRecording: (label: string, fn: () -> ()) -> (boolean, any),
	resolvePath: (path: string?) -> Instance?,
	resolveOrCreatePath: (path: string) -> Instance,
	instancePath: (inst: Instance) -> string,
	toVector3: (v: any, fb: Vector3) -> Vector3,
	toColor3: (v: any) -> Color3,
	defaultParent: (session: any, path: string?) -> string,
	MATERIALS: { [string]: Enum.Material },
	SHAPES: { [string]: Enum.PartType },
	createRemote: (session: any, args: any) -> string,
}

function ExtraTools.buildHandlers(deps: BuildDeps): { [string]: (any, any) -> string }
	local function bulkCreateParts(session, args)
		if not args.parts or #args.parts == 0 then
			return deps.errResult("parts array is required")
		end
		if #args.parts > 60 then
			return deps.errResult("Max 60 parts per bulk_create_parts call")
		end
		local ok, data = deps.withRecording("Bulk create parts", function()
			local created = {}
			local parentPath = deps.defaultParent(session, args.parent)
			for _, spec in args.parts do
				local parent = deps.resolveOrCreatePath(spec.parent or parentPath)
				local part = Instance.new("Part")
				part.Name = spec.name or "Part"
				part.Size = deps.toVector3(spec.size, Vector3.new(4, 1, 4))
				part.Position = deps.toVector3(spec.position, Vector3.new(0, 5, 0))
				part.Color = deps.toColor3(spec.color)
				part.Material = deps.MATERIALS[spec.material or "Plastic"] or Enum.Material.Plastic
				part.Shape = deps.SHAPES[spec.shape or "Block"] or Enum.PartType.Block
				part.Anchored = if spec.anchored == nil then true else spec.anchored
				part.CanCollide = if spec.canCollide == nil then true else spec.canCollide
				part.Transparency = spec.transparency or 0
				if spec.zoneType then
					part:SetAttribute("ZoneType", spec.zoneType)
				end
				part.Parent = parent
				deps.track(session, part)
				table.insert(created, deps.instancePath(part))
			end
			return { count = #created, paths = created }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createValueObject(session, args)
		if not args.name or not args.className then
			return deps.errResult("name and className required")
		end
		local valid = { IntValue = true, StringValue = true, BoolValue = true, NumberValue = true, ObjectValue = true }
		if not valid[args.className] then
			return deps.errResult("Invalid value class")
		end
		local ok, data = deps.withRecording("Create value", function()
			local parent = deps.resolveOrCreatePath(args.parent or "ReplicatedStorage")
			local val = Instance.new(args.className)
			val.Name = args.name
			if args.value ~= nil then
				(val :: any).Value = args.value
			end
			val.Parent = parent
			deps.track(session, val)
			return { path = deps.instancePath(val) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createConfiguration(session, args)
		if not args.name then
			return deps.errResult("name required")
		end
		local ok, data = deps.withRecording("Create configuration", function()
			local parent = deps.resolveOrCreatePath(args.parent or "ReplicatedStorage")
			local config = Instance.new("Configuration")
			config.Name = args.name
			config.Parent = parent
			if args.values then
				for key, value in args.values do
					if type(value) == "number" then
						local v = Instance.new("NumberValue")
						v.Name = key
						v.Value = value
						v.Parent = config
					elseif type(value) == "string" then
						local v = Instance.new("StringValue")
						v.Name = key
						v.Value = value
						v.Parent = config
					elseif type(value) == "boolean" then
						local v = Instance.new("BoolValue")
						v.Name = key
						v.Value = value
						v.Parent = config
					end
				end
			end
			deps.track(session, config)
			return { path = deps.instancePath(config) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createDecal(session, args)
		if not args.parent or not args.textureId then
			return deps.errResult("parent and textureId required")
		end
		local ok, data = deps.withRecording("Create decal", function()
			local parent = deps.resolvePath(args.parent)
			if not parent or not parent:IsA("BasePart") then
				error("Parent must be BasePart")
			end
			local decal = Instance.new("Decal")
			decal.Name = args.name or "Decal"
			decal.Texture = if string.find(tostring(args.textureId), "rbxassetid://", 1, true)
				then args.textureId
				else "rbxassetid://" .. tostring(args.textureId)
			decal.Face = Enum.NormalId[args.face or "Top"] or Enum.NormalId.Top
			decal.Parent = parent
			deps.track(session, decal)
			return { path = deps.instancePath(decal) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createMeshPartTool(session, args)
		if not args.name then
			return deps.errResult("name required")
		end
		local ok, data = deps.withRecording("Create MeshPart", function()
			local parent = deps.resolveOrCreatePath(deps.defaultParent(session, args.parent))
			local mesh = Instance.new("MeshPart")
			mesh.Name = args.name
			mesh.Size = deps.toVector3(args.size, Vector3.new(4, 4, 4))
			mesh.Position = deps.toVector3(args.position, Vector3.new(0, 5, 0))
			mesh.Color = deps.toColor3(args.color)
			mesh.Anchored = true
			if args.meshId then
				mesh.MeshId = if string.find(tostring(args.meshId), "rbxassetid://", 1, true)
					then args.meshId
					else "rbxassetid://" .. tostring(args.meshId)
			end
			if args.textureId then
				mesh.TextureID = if string.find(tostring(args.textureId), "rbxassetid://", 1, true)
					then args.textureId
					else "rbxassetid://" .. tostring(args.textureId)
			end
			mesh.Parent = parent
			deps.track(session, mesh)
			return { path = deps.instancePath(mesh) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createBillboardGui(session, args)
		if not args.parent then
			return deps.errResult("parent required")
		end
		local ok, data = deps.withRecording("Create BillboardGui", function()
			local parent = deps.resolvePath(args.parent)
			if not parent or not parent:IsA("BasePart") then
				error("Parent must be BasePart")
			end
			local bb = Instance.new("BillboardGui")
			bb.Name = args.name or "BillboardGui"
			bb.Size = UDim2.new(0, args.width or 100, 0, args.height or 50)
			bb.StudsOffset = Vector3.new(0, args.offsetY or 3, 0)
			bb.AlwaysOnTop = true
			bb.Parent = parent

			if args.text then
				local label = Instance.new("TextLabel")
				label.Size = UDim2.fromScale(1, 1)
				label.BackgroundTransparency = 1
				label.Text = args.text
				label.TextColor3 = deps.toColor3(args.textColor or { 255, 255, 255 })
				label.TextScaled = true
				label.Font = Enum.Font.GothamBold
				label.Parent = bb
			end
			deps.track(session, bb)
			return { path = deps.instancePath(bb) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createSurfaceGui(session, args)
		if not args.parent then
			return deps.errResult("parent required")
		end
		local ok, data = deps.withRecording("Create SurfaceGui", function()
			local parent = deps.resolvePath(args.parent)
			if not parent or not parent:IsA("BasePart") then
				error("Parent must be BasePart")
			end
			local sg = Instance.new("SurfaceGui")
			sg.Name = args.name or "SurfaceGui"
			sg.Face = Enum.NormalId[args.face or "Front"] or Enum.NormalId.Front
			sg.Parent = parent
			deps.track(session, sg)
			return { path = deps.instancePath(sg) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function tagInstance(_session, args)
		if not args.path or not args.tag then
			return deps.errResult("path and tag required")
		end
		local ok, data = deps.withRecording("Tag instance", function()
			local inst = deps.resolvePath(args.path)
			if not inst then
				error("Not found")
			end
			CollectionService:AddTag(inst, args.tag)
			return { path = args.path, tag = args.tag }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function fillTerrain(session, args)
		local ok, data = deps.withRecording("Fill terrain", function()
			local center = deps.toVector3(args.center, Vector3.new(0, 0, 0))
			local size = deps.toVector3(args.size, Vector3.new(64, 8, 64))
			local material = Enum.Material[args.material or "Grass"] or Enum.Material.Grass
			local region = Region3.new(center - size / 2, center + size / 2):ExpandToGrid(4)
			Terrain:FillRegion(region, 4, material)
			if args.color then
				Terrain:SetRegionColor(region, 4, deps.toColor3(args.color))
			end
			return { center = { center.X, center.Y, center.Z }, material = tostring(material) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createSky(_session, args)
		local ok, data = deps.withRecording("Create sky", function()
			local sky = Lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky")
			sky.Parent = Lighting
			if args.skyboxBk then sky.SkyboxBk = args.skyboxBk end
			if args.skyboxDn then sky.SkyboxDn = args.skyboxDn end
			if args.skyboxFt then sky.SkyboxFt = args.skyboxFt end
			if args.skyboxLf then sky.SkyboxLf = args.skyboxLf end
			if args.skyboxRt then sky.SkyboxRt = args.skyboxRt end
			if args.skyboxUp then sky.SkyboxUp = args.skyboxUp end
			return { path = "Lighting/Sky" }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createHighlight(session, args)
		if not args.parent then
			return deps.errResult("parent required")
		end
		local ok, data = deps.withRecording("Create highlight", function()
			local parent = deps.resolvePath(args.parent)
			if not parent then error("Not found") end
			local h = Instance.new("Highlight")
			h.Name = args.name or "Highlight"
			h.FillColor = deps.toColor3(args.fillColor or { 255, 255, 0 })
			h.OutlineColor = deps.toColor3(args.outlineColor or { 255, 255, 255 })
			h.Parent = parent
			deps.track(session, h)
			return { path = deps.instancePath(h) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createVehicleSeat(session, args)
		if not args.name then
			return deps.errResult("name required")
		end
		local ok, data = deps.withRecording("Create vehicle seat", function()
			local parent = deps.resolveOrCreatePath(deps.defaultParent(session, args.parent))
			local seat = Instance.new("VehicleSeat")
			seat.Name = args.name
			seat.Size = deps.toVector3(args.size, Vector3.new(4, 1, 6))
			seat.Position = deps.toVector3(args.position, Vector3.new(0, 3, 0))
			seat.Anchored = true
			seat.MaxSpeed = args.maxSpeed or 50
			seat.Parent = parent
			deps.track(session, seat)
			return { path = deps.instancePath(seat) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createGuiLayout(session, args)
		if not args.name then
			return deps.errResult("name required")
		end
		local ok, data = deps.withRecording("Create GUI layout", function()
			local parentPath = args.parent or "StarterGui"
			local parent = deps.resolveOrCreatePath(parentPath)
			local screen = parent:FindFirstChild(args.name)
			if not screen or not screen:IsA("ScreenGui") then
				screen = Instance.new("ScreenGui")
				screen.Name = args.name
				screen.ResetOnSpawn = false
				screen.Parent = parentPath == "StarterGui" and game:GetService("StarterGui") or parent
			end
			local frame = Instance.new("Frame")
			frame.Name = args.frameName or "MainFrame"
			frame.Size = UDim2.new(0, args.width or 300, 0, args.height or 200)
			frame.Position = UDim2.new(0.5, -(args.width or 300) / 2, 0, 20)
			frame.BackgroundColor3 = deps.toColor3(args.backgroundColor or { 30, 30, 40 })
			frame.BorderSizePixel = 0
			frame.Parent = screen

			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, 8)
			corner.Parent = frame

			local padding = Instance.new("UIPadding")
			padding.PaddingTop = UDim.new(0, 12)
			padding.PaddingBottom = UDim.new(0, 12)
			padding.PaddingLeft = UDim.new(0, 12)
			padding.PaddingRight = UDim.new(0, 12)
			padding.Parent = frame

			local layout = Instance.new("UIListLayout")
			layout.Padding = UDim.new(0, 8)
			layout.SortOrder = Enum.SortOrder.LayoutOrder
			layout.Parent = frame

			if args.title then
				local title = Instance.new("TextLabel")
				title.Name = "Title"
				title.Size = UDim2.new(1, 0, 0, 28)
				title.BackgroundTransparency = 1
				title.Text = args.title
				title.TextColor3 = Color3.new(1, 1, 1)
				title.Font = Enum.Font.GothamBold
				title.TextSize = 18
				title.LayoutOrder = 1
				title.Parent = frame
			end

			deps.track(session, screen)
			return { path = deps.instancePath(screen), framePath = deps.instancePath(frame) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createModuleFromTemplate(session, args)
		if not args.name or not args.template then
			return deps.errResult("name and template required")
		end
		local templates: { [string]: string } = {
			GameConfig = 'return { CoinsPerClick = 1, RebirthMultiplier = 1.5, MaxLevel = 100 }',
			WeaponConfig = 'return { Damage = 25, FireRate = 0.2, Range = 300, Ammo = 30 }',
			QuestConfig = 'return { Quests = { Intro = { Goal = "TalkToNPC", Reward = 50 } } }',
			PetConfig = 'return { Pets = { Cat = { Rarity = "Common", Multiplier = 1.1 } } }',
			ShopConfig = 'return { Items = { Sword = 100, Shield = 75, Potion = 25 } }',
		}
		local source = templates[args.template]
		if not source then
			return deps.errResult("Unknown template: " .. args.template)
		end
		local ok, data = deps.withRecording("Create module", function()
			local parent = deps.resolveOrCreatePath(args.parent or "ReplicatedStorage")
			local mod = Instance.new("ModuleScript")
			mod.Name = args.name
			mod.Source = source
			mod.Parent = parent
			deps.track(session, mod)
			return { path = deps.instancePath(mod), template = args.template }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createWeaponTool(session, args)
		local Templates = require(script.Parent.Templates)
		local gameName = args.gameName or "Game"
		local ok, data = deps.withRecording("Create weapon", function()
			deps.createRemote(session, { name = "FireWeapon", remoteType = "RemoteEvent", parent = "ReplicatedStorage" })
			local parent = deps.resolveOrCreatePath("StarterPack")
			local tool = Instance.new("Tool")
			tool.Name = args.name or "Blaster"
			tool.CanBeDropped = true
			local handle = Instance.new("Part")
			handle.Name = "Handle"
			handle.Size = Vector3.new(1, 1, 3)
			handle.Parent = tool
			tool.Parent = parent
			deps.track(session, tool)
			-- Remote created via separate call if needed
			local localSrc = Templates.apply(Templates.GUN_CLIENT, {})
			local localScript = Instance.new("LocalScript")
			localScript.Name = "GunClient"
			localScript.Source = localSrc
			localScript.Parent = tool

			return { path = deps.instancePath(tool) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createPlatformGrid(session, args)
		local count = math.clamp(args.count or 10, 2, 40)
		local spacing = args.spacing or 8
		local startPos = args.startPosition or { 0, 5, 0 }
		local parts = {}
		for i = 1, count do
			table.insert(parts, {
				name = "Platform" .. i,
				size = args.size or { 6, 1, 6 },
				position = { startPos[1] + (i - 1) * spacing, startPos[2], startPos[3] },
				color = args.color or { 80, 200, 255 },
				material = args.material or "Neon",
				zoneType = if i == count then "Finish" elseif i % 3 == 0 then "Checkpoint" else nil,
			})
		end
		return bulkCreateParts(session, { parts = parts, parent = args.parent })
	end

	local function createSpawnPoints(session, args)
		if not args.positions or #args.positions == 0 then
			return deps.errResult("positions array required")
		end
		local ok, data = deps.withRecording("Create spawns", function()
			local paths = {}
			for i, pos in args.positions do
				local spawn = Instance.new("SpawnLocation")
				spawn.Name = args.namePrefix and (args.namePrefix .. i) or ("Spawn" .. i)
				spawn.Size = deps.toVector3(args.size, Vector3.new(6, 1, 6))
				spawn.Position = deps.toVector3(pos, Vector3.new(0, 1, 0))
				spawn.Anchored = true
				spawn.Neutral = args.neutral ~= false
				spawn.Parent = deps.resolveOrCreatePath(args.parent or "Workspace")
				deps.track(session, spawn)
				table.insert(paths, deps.instancePath(spawn))
			end
			return { count = #paths, paths = paths }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	return {
		bulk_create_parts = bulkCreateParts,
		create_platform_grid = createPlatformGrid,
		create_spawn_points = createSpawnPoints,
		create_value_object = createValueObject,
		create_configuration = createConfiguration,
		create_decal = createDecal,
		create_mesh_part = createMeshPartTool,
		create_billboard_gui = createBillboardGui,
		create_surface_gui = createSurfaceGui,
		tag_instance = tagInstance,
		fill_terrain = fillTerrain,
		create_sky = createSky,
		create_highlight = createHighlight,
		create_vehicle_seat = createVehicleSeat,
		create_gui_layout = createGuiLayout,
		create_module_from_template = createModuleFromTemplate,
		create_weapon_tool = createWeaponTool,
	}
end

return ExtraTools

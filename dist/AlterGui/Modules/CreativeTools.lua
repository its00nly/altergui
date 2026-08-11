-- Particles, models, props, and full UI building tools
local InsertService = game:GetService("InsertService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")

local CreativeTools = {}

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

local PARTICLE_PRESETS: { [string]: { [string]: any } } = {
	fire = {
		Rate = 45,
		Lifetime = NumberRange.new(0.4, 1.0),
		Speed = NumberRange.new(4, 8),
		SpreadAngle = Vector2.new(15, 15),
		Color = ColorSequence.new(Color3.fromRGB(255, 120, 30), Color3.fromRGB(255, 50, 0)),
		Size = NumberSequence.new(0.5, 1.2),
		LightEmission = 1,
		LightInfluence = 0,
	},
	smoke = {
		Rate = 12,
		Lifetime = NumberRange.new(2, 4),
		Speed = NumberRange.new(1, 3),
		SpreadAngle = Vector2.new(30, 30),
		Color = ColorSequence.new(Color3.fromRGB(80, 80, 80), Color3.fromRGB(40, 40, 40)),
		Size = NumberSequence.new(1, 3),
		Transparency = NumberSequence.new(0.3, 1),
	},
	sparkles = {
		Rate = 25,
		Lifetime = NumberRange.new(0.5, 1.5),
		Speed = NumberRange.new(2, 5),
		Color = ColorSequence.new(Color3.fromRGB(255, 255, 200)),
		Size = NumberSequence.new(0.2, 0.5),
		LightEmission = 0.8,
	},
	magic = {
		Rate = 30,
		Lifetime = NumberRange.new(0.8, 1.6),
		Speed = NumberRange.new(3, 6),
		SpreadAngle = Vector2.new(360, 360),
		Color = ColorSequence.new(Color3.fromRGB(180, 80, 255), Color3.fromRGB(80, 200, 255)),
		Size = NumberSequence.new(0.3, 0.8),
		LightEmission = 0.9,
		RotSpeed = NumberRange.new(-180, 180),
	},
	lava = {
		Rate = 20,
		Lifetime = NumberRange.new(1, 2),
		Speed = NumberRange.new(1, 4),
		Color = ColorSequence.new(Color3.fromRGB(255, 100, 0), Color3.fromRGB(200, 30, 0)),
		Size = NumberSequence.new(0.8, 1.5),
		LightEmission = 0.7,
	},
	snow = {
		Rate = 40,
		Lifetime = NumberRange.new(3, 6),
		Speed = NumberRange.new(2, 5),
		SpreadAngle = Vector2.new(45, 45),
		Color = ColorSequence.new(Color3.new(1, 1, 1)),
		Size = NumberSequence.new(0.2, 0.5),
		Drag = 2,
	},
	confetti = {
		Rate = 60,
		Lifetime = NumberRange.new(2, 4),
		Speed = NumberRange.new(8, 15),
		SpreadAngle = Vector2.new(60, 60),
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 80, 80)),
			ColorSequenceKeypoint.new(0.25, Color3.fromRGB(80, 255, 120)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(80, 120, 255)),
			ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 220, 80)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 80, 200)),
		}),
		Size = NumberSequence.new(0.3, 0.6),
		RotSpeed = NumberRange.new(-360, 360),
	},
	heal = {
		Rate = 15,
		Lifetime = NumberRange.new(1, 2),
		Speed = NumberRange.new(2, 4),
		SpreadAngle = Vector2.new(20, 20),
		Color = ColorSequence.new(Color3.fromRGB(80, 255, 120), Color3.fromRGB(200, 255, 200)),
		Size = NumberSequence.new(0.4, 0.8),
		LightEmission = 0.5,
		Acceleration = Vector3.new(0, 4, 0),
	},
	water = {
		Rate = 35,
		Lifetime = NumberRange.new(0.5, 1.2),
		Speed = NumberRange.new(5, 10),
		SpreadAngle = Vector2.new(20, 20),
		Color = ColorSequence.new(Color3.fromRGB(100, 180, 255)),
		Size = NumberSequence.new(0.2, 0.5),
		Transparency = NumberSequence.new(0.2, 0.8),
	},
	dust = {
		Rate = 8,
		Lifetime = NumberRange.new(1, 3),
		Speed = NumberRange.new(1, 3),
		Color = ColorSequence.new(Color3.fromRGB(160, 140, 100)),
		Size = NumberSequence.new(0.5, 1.5),
		Transparency = NumberSequence.new(0.5, 1),
	},
	explosion = {
		Rate = 0,
		Lifetime = NumberRange.new(0.3, 0.8),
		Speed = NumberRange.new(10, 20),
		SpreadAngle = Vector2.new(360, 360),
		Color = ColorSequence.new(Color3.fromRGB(255, 200, 50), Color3.fromRGB(255, 80, 0)),
		Size = NumberSequence.new(0.5, 2),
		LightEmission = 1,
	},
}

local function applyParticlePreset(emitter: ParticleEmitter, presetName: string, colorOverride: Color3?)
	local preset = PARTICLE_PRESETS[presetName]
	if not preset then
		return false
	end
	for key, value in preset do
		if key ~= "Color" or colorOverride == nil then
			(emitter :: any)[key] = value
		end
	end
	if colorOverride then
		emitter.Color = ColorSequence.new(colorOverride)
	end
	emitter.Name = presetName:sub(1, 1):upper() .. presetName:sub(2) .. "Particles"
	return true
end

local function addCorner(parent: GuiObject, radius: number)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = parent
end

local function addStroke(parent: GuiObject, color: Color3, thickness: number)
	local s = Instance.new("UIStroke")
	s.Color = color
	s.Thickness = thickness
	s.Parent = parent
end

local function addPadding(parent: GuiObject, px: number)
	local p = Instance.new("UIPadding")
	p.PaddingTop = UDim.new(0, px)
	p.PaddingBottom = UDim.new(0, px)
	p.PaddingLeft = UDim.new(0, px)
	p.PaddingRight = UDim.new(0, px)
	p.Parent = parent
end

function CreativeTools.buildHandlers(deps: BuildDeps): { [string]: (any, any) -> string }
	local function createParticlePreset(session, args)
		if not args.parent or not args.preset then
			return deps.errResult("parent and preset required")
		end
		local ok, data = deps.withRecording("Particle preset", function()
			local parent = deps.resolvePath(args.parent)
			if not parent or not parent:IsA("BasePart") then
				error("Parent must be BasePart")
			end
			local emitter = Instance.new("ParticleEmitter")
			if not applyParticlePreset(emitter, args.preset, args.color and deps.toColor3(args.color) or nil) then
				error("Unknown preset: " .. tostring(args.preset))
			end
			if args.preset == "explosion" then
				emitter:Emit(args.count or 30)
			end
			emitter.Enabled = if args.enabled == nil then true else args.enabled
			emitter.Parent = parent
			deps.track(session, emitter)
			return { path = deps.instancePath(emitter), preset = args.preset }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createBeam(session, args)
		if not args.part0 or not args.part1 then
			return deps.errResult("part0 and part1 required")
		end
		local ok, data = deps.withRecording("Create beam", function()
			local p0 = deps.resolvePath(args.part0)
			local p1 = deps.resolvePath(args.part1)
			if not p0 or not p1 or not p0:IsA("BasePart") or not p1:IsA("BasePart") then
				error("Both attachments must be BaseParts")
			end
			local a0 = Instance.new("Attachment")
			a0.Name = "BeamAttachment0"
			a0.Parent = p0
			local a1 = Instance.new("Attachment")
			a1.Name = "BeamAttachment1"
			a1.Parent = p1
			local beam = Instance.new("Beam")
			beam.Name = args.name or "Beam"
			beam.Attachment0 = a0
			beam.Attachment1 = a1
			beam.Color = ColorSequence.new(deps.toColor3(args.color or { 100, 200, 255 }))
			beam.Width0 = args.width or 0.5
			beam.Width1 = args.width or 0.5
			beam.LightEmission = args.lightEmission or 0.5
			beam.FaceCamera = true
			beam.Parent = p0
			deps.track(session, beam)
			return { path = deps.instancePath(beam) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createTrail(session, args)
		if not args.parent then
			return deps.errResult("parent required")
		end
		local ok, data = deps.withRecording("Create trail", function()
			local parent = deps.resolvePath(args.parent)
			if not parent or not parent:IsA("BasePart") then
				error("Parent must be BasePart")
			end
			local att0 = Instance.new("Attachment")
			att0.Position = Vector3.new(0, 0.5, 0)
			att0.Parent = parent
			local att1 = Instance.new("Attachment")
			att1.Position = Vector3.new(0, -0.5, 0)
			att1.Parent = parent
			local trail = Instance.new("Trail")
			trail.Name = args.name or "Trail"
			trail.Attachment0 = att0
			trail.Attachment1 = att1
			trail.Color = ColorSequence.new(deps.toColor3(args.color or { 255, 200, 80 }))
			trail.Lifetime = args.lifetime or 0.5
			trail.LightEmission = 0.6
			trail.Parent = parent
			deps.track(session, trail)
			return { path = deps.instancePath(trail) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createFireEffect(session, args)
		if not args.parent then
			return deps.errResult("parent required")
		end
		local ok, data = deps.withRecording("Create fire", function()
			local parent = deps.resolvePath(args.parent)
			if not parent or not parent:IsA("BasePart") then error("Parent must be BasePart") end
			local fire = Instance.new("Fire")
			fire.Name = args.name or "Fire"
			fire.Size = args.size or 5
			fire.Heat = args.heat or 10
			fire.Color = deps.toColor3(args.color or { 255, 100, 0 })
			fire.SecondaryColor = deps.toColor3(args.secondaryColor or { 255, 200, 0 })
			fire.Parent = parent
			deps.track(session, fire)
			return { path = deps.instancePath(fire) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createSparklesEffect(session, args)
		if not args.parent then return deps.errResult("parent required") end
		local ok, data = deps.withRecording("Create sparkles", function()
			local parent = deps.resolvePath(args.parent)
			if not parent or not parent:IsA("BasePart") then error("Parent must be BasePart") end
			local sparkles = Instance.new("Sparkles")
			sparkles.Name = args.name or "Sparkles"
			sparkles.SparkleColor = deps.toColor3(args.color or { 255, 255, 100 })
			sparkles.Parent = parent
			deps.track(session, sparkles)
			return { path = deps.instancePath(sparkles) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createSmokeEffect(session, args)
		if not args.parent then return deps.errResult("parent required") end
		local ok, data = deps.withRecording("Create smoke", function()
			local parent = deps.resolvePath(args.parent)
			if not parent or not parent:IsA("BasePart") then error("Parent must be BasePart") end
			local smoke = Instance.new("Smoke")
			smoke.Name = args.name or "Smoke"
			smoke.Size = args.size or 3
			smoke.RiseVelocity = args.riseVelocity or 5
			smoke.Color = deps.toColor3(args.color or { 100, 100, 100 })
			smoke.Parent = parent
			deps.track(session, smoke)
			return { path = deps.instancePath(smoke) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function buildPropModel(session, args)
		if not args.preset then return deps.errResult("preset required") end
		local pos = deps.toVector3(args.position, Vector3.new(0, 5, 0))

		local ok, data = deps.withRecording("Build prop: " .. args.preset, function()
			local parent = deps.resolveOrCreatePath(deps.defaultParent(session, args.parent))
			local name = args.name or args.preset
			local model = Instance.new("Model")
			model.Name = name
			local primary: BasePart?

			local function makePart(partName, size, offset, color, material, shape)
				local p = Instance.new("Part")
				p.Name = partName
				p.Size = size
				p.Position = pos + offset
				p.Color = color
				p.Material = material or Enum.Material.Plastic
				if shape then p.Shape = shape end
				p.Anchored = true
				p.Parent = model
				deps.track(session, p)
				return p
			end

			if args.preset == "tree" then
				primary = makePart("Trunk", Vector3.new(2, 8, 2), Vector3.new(0, 4, 0), Color3.fromRGB(100, 60, 30), Enum.Material.Wood, Enum.PartType.Cylinder)
				makePart("Leaves", Vector3.new(8, 8, 8), Vector3.new(0, 10, 0), Color3.fromRGB(50, 160, 60), Enum.Material.Grass, Enum.PartType.Ball)
			elseif args.preset == "lamp_post" then
				primary = makePart("Pole", Vector3.new(0.8, 10, 0.8), Vector3.new(0, 5, 0), Color3.fromRGB(60, 60, 70), Enum.Material.Metal)
				local lamp = makePart("Lamp", Vector3.new(2, 1, 2), Vector3.new(0, 10.5, 0), Color3.fromRGB(255, 240, 180), Enum.Material.Neon)
				local light = Instance.new("PointLight")
				light.Brightness = 2
				light.Range = 20
				light.Color = Color3.fromRGB(255, 240, 180)
				light.Parent = lamp
			elseif args.preset == "crate" then
				primary = makePart("Crate", Vector3.new(4, 4, 4), Vector3.new(0, 2, 0), Color3.fromRGB(140, 100, 60), Enum.Material.Wood)
			elseif args.preset == "rock" then
				primary = makePart("Rock", Vector3.new(5, 4, 5), Vector3.new(0, 2, 0), Color3.fromRGB(100, 100, 105), Enum.Material.Slate, Enum.PartType.Ball)
			elseif args.preset == "pillar" then
				primary = makePart("Pillar", Vector3.new(3, 12, 3), Vector3.new(0, 6, 0), Color3.fromRGB(180, 180, 190), Enum.Material.Concrete, Enum.PartType.Cylinder)
			elseif args.preset == "coin" then
				primary = makePart("Coin", Vector3.new(3, 0.4, 3), Vector3.new(0, 2, 0), Color3.fromRGB(255, 210, 50), Enum.Material.Neon, Enum.PartType.Cylinder)
			elseif args.preset == "trophy" then
				primary = makePart("Base", Vector3.new(3, 1, 3), Vector3.new(0, 0.5, 0), Color3.fromRGB(180, 140, 40), Enum.Material.Metal)
				makePart("Cup", Vector3.new(3, 4, 3), Vector3.new(0, 3, 0), Color3.fromRGB(255, 210, 50), Enum.Material.Neon, Enum.PartType.Cylinder)
				makePart("Handles", Vector3.new(4, 0.5, 0.5), Vector3.new(0, 3.5, 0), Color3.fromRGB(255, 210, 50), Enum.Material.Neon)
			elseif args.preset == "chest" then
				primary = makePart("Base", Vector3.new(5, 3, 4), Vector3.new(0, 1.5, 0), Color3.fromRGB(120, 80, 40), Enum.Material.Wood)
				makePart("Lid", Vector3.new(5, 1, 4), Vector3.new(0, 3.5, 0), Color3.fromRGB(100, 65, 30), Enum.Material.Wood)
			elseif args.preset == "door" then
				primary = makePart("Frame", Vector3.new(6, 10, 1), Vector3.new(0, 5, 0), Color3.fromRGB(80, 60, 40), Enum.Material.Wood)
				makePart("Door", Vector3.new(4, 9, 0.5), Vector3.new(0, 4.5, 0), Color3.fromRGB(120, 80, 50), Enum.Material.Wood)
			elseif args.preset == "fence" then
				primary = makePart("Post1", Vector3.new(0.5, 4, 0.5), Vector3.new(-4, 2, 0), Color3.fromRGB(140, 100, 60), Enum.Material.Wood)
				makePart("Post2", Vector3.new(0.5, 4, 0.5), Vector3.new(4, 2, 0), Color3.fromRGB(140, 100, 60), Enum.Material.Wood)
				makePart("Rail1", Vector3.new(9, 0.4, 0.4), Vector3.new(0, 3, 0), Color3.fromRGB(140, 100, 60), Enum.Material.Wood)
				makePart("Rail2", Vector3.new(9, 0.4, 0.4), Vector3.new(0, 1.5, 0), Color3.fromRGB(140, 100, 60), Enum.Material.Wood)
			elseif args.preset == "barrel" then
				primary = makePart("Barrel", Vector3.new(3, 4, 3), Vector3.new(0, 2, 0), Color3.fromRGB(120, 80, 40), Enum.Material.Wood, Enum.PartType.Cylinder)
			elseif args.preset == "sign" then
				primary = makePart("Post", Vector3.new(0.6, 5, 0.6), Vector3.new(0, 2.5, 0), Color3.fromRGB(100, 70, 40), Enum.Material.Wood)
				makePart("Board", Vector3.new(6, 3, 0.4), Vector3.new(0, 5.5, 0), Color3.fromRGB(180, 150, 100), Enum.Material.Wood)
			else
				error("Unknown preset: " .. args.preset)
			end

			if primary then
				model.PrimaryPart = primary
			end
			for _, child in model:GetChildren() do
				if child:IsA("BasePart") and child ~= primary and primary then
					local w = Instance.new("WeldConstraint")
					w.Part0 = primary
					w.Part1 = child
					w.Parent = primary
				end
			end
			model.Parent = parent
			deps.track(session, model)
			return { path = deps.instancePath(model), preset = args.preset, partCount = #model:GetChildren() }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createModelFromParts(session, args)
		if not args.name or not args.parts or #args.parts == 0 then
			return deps.errResult("name and parts array required")
		end
		local ok, data = deps.withRecording("Create model", function()
			local parent = deps.resolveOrCreatePath(deps.defaultParent(session, args.parent))
			local model = Instance.new("Model")
			model.Name = args.name
			local created: { [string]: BasePart } = {}
			local basePos = deps.toVector3(args.position, Vector3.new(0, 0, 0))

			for _, spec in args.parts do
				local part = Instance.new("Part")
				part.Name = spec.name or "Part"
				part.Size = deps.toVector3(spec.size, Vector3.new(2, 2, 2))
				part.Position = basePos + deps.toVector3(spec.position, Vector3.new(0, 0, 0))
				part.Color = deps.toColor3(spec.color)
				part.Material = deps.MATERIALS[spec.material or "Plastic"] or Enum.Material.Plastic
				if spec.shape then
					part.Shape = deps.SHAPES[spec.shape] or Enum.PartType.Block
				end
				part.Anchored = true
				part.Parent = model
				created[part.Name] = part
			end

			if args.weldAll ~= false then
				local primaryName = args.primaryPart or args.parts[1].name
				local primary = created[primaryName]
				if primary then
					model.PrimaryPart = primary
					for _, part in created do
						if part ~= primary then
							local w = Instance.new("WeldConstraint")
							w.Part0 = primary
							w.Part1 = part
							w.Parent = primary
						end
					end
				end
			end

			model.Parent = parent
			deps.track(session, model)
			return { path = deps.instancePath(model), partCount = #args.parts }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createWedgePart(session, args)
		if not args.name then return deps.errResult("name required") end
		local ok, data = deps.withRecording("Create wedge", function()
			local parent = deps.resolveOrCreatePath(deps.defaultParent(session, args.parent))
			local wedge = Instance.new("WedgePart")
			wedge.Name = args.name
			wedge.Size = deps.toVector3(args.size, Vector3.new(4, 2, 4))
			wedge.Position = deps.toVector3(args.position, Vector3.new(0, 5, 0))
			wedge.Color = deps.toColor3(args.color)
			wedge.Material = deps.MATERIALS[args.material or "Plastic"] or Enum.Material.Plastic
			wedge.Anchored = true
			wedge.Parent = parent
			deps.track(session, wedge)
			return { path = deps.instancePath(wedge) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createTrussPart(session, args)
		if not args.name then return deps.errResult("name required") end
		local ok, data = deps.withRecording("Create truss", function()
			local parent = deps.resolveOrCreatePath(deps.defaultParent(session, args.parent))
			local truss = Instance.new("TrussPart")
			truss.Name = args.name
			truss.Size = deps.toVector3(args.size, Vector3.new(4, 12, 2))
			truss.Position = deps.toVector3(args.position, Vector3.new(0, 6, 0))
			truss.Color = deps.toColor3(args.color)
			truss.Anchored = true
			truss.Parent = parent
			deps.track(session, truss)
			return { path = deps.instancePath(truss) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createSpecialMesh(session, args)
		if not args.parent or not args.meshType then
			return deps.errResult("parent and meshType required")
		end
		local ok, data = deps.withRecording("Create special mesh", function()
			local parent = deps.resolvePath(args.parent)
			if not parent or not parent:IsA("BasePart") then error("Parent must be BasePart") end
			local mesh = Instance.new("SpecialMesh")
			mesh.Name = args.name or "Mesh"
			mesh.MeshType = Enum.MeshType[args.meshType] or Enum.MeshType.Brick
			if args.meshId then
				mesh.MeshId = if string.find(tostring(args.meshId), "rbxassetid://", 1, true)
					then args.meshId else "rbxassetid://" .. tostring(args.meshId)
			end
			if args.scale then
				mesh.Scale = deps.toVector3(args.scale, Vector3.new(1, 1, 1))
			end
			mesh.Parent = parent
			deps.track(session, mesh)
			return { path = deps.instancePath(mesh), meshType = args.meshType }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function insertModels(session, args)
		if not args.assetIds or #args.assetIds == 0 then
			return deps.errResult("assetIds array required")
		end
		if #args.assetIds > 10 then
			return deps.errResult("Max 10 models per call")
		end
		local ok, data = deps.withRecording("Insert models", function()
			local parent = deps.resolveOrCreatePath(args.parent or "Workspace")
			local inserted = {}
			local offset = deps.toVector3(args.startPosition, Vector3.new(0, 0, 0))
			for i, assetId in args.assetIds do
				local id = tonumber(assetId)
				if id then
					local loaded = InsertService:LoadAsset(id)
					for _, child in loaded:GetChildren() do
						child.Parent = parent
						if child:IsA("Model") and child.PrimaryPart then
							child:SetPrimaryPartCFrame(CFrame.new(offset + Vector3.new((i - 1) * 10, 0, 0)))
						elseif child:IsA("BasePart") then
							child.Position = offset + Vector3.new((i - 1) * 10, 0, 0)
						end
						deps.track(session, child)
						table.insert(inserted, deps.instancePath(child))
					end
					loaded:Destroy()
				end
			end
			return { count = #inserted, paths = inserted }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createStyledWidget(session, args)
		if not args.widgetType or not args.name then
			return deps.errResult("widgetType and name required")
		end
		local ok, data = deps.withRecording("Create styled widget", function()
			local parentPath = args.parent or "StarterGui"
			local parent = deps.resolveOrCreatePath(parentPath)
			if parentPath:find("^StarterGui") and not parent:IsA("ScreenGui") and not parent:IsA("GuiObject") then
				local sg = parent:FindFirstChildOfClass("ScreenGui")
				if not sg then
					sg = Instance.new("ScreenGui")
					sg.Name = "GameUI"
					sg.ResetOnSpawn = false
					sg.Parent = StarterGui
					deps.track(session, sg)
				end
				parent = sg
			end

			local widget: GuiObject
			if args.widgetType == "button" then
				widget = Instance.new("TextButton")
				(widget :: TextButton).Text = args.text or "Button"
				(widget :: TextButton).Font = Enum.Font.GothamBold
				(widget :: TextButton).TextSize = args.textSize or 16
				(widget :: TextButton).AutoButtonColor = true
			elseif args.widgetType == "label" then
				widget = Instance.new("TextLabel")
				(widget :: TextLabel).Text = args.text or "Label"
				(widget :: TextLabel).Font = Enum.Font.Gotham
				(widget :: TextLabel).TextSize = args.textSize or 14
				(widget :: TextLabel).BackgroundTransparency = if args.transparent == false then 0 else 1
			elseif args.widgetType == "image" then
				widget = Instance.new("ImageLabel")
				(widget :: ImageLabel).BackgroundTransparency = 1
				if args.imageId then
					(widget :: ImageLabel).Image = if string.find(tostring(args.imageId), "rbxassetid://", 1, true)
						then args.imageId else "rbxassetid://" .. tostring(args.imageId)
				end
			else
				error("widgetType must be button, label, or image")
			end

			widget.Name = args.name
			local w, h = args.width or 160, args.height or 40
			widget.Size = UDim2.new(0, w, 0, h)
			if args.position then
				local p = args.position
				widget.Position = UDim2.new(p[1] or 0, p[2] or 0, p[3] or 0, p[4] or 0)
			end
			if args.backgroundColor and widget:IsA("GuiObject") then
				widget.BackgroundColor3 = deps.toColor3(args.backgroundColor)
				if widget:IsA("TextLabel") then
					(widget :: TextLabel).BackgroundTransparency = 0
				end
			end
			if args.textColor then
				(widget :: any).TextColor3 = deps.toColor3(args.textColor)
			end

			addCorner(widget, args.cornerRadius or 8)
			if args.strokeThickness then
				addStroke(widget, deps.toColor3(args.strokeColor or { 255, 255, 255 }), args.strokeThickness)
			end
			widget.Parent = parent
			deps.track(session, widget)
			return { path = deps.instancePath(widget), widgetType = args.widgetType }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createProgressBar(session, args)
		if not args.name then return deps.errResult("name required") end
		local ok, data = deps.withRecording("Create progress bar", function()
			local parent = deps.resolveOrCreatePath(args.parent or "StarterGui")
			if not parent:IsA("GuiObject") and not parent:IsA("ScreenGui") then
				local sg = Instance.new("ScreenGui")
				sg.Name = "HUD"
				sg.ResetOnSpawn = false
				sg.Parent = StarterGui
				parent = sg
			end

			local frame = Instance.new("Frame")
			frame.Name = args.name
			frame.Size = UDim2.new(0, args.width or 200, 0, args.height or 24)
			if args.position then
				local p = args.position
				frame.Position = UDim2.new(p[1] or 0, p[2] or 20, p[3] or 0, p[4] or 20)
			end
			frame.BackgroundColor3 = deps.toColor3(args.backgroundColor or { 40, 40, 50 })
			frame.BorderSizePixel = 0
			addCorner(frame, 6)
			frame.Parent = parent

			local fill = Instance.new("Frame")
			fill.Name = "Fill"
			fill.Size = UDim2.new(args.fillAmount or 1, 0, 1, 0)
			fill.BackgroundColor3 = deps.toColor3(args.fillColor or { 80, 220, 120 })
			fill.BorderSizePixel = 0
			addCorner(fill, 6)
			fill.Parent = frame

			if args.label then
				local lbl = Instance.new("TextLabel")
				lbl.Size = UDim2.fromScale(1, 1)
				lbl.BackgroundTransparency = 1
				lbl.Text = args.label
				lbl.TextColor3 = Color3.new(1, 1, 1)
				lbl.Font = Enum.Font.GothamBold
				lbl.TextSize = 12
				lbl.Parent = frame
			end

			deps.track(session, frame)
			return { path = deps.instancePath(frame), fillPath = deps.instancePath(fill) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createHud(session, args)
		if not args.name then return deps.errResult("name required") end
		local ok, data = deps.withRecording("Create HUD", function()
			local sg = Instance.new("ScreenGui")
			sg.Name = args.name
			sg.ResetOnSpawn = false
			sg.Parent = StarterGui
			deps.track(session, sg)

			local layoutOrder = 1
			if args.title then
				local title = Instance.new("TextLabel")
				title.Name = "Title"
				title.Size = UDim2.new(0, 300, 0, 36)
				title.Position = UDim2.new(0.5, -150, 0, 12)
				title.BackgroundTransparency = 1
				title.Text = args.title
				title.TextColor3 = Color3.new(1, 1, 1)
				title.Font = Enum.Font.GothamBold
				title.TextSize = 22
				title.Parent = sg
				layoutOrder += 1
			end

			local statFrame = Instance.new("Frame")
			statFrame.Name = "StatsPanel"
			statFrame.Size = UDim2.new(0, 220, 0, 120)
			statFrame.Position = UDim2.new(0, 16, 0, 16)
			statFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
			statFrame.BackgroundTransparency = 0.2
			statFrame.BorderSizePixel = 0
			addCorner(statFrame, 10)
			addPadding(statFrame, 10)
			statFrame.Parent = sg

			local list = Instance.new("UIListLayout")
			list.Padding = UDim.new(0, 6)
			list.SortOrder = Enum.SortOrder.LayoutOrder
			list.Parent = statFrame

			local stats = args.stats or { "Coins", "Score" }
			for i, statName in stats do
				local row = Instance.new("TextLabel")
				row.Name = statName .. "Label"
				row.Size = UDim2.new(1, 0, 0, 22)
				row.BackgroundTransparency = 1
				row.Text = statName .. ": 0"
				row.TextColor3 = Color3.new(1, 1, 1)
				row.Font = Enum.Font.Gotham
				row.TextSize = 14
				row.TextXAlignment = Enum.TextXAlignment.Left
				row.LayoutOrder = i
				row.Parent = statFrame
			end

			if args.showHealth ~= false then
				local healthBg = Instance.new("Frame")
				healthBg.Name = "HealthBar"
				healthBg.Size = UDim2.new(0, 200, 0, 20)
				healthBg.Position = UDim2.new(0, 16, 1, -36)
				healthBg.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
				healthBg.BorderSizePixel = 0
				addCorner(healthBg, 6)
				healthBg.Parent = sg
				local healthFill = Instance.new("Frame")
				healthFill.Name = "Fill"
				healthFill.Size = UDim2.new(1, 0, 1, 0)
				healthFill.BackgroundColor3 = Color3.fromRGB(80, 220, 100)
				healthFill.BorderSizePixel = 0
				addCorner(healthFill, 6)
				healthFill.Parent = healthBg
			end

			if args.showTimer then
				local timer = Instance.new("TextLabel")
				timer.Name = "TimerLabel"
				timer.Size = UDim2.new(0, 120, 0, 32)
				timer.Position = UDim2.new(0.5, -60, 0, 12)
				timer.BackgroundTransparency = 1
				timer.Text = args.timerText or "0:00"
				timer.TextColor3 = Color3.new(1, 1, 1)
				timer.Font = Enum.Font.GothamBold
				timer.TextSize = 24
				timer.Parent = sg
			end

			return { path = deps.instancePath(sg), stats = stats }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createShopUi(session, args)
		if not args.name then return deps.errResult("name required") end
		local items = args.items or {
			{ id = "Sword", name = "Sword", price = 100 },
			{ id = "Shield", name = "Shield", price = 75 },
		}
		local ok, data = deps.withRecording("Create shop UI", function()
			local sg = Instance.new("ScreenGui")
			sg.Name = args.name
			sg.ResetOnSpawn = false
			sg.Parent = StarterGui
			deps.track(session, sg)

			local panel = Instance.new("Frame")
			panel.Name = "ShopPanel"
			panel.Size = UDim2.new(0, args.width or 360, 0, args.height or 400)
			panel.Position = UDim2.new(0.5, -(args.width or 360) / 2, 0.5, -(args.height or 400) / 2)
			panel.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
			panel.BorderSizePixel = 0
			addCorner(panel, 12)
			addStroke(panel, Color3.fromRGB(99, 102, 241), 2)
			addPadding(panel, 16)
			panel.Parent = sg

			local title = Instance.new("TextLabel")
			title.Size = UDim2.new(1, 0, 0, 32)
			title.BackgroundTransparency = 1
			title.Text = args.title or "Shop"
			title.TextColor3 = Color3.new(1, 1, 1)
			title.Font = Enum.Font.GothamBold
			title.TextSize = 20
			title.Parent = panel

			local scroll = Instance.new("ScrollingFrame")
			scroll.Name = "ItemList"
			scroll.Size = UDim2.new(1, 0, 1, -48)
			scroll.Position = UDim2.new(0, 0, 0, 40)
			scroll.BackgroundTransparency = 1
			scroll.ScrollBarThickness = 6
			scroll.CanvasSize = UDim2.new(0, 0, 0, #items * 56)
			scroll.Parent = panel

			local list = Instance.new("UIListLayout")
			list.Padding = UDim.new(0, 8)
			list.SortOrder = Enum.SortOrder.LayoutOrder
			list.Parent = scroll

			for i, item in items do
				local row = Instance.new("Frame")
				row.Name = "Item_" .. (item.id or i)
				row.Size = UDim2.new(1, -8, 0, 48)
				row.BackgroundColor3 = Color3.fromRGB(36, 36, 48)
				row.BorderSizePixel = 0
				addCorner(row, 8)
				row.LayoutOrder = i
				row.Parent = scroll

				local lbl = Instance.new("TextLabel")
				lbl.Size = UDim2.new(0.6, 0, 1, 0)
				lbl.Position = UDim2.new(0, 12, 0, 0)
				lbl.BackgroundTransparency = 1
				lbl.Text = (item.name or item.id) .. " — " .. (item.price or 0) .. " coins"
				lbl.TextColor3 = Color3.new(1, 1, 1)
				lbl.Font = Enum.Font.Gotham
				lbl.TextSize = 14
				lbl.TextXAlignment = Enum.TextXAlignment.Left
				lbl.Parent = row

				local btn = Instance.new("TextButton")
				btn.Name = "BuyButton"
				btn.Size = UDim2.new(0, 72, 0, 32)
				btn.Position = UDim2.new(1, -84, 0.5, -16)
				btn.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
				btn.Text = "Buy"
				btn.TextColor3 = Color3.new(1, 1, 1)
				btn.Font = Enum.Font.GothamBold
				btn.TextSize = 14
				addCorner(btn, 6)
				btn:SetAttribute("ItemId", item.id or item.name)
				btn.Parent = row
			end

			return { path = deps.instancePath(sg), itemCount = #items }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function createMenuScreen(session, args)
		if not args.name then return deps.errResult("name required") end
		local ok, data = deps.withRecording("Create menu screen", function()
			local sg = Instance.new("ScreenGui")
			sg.Name = args.name
			sg.ResetOnSpawn = false
			sg.Parent = StarterGui
			deps.track(session, sg)

			local bg = Instance.new("Frame")
			bg.Name = "Background"
			bg.Size = UDim2.fromScale(1, 1)
			bg.BackgroundColor3 = deps.toColor3(args.backgroundColor or { 15, 15, 25 })
			bg.BorderSizePixel = 0
			bg.Parent = sg

			local title = Instance.new("TextLabel")
			title.Name = "Title"
			title.Size = UDim2.new(0, 500, 0, 60)
			title.Position = UDim2.new(0.5, -250, 0.35, -30)
			title.BackgroundTransparency = 1
			title.Text = args.title or "My Game"
			title.TextColor3 = Color3.new(1, 1, 1)
			title.Font = Enum.Font.GothamBold
			title.TextSize = 42
			title.Parent = bg

			if args.subtitle then
				local sub = Instance.new("TextLabel")
				sub.Size = UDim2.new(0, 400, 0, 28)
				sub.Position = UDim2.new(0.5, -200, 0.35, 36)
				sub.BackgroundTransparency = 1
				sub.Text = args.subtitle
				sub.TextColor3 = Color3.fromRGB(180, 180, 200)
				sub.Font = Enum.Font.Gotham
				sub.TextSize = 16
				sub.Parent = bg
			end

			local playBtn = Instance.new("TextButton")
			playBtn.Name = "PlayButton"
			playBtn.Size = UDim2.new(0, 200, 0, 52)
			playBtn.Position = UDim2.new(0.5, -100, 0.55, 0)
			playBtn.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
			playBtn.Text = args.playButtonText or "Play"
			playBtn.TextColor3 = Color3.new(1, 1, 1)
			playBtn.Font = Enum.Font.GothamBold
			playBtn.TextSize = 20
			addCorner(playBtn, 10)
			addStroke(playBtn, Color3.fromRGB(129, 140, 248), 2)
			playBtn.Parent = bg

			return { path = deps.instancePath(sg) }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function applyUiStyle(session, args)
		if not args.path then return deps.errResult("path required") end
		local ok, data = deps.withRecording("Apply UI style", function()
			local inst = deps.resolvePath(args.path)
			if not inst or not inst:IsA("GuiObject") then
				error("Path must be a GuiObject")
			end
			local applied = {}
			if args.cornerRadius then
				addCorner(inst, args.cornerRadius)
				table.insert(applied, "UICorner")
			end
			if args.strokeThickness then
				addStroke(inst, deps.toColor3(args.strokeColor or { 255, 255, 255 }), args.strokeThickness)
				table.insert(applied, "UIStroke")
			end
			if args.padding then
				addPadding(inst, args.padding)
				table.insert(applied, "UIPadding")
			end
			if args.gradient then
				local grad = Instance.new("UIGradient")
				grad.Color = ColorSequence.new(
					deps.toColor3(args.gradient[1] or { 99, 102, 241 }),
					deps.toColor3(args.gradient[2] or { 129, 140, 248 })
				)
				grad.Parent = inst
				table.insert(applied, "UIGradient")
			end
			return { path = args.path, applied = applied }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function scaffoldVisualPolish(session, args)
		local gameName = args.gameName or (session.gameRoot and session.gameRoot.Name) or "Game"
		local genre = string.lower(args.genre or "default")
		local ok, data = deps.withRecording("Visual polish", function()
			local results = {}

			if genre == "horror" then
				Lighting.ClockTime = 0
				Lighting.Brightness = 0.5
				Lighting.Ambient = Color3.fromRGB(20, 20, 30)
			elseif genre == "obby" or genre == "simulator" then
				Lighting.ClockTime = 14
				Lighting.Brightness = 2
				Lighting.Ambient = Color3.fromRGB(180, 180, 200)
			else
				Lighting.ClockTime = args.clockTime or 12
				Lighting.Brightness = args.brightness or 1.5
			end
			table.insert(results, "lighting")

			local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
			atmosphere.Parent = Lighting
			atmosphere.Density = if genre == "horror" then 0.4 else 0.25
			atmosphere.Haze = if genre == "horror" then 2 else 0.5
			table.insert(results, "atmosphere")

			local finishPart = deps.resolvePath(args.finishPartPath)
			if finishPart and finishPart:IsA("BasePart") then
				local emitter = Instance.new("ParticleEmitter")
				applyParticlePreset(emitter, "confetti")
				emitter.Rate = 15
				emitter.Parent = finishPart
				deps.track(session, emitter)
				table.insert(results, "finish_particles")
			end

			return { gameName = gameName, genre = genre, applied = results }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function bulkParticleEffects(session, args)
		if not args.targets or #args.targets == 0 then
			return deps.errResult("targets array required")
		end
		local ok, data = deps.withRecording("Bulk particles", function()
			local created = {}
			for _, target in args.targets do
				local parent = deps.resolvePath(target.path)
				if parent and parent:IsA("BasePart") then
					local emitter = Instance.new("ParticleEmitter")
					if applyParticlePreset(emitter, target.preset or args.preset or "sparkles") then
						emitter.Parent = parent
						deps.track(session, emitter)
						table.insert(created, { path = deps.instancePath(emitter), preset = target.preset or args.preset })
					end
				end
			end
			return { count = #created, effects = created }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	local function bulkBuildProps(session, args)
		if not args.props or #args.props == 0 then
			return deps.errResult("props array required")
		end
		if #args.props > 20 then
			return deps.errResult("Max 20 props per call")
		end
		local ok, data = deps.withRecording("Bulk props", function()
			local created = {}
			for _, spec in args.props do
				local resultJson = buildPropModel(session, {
					preset = spec.preset,
					name = spec.name,
					position = spec.position,
					parent = spec.parent or args.parent,
				})
				local okDecode, decoded = pcall(function()
					return game:GetService("HttpService"):JSONDecode(resultJson)
				end)
				if okDecode and decoded.success then
					table.insert(created, decoded.result.path)
				end
			end
			return { count = #created, paths = created }
		end)
		if not ok then return deps.errResult(tostring(data)) end
		return deps.okResult(data)
	end

	return {
		create_particle_preset = createParticlePreset,
		create_beam = createBeam,
		create_trail = createTrail,
		create_fire = createFireEffect,
		create_sparkles = createSparklesEffect,
		create_smoke = createSmokeEffect,
		build_prop_model = buildPropModel,
		create_model_from_parts = createModelFromParts,
		create_wedge = createWedgePart,
		create_truss = createTrussPart,
		create_special_mesh = createSpecialMesh,
		insert_models = insertModels,
		create_styled_widget = createStyledWidget,
		create_progress_bar = createProgressBar,
		create_hud = createHud,
		create_shop_ui = createShopUi,
		create_menu_screen = createMenuScreen,
		apply_ui_style = applyUiStyle,
		scaffold_visual_polish = scaffoldVisualPolish,
		bulk_particle_effects = bulkParticleEffects,
		bulk_build_props = bulkBuildProps,
	}
end

return CreativeTools

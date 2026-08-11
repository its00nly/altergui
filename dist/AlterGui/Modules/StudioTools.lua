local ChangeHistoryService = game:GetService("ChangeHistoryService")
local GameSystems = require(script.Parent.GameSystems)
local ExtraTools = require(script.Parent.ExtraTools)
local CreativeTools = require(script.Parent.CreativeTools)
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local LogService = game:GetService("LogService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Selection = game:GetService("Selection")
local ServerScriptService = game:GetService("ServerScriptService")
local SoundService = game:GetService("SoundService")
local InsertService = game:GetService("InsertService")
local Teams = game:GetService("Teams")
local StarterGui = game:GetService("StarterGui")
local StarterPlayer = game:GetService("StarterPlayer")
local Workspace = game:GetService("Workspace")

export type Session = {
	created: { Instance },
	gameRoot: Folder?,
	logBuffer: { { message: string, messageType: string, time: number } },
	logConnection: RBXScriptConnection?,
	finished: boolean,
	summary: string?,
}

local StudioTools = {}

local ROOT_SERVICES: { [string]: Instance } = {
	Workspace = Workspace,
	ReplicatedStorage = ReplicatedStorage,
	StarterPack = StarterPlayer:FindFirstChild("StarterPack") or StarterPlayer,
	ServerScriptService = ServerScriptService,
	StarterGui = StarterGui,
	StarterPlayer = StarterPlayer,
	StarterPlayerScripts = StarterPlayer:FindFirstChild("StarterPlayerScripts") or StarterPlayer,
	Teams = Teams,
	SoundService = SoundService,
}

local MATERIALS: { [string]: Enum.Material } = {
	Plastic = Enum.Material.Plastic,
	Grass = Enum.Material.Grass,
	Metal = Enum.Material.Metal,
	Neon = Enum.Material.Neon,
	Wood = Enum.Material.Wood,
	Concrete = Enum.Material.Concrete,
	Ice = Enum.Material.Ice,
	Glass = Enum.Material.Glass,
	Slate = Enum.Material.Slate,
	Sand = Enum.Material.Sand,
	Brick = Enum.Material.Brick,
}

local SHAPES: { [string]: Enum.PartType } = {
	Block = Enum.PartType.Block,
	Ball = Enum.PartType.Ball,
	Cylinder = Enum.PartType.Cylinder,
}

local SCRIPT_TYPES = {
local MAX_LOG_BUFFER = 200
local MAX_TREE_RESULTS = 80
local MAX_SCRIPT_LINES = 500

	Script = true,
	LocalScript = true,
	local session: Session = {
}

function StudioTools.newSession(): Session
	ChangeHistoryService:SetWaypoint("Before AlterGui build")
		logBuffer = {},
		logConnection = nil,
	return {

	session.logConnection = LogService.MessageOut:Connect(function(message, messageType)
		table.insert(session.logBuffer, {
			message = message,
			messageType = tostring(messageType),
			time = os.clock(),
		})
		while #session.logBuffer > MAX_LOG_BUFFER do
			table.remove(session.logBuffer, 1)
		end
	end)

	return session
		created = {},
		gameRoot = nil,
		finished = false,
	if session.logConnection then
		session.logConnection:Disconnect()
		session.logConnection = nil
	end
		summary = nil,
	}
end

function StudioTools.finalizeSession(session: Session)
	ChangeHistoryService:SetWaypoint("After AlterGui build")
end

local function toVector3(values: any, fallback: Vector3): Vector3
	if typeof(values) == "Vector3" then
		return values
	end
	if type(values) == "table" and #values >= 3 then
		return Vector3.new(values[1], values[2], values[3])
	end
	return fallback
end

local function toColor3(values: any): Color3
	if typeof(values) == "Color3" then
		return values
	end
	if type(values) == "table" and #values >= 3 then
		return Color3.fromRGB(values[1], values[2], values[3])
	end
	return Color3.fromRGB(163, 162, 165)
end

local function instancePath(instance: Instance): string
	local parts = { instance.Name }
	local current = instance.Parent
	while current and current ~= game do
		table.insert(parts, 1, current.Name)
		current = current.Parent
	end
	return table.concat(parts, "/")
end

function StudioTools.resolvePath(path: string?): Instance?
	if path == nil or path == "" then
		return Workspace
	end

	local segments = string.split(path, "/")
	local root = ROOT_SERVICES[segments[1]]
	if root == nil then
		return nil
	end

	local current: Instance = root
	for index = 2, #segments do
		local child = current:FindFirstChild(segments[index])
		if child == nil then
			return nil
		end
		current = child
	return HttpService:JSONEncode({ success = true, result = data })

local function resolveOrCreatePath(path: string): Instance
	local segments = string.split(path, "/")
	return HttpService:JSONEncode({ success = false, error = message })
		local child = current:FindFirstChild(segments[index])
		if child == nil then
local function withRecording(label: string, callback: () -> ()): (boolean, any)
	local recording = ChangeHistoryService:TryBeginRecording("AI Game Builder", label)
	local ok, result = pcall(callback)
	if recording then
		recording:Finish()
	end
	if not ok then
		return false, result
	end
	return true, result
end

local function serializeProperties(instance: Instance): { [string]: any }
	local props: { [string]: any } = {}
	if instance:IsA("BasePart") then
		props.Size = { instance.Size.X, instance.Size.Y, instance.Size.Z }
		props.Position = { instance.Position.X, instance.Position.Y, instance.Position.Z }
		props.Color = {
			math.floor(instance.Color.R * 255),
			math.floor(instance.Color.G * 255),
			math.floor(instance.Color.B * 255),
		}
		props.Material = tostring(instance.Material):match("%.(%w+)$")
		props.Anchored = instance.Anchored
		props.CanCollide = instance.CanCollide
		props.Transparency = instance.Transparency
	elseif instance:IsA("LuaSourceContainer") then
		props.SourceLines = #string.split(instance.Source, "\n")
	elseif instance:IsA("GuiObject") then
	local recording = ChangeHistoryService:TryBeginRecording("AlterGui", label)
		props.Visible = instance.Visible
	end
	return props
end

-- Tool implementations

			child = Instance.new("Folder")
			child.Name = segments[index]
	local ok, data = withRecording("Create game root", function()
		local existing = Workspace:FindFirstChild(name)
		if existing and existing:IsA("Folder") then
			return { path = instancePath(existing), message = "Using existing game root" }
	local ok, data = withRecording("Create folder", function()
		local parent = resolveOrCreatePath(parentPath)
		local folder = parent:FindFirstChild(args.name)
		if folder == nil then
			folder = Instance.new("Folder")
			folder.Name = args.name
			folder.Parent = parent
		end
		return { path = instancePath(folder) }
	end)
	if not ok then
		return errResult(tostring(data))
		track(session, folder)
	return okResult(data)
			local sub = Instance.new("Folder")
			sub.Name = subName
			sub.Parent = folder
			track(session, sub)
		end
	})
	local ok, data = withRecording("Create part", function()
		local parent = resolveOrCreatePath(defaultParent(session, args.parent))
		local part = Instance.new("Part")
	local name = args.name or "NewGame"
		part.Size = toVector3(args.size, Vector3.new(4, 1, 4))
		part.Position = toVector3(args.position, Vector3.new(0, 5, 0))
		part.Color = toColor3(args.color)
		part.Material = MATERIALS[args.material or "Plastic"] or Enum.Material.Plastic
		part.Shape = SHAPES[args.shape or "Block"] or Enum.PartType.Block
		part.Anchored = if args.anchored == nil then true else args.anchored
		part.CanCollide = if args.canCollide == nil then true else args.canCollide
		part.Transparency = args.transparency or 0
		if args.rotation and #args.rotation >= 3 then
			part.Orientation = Vector3.new(args.rotation[1], args.rotation[2], args.rotation[3])
		end
		part.Parent = parent
		track(session, part)
		return { path = instancePath(part), position = { part.Position.X, part.Position.Y, part.Position.Z } }
	end)
	if not ok then
		return errResult(tostring(data))
	local name = args.name or "AIGeneratedGame"
	return okResult(data)
	folder.Parent = Workspace
	session.gameRoot = folder
	track(session, folder)
	local ok, data = withRecording("Create spawn", function()
		local parent = resolveOrCreatePath(defaultParent(session, args.parent))
		local spawn = Instance.new("SpawnLocation")
		spawn.Name = args.name or "SpawnLocation"
		spawn.Size = toVector3(args.size, Vector3.new(6, 1, 6))
		spawn.Position = toVector3(args.position, Vector3.new(0, 1, 0))
		spawn.Anchored = true
		spawn.Neutral = true
		spawn.Parent = parent
		track(session, spawn)
		return { path = instancePath(spawn) }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
		return parentPath
	end
	if session.gameRoot then
		return instancePath(session.gameRoot) .. "/Map"
	end
	return "Workspace"

local function toolCreateFolder(_session: Session, args: any): string
	if not args.name then
		return errResult("name is required")
	local ok, data = withRecording("Create script", function()
		local parent = resolveOrCreatePath(args.parent or "ServerScriptService")
		local scriptObject = Instance.new(scriptType)
		scriptObject.Name = args.name
		scriptObject.Source = args.source
		scriptObject.Parent = parent
		track(session, scriptObject)
		return { path = instancePath(scriptObject), scriptType = scriptType, lines = #string.split(args.source, "\n") }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end
	end
local function toolReadScript(_session: Session, args: any): string
	if not args.path then
		return errResult("path is required")
	local instance = StudioTools.resolvePath(args.path)
		return errResult("Not a script at path: " .. args.path)
	end
	local lines = string.split(instance.Source, "\n")
	local startLine = math.max(1, args.startLine or 1)
	local endLine = math.min(#lines, args.endLine or #lines)
			error("Not a script at path: " .. args.path)
		end
		instance.Source = args.source
		return { path = args.path, lines = #string.split(args.source, "\n"), updated = true }
	local ok, data = withRecording("Set property", function()
		local instance = StudioTools.resolvePath(args.path)
		if instance == nil then
			error("Path not found: " .. args.path)
		end
		local propertyName = args.property
		local value = args.value
		return errResult(tostring(data))
	end
	return okResult(data)

	return okResult({ path = instancePath(folder) })
local function toolSearchTree(_session: Session, args: any): string
	local root = StudioTools.resolvePath(args.path or "Workspace")
	if root == nil then
		return errResult("Path not found")
	end
	local maxDepth = math.clamp(args.maxDepth or 3, 1, 6)
	local classFilter = args.className
	local nameFilter = args.nameContains
	local results = {}

	local function walk(instance: Instance, depth: number)
		if #results >= MAX_TREE_RESULTS then
			return
		end
		if depth > 0 then
			local matches = true
			if classFilter and instance.ClassName ~= classFilter then
				matches = false
			end
			if nameFilter and not string.find(string.lower(instance.Name), string.lower(nameFilter), 1, true) then
				matches = false
			end
			if matches then
				table.insert(results, {
					path = instancePath(instance),
					name = instance.Name,
					className = instance.ClassName,
					depth = depth,
				})
			end
		end
		if depth < maxDepth then
			for _, child in instance:GetChildren() do
		return { path = args.path, property = propertyName }
				walk(child, depth + 1)
		end
		return errResult(tostring(data))

	return okResult(data)
end

local function toolInspectInstance(_session: Session, args: any): string
	if not args.path then
		return errResult("path is required")
	end
	local ok, data = withRecording("Delete instance", function()
		local instance = StudioTools.resolvePath(args.path)
		if instance == nil then
			error("Path not found: " .. args.path)
		end
		if instance == Workspace then
			error("Cannot delete Workspace")
		end
		local path = instancePath(instance)
		instance:Destroy()
		return { deleted = path }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end
	local instance = StudioTools.resolvePath(args.path)
local function toolCloneInstance(session: Session, args: any): string
	if not args.path then
		return errResult("path is required")
	local children = {}
	local ok, data = withRecording("Clone instance", function()
		local instance = StudioTools.resolvePath(args.path)
		if instance == nil then
			error("Path not found: " .. args.path)
		end
	read_script = toolReadScript,
	edit_script = toolEditScript,
	search_tree = toolSearchTree,
	inspect_instance = toolInspectInstance,
		if args.newName then
	set_lighting = toolSetLighting,
			clone.Name = args.newName
		end
	clone_instance = toolCloneInstance,
	create_remote = toolCreateRemote,
	create_ui = toolCreateUi,
	execute_luau = toolExecuteLuau,
	stop_playtest = toolStopPlaytest,
	get_console_output = toolGetConsoleOutput,
		if args.position then
				clone.Position = toVector3(args.position, clone.Position)
			elseif clone:IsA("Model") and clone.PrimaryPart then
				clone:PivotTo(CFrame.new(toVector3(args.position, Vector3.zero)))
		end
		local parent = resolveOrCreatePath(args.parent or instancePath(instance.Parent :: Instance))
		clone.Parent = parent
		track(session, clone)
function StudioTools.getToolCategory(toolName: string): string
	local categories: { [string]: string } = {
		create_game_root = "build",
		create_folder = "build",
		create_part = "build",
		create_spawn_location = "build",
		clone_instance = "build",
		create_ui = "ui",
		read_script = "read",
		search_tree = "read",
		inspect_instance = "read",
		list_children = "read",
		get_console_output = "read",
		create_script = "script",
		edit_script = "script",
		create_remote = "script",
		execute_luau = "script",
		set_lighting = "world",
		set_property = "world",
		delete_instance = "world",
		start_playtest = "test",
		stop_playtest = "test",
		finish_build = "done",
	}
	return categories[toolName] or "other"
	return okResult({
local function toolCreateRemote(session: Session, args: any): string
	if not args.name then
		return errResult("name is required")
	end
	local className = args.remoteType or "RemoteEvent"
	if className ~= "RemoteEvent" and className ~= "RemoteFunction" then
		className = "RemoteEvent"
	end
	local ok, data = withRecording("Create remote", function()
		local parent = resolveOrCreatePath(args.parent or "ReplicatedStorage")
		local existing = parent:FindFirstChild(args.name)
		if existing then
			return { path = instancePath(existing), existed = true }
		end
		local remote = Instance.new(className)
		remote.Name = args.name
		remote.Parent = parent
		track(session, remote)
		return { path = instancePath(remote), remoteType = className }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
		childCount = #children,
		children = children,
local UI_CLASSES = {
	Frame = true,
	TextLabel = true,
	TextButton = true,
	TextBox = true,
	ImageLabel = true,
	ScrollingFrame = true,
	ScreenGui = true,
}

local function toolCreateUi(session: Session, args: any): string
	if not args.className or not args.name then
		return errResult("className and name are required")
	end
	if not UI_CLASSES[args.className] then
		return errResult("Unsupported UI class: " .. args.className)
	end
	local ok, data = withRecording("Create UI", function()
		local parentPath = args.parent or "StarterGui"
		local parent = resolveOrCreatePath(parentPath)
		if args.className == "ScreenGui" and parent ~= StarterGui then
			parent = StarterGui
		end
		local gui = Instance.new(args.className)
		gui.Name = args.name
		if args.properties and gui:IsA("GuiObject") then
			if args.properties.size then
				local s = args.properties.size
				gui.Size = UDim2.new(s[1] or 0, s[2] or 0, s[3] or 0, s[4] or 0)
			end
			if args.properties.position then
				local p = args.properties.position
				gui.Position = UDim2.new(p[1] or 0, p[2] or 0, p[3] or 0, p[4] or 0)
			end
			if args.properties.text then
				(gui :: any).Text = args.properties.text
			end
			if args.properties.backgroundColor then
				gui.BackgroundColor3 = toColor3(args.properties.backgroundColor)
			end
		end
		gui.Parent = parent
		track(session, gui)
		return { path = instancePath(gui), className = args.className }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolExecuteLuau(_session: Session, args: any): string
	if not args.source then
		return errResult("source is required")
	end
	local output: { string } = {}
	local env = {
		game = game,
		workspace = Workspace,
		print = function(...)
			local parts = { ... }
			for i, v in parts do
				parts[i] = tostring(v)
			end
			table.insert(output, table.concat(parts, "\t"))
		end,
		warn = function(...)
			local parts = { ... }
			for i, v in parts do
				parts[i] = tostring(v)
			end
			table.insert(output, "[warn] " .. table.concat(parts, "\t"))
		end,
	}
	setmetatable(env, { __index = getfenv() })

	local chunk, compileErr = load(args.source, "execute_luau", "t", env)
	if not chunk then
		return errResult("Compile error: " .. tostring(compileErr))
	end

	local ok, runResult = withRecording("Execute Luau", function()
		return chunk()
	end)
	if not ok then
		return errResult("Runtime error: " .. tostring(runResult))
	end

	return okResult({
		output = table.concat(output, "\n"),
		returnValue = if runResult ~= nil then tostring(runResult) else nil,
	})
end

local function toolStartPlaytest(_session: Session, _args: any): string
	if RunService:IsRunning() then
		return okResult({ alreadyRunning = true, mode = "running" })
	end
	local ok, err = pcall(function()
		RunService:Run()
	end)
	if not ok then
		return errResult("Could not start playtest: " .. tostring(err))
	end
	task.wait(0.5)
	return okResult({ started = true, mode = "run" })
end

local function toolStopPlaytest(_session: Session, _args: any): string
	if not RunService:IsRunning() then
		return okResult({ alreadyStopped = true })
	end
	local ok, err = pcall(function()
		RunService:Stop()
	end)
	if not ok then
		return errResult("Could not stop playtest: " .. tostring(err))
	end
	return okResult({ stopped = true })
end

local function toolGetConsoleOutput(session: Session, args: any): string
	local limit = math.clamp(args.limit or 30, 1, 100)
	local filter = args.messageType
	local entries = {}
	for i = #session.logBuffer, math.max(1, #session.logBuffer - limit + 1), -1 do
		local entry = session.logBuffer[i]
		if filter == nil or entry.messageType == filter then
			table.insert(entries, 1, entry)
		end
	end
	return okResult({
		count = #entries,
		isRunning = RunService:IsRunning(),
		logs = entries,
	})
end

	})
end

local function toolListChildren(_session: Session, args: any): string
	return toolSearchTree(_session, { path = args.path or "Workspace", maxDepth = 1 })
end

end

local function toolCreatePart(session: Session, args: any): string
	if not args.name then
	ImageButton = true,
		return errResult("name is required")
	end

	local parent = resolveOrCreatePath(defaultParent(session, args.parent))
	local part = Instance.new("Part")
	part.Name = args.name
	part.Size = toVector3(args.size, Vector3.new(4, 1, 4))
	part.Position = toVector3(args.position, Vector3.new(0, 5, 0))
	part.Color = toColor3(args.color)
	part.Material = MATERIALS[args.material or "Plastic"] or Enum.Material.Plastic
	part.Shape = SHAPES[args.shape or "Block"] or Enum.PartType.Block
	part.Anchored = if args.anchored == nil then true else args.anchored
	part.CanCollide = if args.canCollide == nil then true else args.canCollide
	part.Transparency = args.transparency or 0

	if args.rotation and #args.rotation >= 3 then
		part.Orientation = Vector3.new(args.rotation[1], args.rotation[2], args.rotation[3])
	end

	part.Parent = parent
	track(session, part)

	return okResult({
		path = instancePath(part),
		position = { part.Position.X, part.Position.Y, part.Position.Z },
	})
end

local function toolCreateSpawnLocation(session: Session, args: any): string
	local parent = resolveOrCreatePath(defaultParent(session, args.parent))
	local spawn = Instance.new("SpawnLocation")
			if args.properties.imageId and (gui:IsA("ImageLabel") or gui:IsA("ImageButton")) then
				local id = args.properties.imageId
				(gui :: any).Image = if string.find(tostring(id), "rbxassetid://", 1, true)
					then id else "rbxassetid://" .. tostring(id)
			end
			if args.properties.textSize then
				(gui :: any).TextSize = args.properties.textSize
			end
	spawn.Name = args.name or "SpawnLocation"
	spawn.Size = toVector3(args.size, Vector3.new(6, 1, 6))
	spawn.Position = toVector3(args.position, Vector3.new(0, 1, 0))
	spawn.Anchored = true
	spawn.Neutral = true
	spawn.Parent = parent
	track(session, spawn)

	return okResult({ path = instancePath(spawn) })
end

local function toolCreateScript(session: Session, args: any): string
	if not args.name or not args.source then
		return errResult("name and source are required")
function StudioTools.getWorkspaceSummary(): string
	local lines = {}
	for _, child in Workspace:GetChildren() do
		local childCount = #child:GetChildren()
		table.insert(lines, string.format("- %s (%s, %d children)", child.Name, child.ClassName, childCount))
	end
	if #lines == 0 then
		return "Workspace is empty."
	end
	return "Current Workspace:\n" .. table.concat(lines, "\n")
end

function StudioTools.getBuildContextSummary(session: Session?): string
	local root = if session and session.gameRoot then session.gameRoot else nil
	if root == nil then
		for _, child in Workspace:GetChildren() do
			if child:IsA("Folder") and (child:FindFirstChild("Map") or child:FindFirstChild("Spawns")) then
				root = child
				break
			end
		end
	end

	if root == nil then
		return StudioTools.getWorkspaceSummary()
	end

	local lines = { string.format("Active game: %s (%d descendants)", root.Name, #root:GetDescendants()) }
	local folders = { "Map", "NPCs", "Interactables", "Spawns", "Systems" }
	for _, fname in folders do
		local folder = root:FindFirstChild(fname)
		if folder then
			table.insert(lines, string.format("  %s/: %d children", fname, #folder:GetChildren()))
		end
	end

	local scripts = 0
	for _, desc in root:GetDescendants() do
		if desc:IsA("LuaSourceContainer") then
			scripts += 1
		end
	end
	table.insert(lines, string.format("  Scripts under game: %d", scripts))

	local sss = ServerScriptService:FindFirstChild(root.Name)
	if sss then
		table.insert(lines, string.format("  ServerScriptService/%s: %d scripts", root.Name, #sss:GetChildren()))
	end

	local gui = StarterGui:FindFirstChild(root.Name .. "UI") or StarterGui:FindFirstChild(root.Name)
	if gui then
		table.insert(lines, string.format("  StarterGui/%s: UI present", gui.Name))
	end

	return table.concat(lines, "\n")
end

local function toolScriptGrep(_session: Session, args: any): string
	if not args.pattern then
		return errResult("pattern is required")
	end
	local pattern = args.pattern
	local matches = {}
	local max = math.clamp(args.maxResults or 20, 1, 50)

	for _, desc in game:GetDescendants() do
		if #matches >= max then
			break
		if desc:IsA("LuaSourceContainer") then
			local source = desc.Source
			local found = string.find(source, pattern, 1, true)
			if found then
				table.insert(matches, {
					path = instancePath(desc),
					className = desc.ClassName,
					matchIndex = found,
				})
			end
		end
	end

	return okResult({ pattern = pattern, count = #matches, matches = matches })
end

local function toolGetSelection(_session: Session, _args: any): string
	local selected = Selection:Get()
	local items = {}
	for _, inst in selected do
		table.insert(items, { path = instancePath(inst), className = inst.ClassName })
	end
	return okResult({ count = #items, selection = items })
end

local function toolSetSelection(_session: Session, args: any): string
	if not args.paths or #args.paths == 0 then
		return errResult("paths array is required")
	end
	local instances = {}
	for _, path in args.paths do
		local inst = StudioTools.resolvePath(path)
		if inst then
			table.insert(instances, inst)
		end
	end
	if #instances == 0 then
		return errResult("No valid paths found")
	end
	Selection:Set(instances)
	return okResult({ count = #instances })
end

local function toolCreateTool(session: Session, args: any): string
	if not args.name then
		return errResult("name is required")
	end
	local ok, data = withRecording("Create tool", function()
		local parent = resolveOrCreatePath(args.parent or "StarterPack")
		local tool = Instance.new("Tool")
		tool.Name = args.name
		tool.CanBeDropped = if args.canBeDropped == nil then true else args.canBeDropped
		tool.RequiresHandle = true

		local handle = Instance.new("Part")
		handle.Name = "Handle"
		handle.Size = toVector3(args.handleSize, Vector3.new(1, 1, 4))
		handle.Color = toColor3(args.handleColor)
		handle.Material = MATERIALS[args.handleMaterial or "Plastic"] or Enum.Material.Plastic
		handle.Parent = tool

		tool.Parent = parent
		track(session, tool)
		return { path = instancePath(tool) }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolCreateLeaderstats(session: Session, args: any): string
	local stats = args.stats or { "Coins" }
	local ok, data = withRecording("Create leaderstats", function()
		local scriptName = args.scriptName or "LeaderstatsSetup"
		local existing = ServerScriptService:FindFirstChild(scriptName)
		if existing and existing:IsA("Script") then
			return { path = instancePath(existing), existed = true }
		end

		local statLines = {}
		for _, statName in stats do
			table.insert(statLines, string.format('\t\tlocal %s = Instance.new("IntValue")', statName:gsub("[^%w]", "")))
			table.insert(statLines, string.format('\t\t%s.Name = "%s"', statName:gsub("[^%w]", ""), statName))
			table.insert(statLines, string.format("\t\t%s.Value = %d", statName:gsub("[^%w]", ""), 0))
			table.insert(statLines, string.format("\t\t%s.Parent = leaderstats", statName:gsub("[^%w]", "")))
		end

		local source = string.format([[
local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player
%s
end)
]], table.concat(statLines, "\n"))

		local scriptObject = Instance.new("Script")
		scriptObject.Name = scriptName
		scriptObject.Source = source
		scriptObject.Parent = ServerScriptService
		track(session, scriptObject)
		return { path = instancePath(scriptObject), stats = stats }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

	end

	local scriptType = args.scriptType or "Script"
	if not SCRIPT_TYPES[scriptType] then

	local blocked = { "loadstring", "load(", "require(", "getfenv", "setfenv", "HttpService" }
	for _, token in blocked do
		if string.find(args.source, token, 1, true) then
			return errResult("Blocked token in source: " .. token)
		end
	end

		scriptType = "Script"
	end

		Workspace = Workspace,
	local parentPath = args.parent or "ServerScriptService"
		Instance = Instance,
		Vector3 = Vector3,
		Vector2 = Vector2,
		CFrame = CFrame,
		Color3 = Color3,
		UDim2 = UDim2,
		Enum = Enum,
		task = task,
		math = math,
		string = string,
		table = table,
	local parent = resolveOrCreatePath(parentPath)
	local scriptObject = Instance.new(scriptType)
	scriptObject.Name = args.name
	scriptObject.Source = args.source
	scriptObject.Parent = parent
	track(session, scriptObject)

	return okResult({ path = instancePath(scriptObject), scriptType = scriptType })
end

local function toolSetLighting(_session: Session, args: any): string
	if args.ambient then
		Lighting.Ambient = toColor3(args.ambient)
	end
	if args.brightness then
		Lighting.Brightness = args.brightness
	end
	if args.clockTime then
		Lighting.ClockTime = args.clockTime
	end
	if args.outdoorAmbient then
		Lighting.OutdoorAmbient = toColor3(args.outdoorAmbient)
	end

	return okResult({
		ambient = { Lighting.Ambient.R * 255, Lighting.Ambient.G * 255, Lighting.Ambient.B * 255 },
		brightness = Lighting.Brightness,
		clockTime = Lighting.ClockTime,
	})
end

local function toolListChildren(_session: Session, args: any): string
	local path = args.path or "Workspace"
	local instance = StudioTools.resolvePath(path)
	if instance == nil then
local function toolCreateNpc(session: Session, args: any): string
	if not args.name then
		return errResult("name is required")
	end
	local ok, data = withRecording("Create NPC", function()
		local parent = resolveOrCreatePath(args.parent or defaultParent(session, nil))
		local pos = toVector3(args.position, Vector3.new(0, 5, 0))

		local model = Instance.new("Model")
		model.Name = args.name

		local hrp = Instance.new("Part")
		hrp.Name = "HumanoidRootPart"
		hrp.Size = Vector3.new(2, 2, 1)
		hrp.Position = pos
		hrp.Anchored = if args.anchored == nil then true else args.anchored
		hrp.CanCollide = true
		hrp.Transparency = 1
		hrp.Parent = model

		local torso = Instance.new("Part")
		torso.Name = "Torso"
		torso.Size = Vector3.new(2, 2, 1)
		torso.Position = pos
		torso.Color = toColor3(args.color)
		torso.Material = Enum.Material.SmoothPlastic
		torso.Anchored = hrp.Anchored
		torso.Parent = model

		local head = Instance.new("Part")
		head.Name = "Head"
		head.Shape = Enum.PartType.Ball
		head.Size = Vector3.new(1.2, 1.2, 1.2)
		head.Position = pos + Vector3.new(0, 1.6, 0)
		head.Color = toColor3(args.headColor or args.color)
		head.Anchored = hrp.Anchored
		head.Parent = model

		local weld = Instance.new("WeldConstraint")
		weld.Part0 = hrp
		weld.Part1 = torso
		weld.Parent = hrp

		local headWeld = Instance.new("WeldConstraint")
		headWeld.Part0 = torso
		headWeld.Part1 = head
		headWeld.Parent = torso

		local humanoid = Instance.new("Humanoid")
		humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		humanoid.Parent = model

		model.PrimaryPart = hrp
		model.Parent = parent
		track(session, model)
		return { path = instancePath(model), className = "Model" }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolGroupIntoModel(session: Session, args: any): string
	if not args.name or not args.partPaths or #args.partPaths == 0 then
		return errResult("name and partPaths are required")
	end
	local ok, data = withRecording("Group into model", function()
		local first = StudioTools.resolvePath(args.partPaths[1])
		if first == nil then
			error("Part not found: " .. args.partPaths[1])
		end
		local parent = first.Parent
		local model = Instance.new("Model")
		model.Name = args.name
		model.Parent = parent

		for _, path in args.partPaths do
			local part = StudioTools.resolvePath(path)
			if part then
				part.Parent = model
			end
		end

		local primaryPath = args.primaryPart or args.partPaths[1]
		local primary = StudioTools.resolvePath(primaryPath)
		if primary and primary:IsA("BasePart") then
			model.PrimaryPart = primary
		end

		track(session, model)
		return { path = instancePath(model), partCount = #args.partPaths }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolWeldParts(_session: Session, args: any): string
	if not args.part0 or not args.part1 then
		return errResult("part0 and part1 paths are required")
	end
	local ok, data = withRecording("Weld parts", function()
		local p0 = StudioTools.resolvePath(args.part0)
		local p1 = StudioTools.resolvePath(args.part1)
		if not p0 or not p1 or not p0:IsA("BasePart") or not p1:IsA("BasePart") then
			error("Both paths must be BaseParts")
		end
		local weld = Instance.new("WeldConstraint")
		weld.Name = args.name or "Weld"
		weld.Part0 = p0
		weld.Part1 = p1
		weld.Parent = p0
		return { weldPath = instancePath(weld), part0 = args.part0, part1 = args.part1 }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolCreateLight(session: Session, args: any): string
	if not args.parent then
		return errResult("parent part path is required")
	end
	local lightType = args.lightType or "PointLight"
	if lightType ~= "PointLight" and lightType ~= "SpotLight" and lightType ~= "SurfaceLight" then
		lightType = "PointLight"
	end
	local ok, data = withRecording("Create light", function()
		local parent = StudioTools.resolvePath(args.parent)
		if parent == nil or not parent:IsA("BasePart") then
			error("Parent must be a BasePart")
		end
		local light = Instance.new(lightType)
		light.Name = args.name or lightType
		light.Brightness = args.brightness or 2
		light.Range = args.range or 16
		if args.color then
			light.Color = toColor3(args.color)
		end
		light.Parent = parent
		track(session, light)
		return { path = instancePath(light), lightType = lightType }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolCreateSound(session: Session, args: any): string
	if not args.name then
		return errResult("name is required")
	end
	local ok, data = withRecording("Create sound", function()
		local parent
		if args.parent then
			parent = StudioTools.resolvePath(args.parent)
		else
			parent = SoundService
		end
		if parent == nil then
			error("Parent not found")
		end
		local sound = Instance.new("Sound")
		sound.Name = args.name
		if args.soundId then
			sound.SoundId = if string.find(args.soundId, "rbxassetid://", 1, true)
				then args.soundId
				else "rbxassetid://" .. tostring(args.soundId)
		end
		sound.Volume = args.volume or 0.5
		sound.Looped = args.looped == true
		sound.Parent = parent
		track(session, sound)
		return { path = instancePath(sound) }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolCreateAtmosphere(_session: Session, args: any): string
	local ok, data = withRecording("Create atmosphere", function()
		local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
		if atmosphere == nil then
			atmosphere = Instance.new("Atmosphere")
			atmosphere.Parent = Lighting
		end
		if args.density then
			atmosphere.Density = args.density
		end
		if args.offset then
			atmosphere.Offset = args.offset
		end
		if args.color then
			atmosphere.Color = toColor3(args.color)
		end
		if args.decay then
			atmosphere.Decay = toColor3(args.decay)
		end
		if args.glare then
			atmosphere.Glare = args.glare
		end
		if args.haze then
			atmosphere.Haze = args.haze
		end
		return { path = "Lighting/" .. atmosphere.Name, density = atmosphere.Density }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolSetAttribute(_session: Session, args: any): string
	if not args.path or not args.attribute then
		return errResult("path and attribute are required")
	end
	local ok, data = withRecording("Set attribute", function()
		local inst = StudioTools.resolvePath(args.path)
		if inst == nil then
			error("Path not found")
		end
		inst:SetAttribute(args.attribute, args.value)
		return { path = args.path, attribute = args.attribute, value = args.value }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolGetAttributes(_session: Session, args: any): string
	if not args.path then
		return errResult("path is required")
	end
	local inst = StudioTools.resolvePath(args.path)
	if inst == nil then
		return errResult("Path not found")
	end
	local attrs = inst:GetAttributes()
	return okResult({ path = args.path, attributes = attrs })
end

local function toolCreateProximityPrompt(session: Session, args: any): string
	if not args.parent then
		return errResult("parent part path is required")
	end
	local ok, data = withRecording("Create ProximityPrompt", function()
		local parent = StudioTools.resolvePath(args.parent)
		if parent == nil or not parent:IsA("BasePart") then
			error("Parent must be a BasePart")
		end
		local prompt = Instance.new("ProximityPrompt")
		prompt.Name = args.name or "ProximityPrompt"
		prompt.ActionText = args.actionText or "Interact"
		prompt.ObjectText = args.objectText or parent.Name
		prompt.HoldDuration = args.holdDuration or 0
		prompt.MaxActivationDistance = args.maxDistance or 10
		prompt.Parent = parent
		track(session, prompt)
		return { path = instancePath(prompt) }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolCreateClickDetector(session: Session, args: any): string
	if not args.parent then
		return errResult("parent part path is required")
	end
	local ok, data = withRecording("Create ClickDetector", function()
		local parent = StudioTools.resolvePath(args.parent)
		if parent == nil or not parent:IsA("BasePart") then
			error("Parent must be a BasePart")
		end
		local detector = Instance.new("ClickDetector")
		detector.Name = args.name or "ClickDetector"
		detector.MaxActivationDistance = args.maxDistance or 32
		detector.Parent = parent
		track(session, detector)
		return { path = instancePath(detector) }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolInsertAsset(session: Session, args: any): string
	if not args.assetId then
		return errResult("assetId is required")
	end
	local ok, data = withRecording("Insert asset", function()
		local assetId = tonumber(args.assetId)
		if assetId == nil then
			error("assetId must be a number")
		end
		local loaded = InsertService:LoadAsset(assetId)
		local parent = resolveOrCreatePath(args.parent or "Workspace")
		for _, child in loaded:GetChildren() do
			child.Parent = parent
			track(session, child)
		end
		loaded:Destroy()
		return { assetId = assetId, parent = instancePath(parent), inserted = true }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolPatchScript(_session: Session, args: any): string
	if not args.path or not args.newContent then
		return errResult("path and newContent are required")
	end
	local startLine = args.startLine or 1
	local ok, data = withRecording("Patch script", function()
		local inst = StudioTools.resolvePath(args.path)
		if inst == nil or not inst:IsA("LuaSourceContainer") then
			error("Not a script")
		end
		local lines = string.split(inst.Source, "\n")
		local endLine = args.endLine or startLine
		local newLines = string.split(args.newContent, "\n")

		local before = {}
		for i = 1, startLine - 1 do
			if lines[i] then
				table.insert(before, lines[i])
			end
		end
		local after = {}
		for i = endLine + 1, #lines do
			table.insert(after, lines[i])
		end

		local merged = {}
		for _, line in before do
			table.insert(merged, line)
		end
		for _, line in newLines do
			table.insert(merged, line)
		end
		for _, line in after do
			table.insert(merged, line)
		end

		inst.Source = table.concat(merged, "\n")
		return { path = args.path, startLine = startLine, endLine = endLine, totalLines = #merged }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolMoveInstance(_session: Session, args: any): string
	if not args.path or not args.newParent then
		return errResult("path and newParent are required")
	end
	local ok, data = withRecording("Move instance", function()
		local inst = StudioTools.resolvePath(args.path)
		if inst == nil then
			error("Path not found")
		end
		local newParent = resolveOrCreatePath(args.newParent)
		inst.Parent = newParent
		return { path = instancePath(inst), newParent = args.newParent }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolCreateTeam(_session: Session, args: any): string
	if not args.name then
		return errResult("name is required")
	end
	local ok, data = withRecording("Create team", function()
		local existing = Teams:FindFirstChild(args.name)
		if existing then
			return { path = instancePath(existing), existed = true }
		end
		local team = Instance.new("Team")
		team.Name = args.name
		if args.teamColor then
			team.TeamColor = BrickColor.new(args.teamColor)
		end
		team.AutoAssignable = if args.autoAssignable == nil then true else args.autoAssignable
		team.Parent = Teams
		return { path = instancePath(team) }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolCreateBindable(_session: Session, args: any): string
	if not args.name then
		return errResult("name is required")
	end
	local className = args.bindableType or "BindableEvent"
	if className ~= "BindableEvent" and className ~= "BindableFunction" then
		className = "BindableEvent"
	end
	local ok, data = withRecording("Create bindable", function()
		local parent = resolveOrCreatePath(args.parent or "ReplicatedStorage")
		local bindable = Instance.new(className)
		bindable.Name = args.name
		bindable.Parent = parent
		return { path = instancePath(bindable), bindableType = className }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolCreateParticles(session: Session, args: any): string
	if not args.parent then
		return errResult("parent part path is required")
	end
	local ok, data = withRecording("Create particles", function()
		local parent = StudioTools.resolvePath(args.parent)
		if parent == nil or not parent:IsA("BasePart") then
			error("Parent must be a BasePart")
		end
		local emitter = Instance.new("ParticleEmitter")
		emitter.Name = args.name or "ParticleEmitter"
		emitter.Rate = args.rate or 20
		emitter.Lifetime = NumberRange.new(args.lifetime or 1)
		if args.color then
			emitter.Color = ColorSequence.new(toColor3(args.color))
		end
		emitter.Enabled = if args.enabled == nil then true else args.enabled
		emitter.Parent = parent
		track(session, emitter)
		return { path = instancePath(emitter) }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolAlignParts(_session: Session, args: any): string
	if not args.partPaths or #args.partPaths < 2 then
		return errResult("partPaths needs at least 2 parts")
	end
	local axis = string.lower(args.axis or "x")
	local spacing = args.spacing or 8
	local ok, data = withRecording("Align parts", function()
		local parts: { BasePart } = {}
		for _, path in args.partPaths do
			local p = StudioTools.resolvePath(path)
			if p and p:IsA("BasePart") then
				table.insert(parts, p)
			end
		end
		if #parts < 2 then
			error("Need at least 2 valid parts")
		end

		table.sort(parts, function(a, b)
			if axis == "y" then
				return a.Position.Y < b.Position.Y
			elseif axis == "z" then
				return a.Position.Z < b.Position.Z
			end
			return a.Position.X < b.Position.X
		end)

		local origin = parts[1].Position
		for i, part in parts do
			local offset = (i - 1) * spacing
			if axis == "y" then
				part.Position = Vector3.new(origin.X, origin.Y + offset, origin.Z)
			elseif axis == "z" then
				part.Position = Vector3.new(origin.X, origin.Y, origin.Z + offset)
			else
				part.Position = Vector3.new(origin.X + offset, origin.Y, origin.Z)
			end
		end
		return { aligned = #parts, axis = axis, spacing = spacing }
	end)
	if not ok then
		return errResult(tostring(data))
	end
	return okResult(data)
end

local function toolStartPlaytest(_session: Session, _args: any): string
	end

	local children = {}
	for _, child in instance:GetChildren() do
		table.insert(children, {
			name = child.Name,
			className = child.ClassName,
			path = instancePath(child),
		})
	end

	return okResult({
		path = path,
		className = instance.ClassName,
		childCount = #children,
		children = children,
	})
end

local function toolSetProperty(_session: Session, args: any): string
	if not args.path or not args.property then
		return errResult("path and property are required")
	end

	local instance = StudioTools.resolvePath(args.path)
	if instance == nil then
		return errResult("Path not found: " .. args.path)
	end

	local value = args.value
	local propertyName = args.property

	local ok, err = pcall(function()
		if propertyName == "Size" or propertyName == "Position" or propertyName == "Orientation" then
			(instance :: any)[propertyName] = toVector3(value, Vector3.zero)
		elseif propertyName == "Color" then
			(instance :: any)[propertyName] = toColor3(value)
		elseif propertyName == "Material" and type(value) == "string" then
			(instance :: any)[propertyName] = MATERIALS[value] or Enum.Material.Plastic
		else
			(instance :: any)[propertyName] = value
		end
	end)

	if not ok then
		return errResult("Failed to set property: " .. tostring(err))
	end

	return okResult({ path = args.path, property = propertyName })
end

local function toolDeleteInstance(_session: Session, args: any): string
	if not args.path then
		return errResult("path is required")
	end

	local instance = StudioTools.resolvePath(args.path)
	if instance == nil then
		return errResult("Path not found: " .. args.path)
	end
	if instance == Workspace or instance == game then
		return errResult("Cannot delete Workspace or game")
	end

	local path = instancePath(instance)
	instance:Destroy()
	return okResult({ deleted = path })
end

local function toolFinishBuild(session: Session, args: any): string
	script_grep = toolScriptGrep,
	get_selection = toolGetSelection,
	set_selection = toolSetSelection,
	create_tool = toolCreateTool,
	create_leaderstats = toolCreateLeaderstats,
	create_npc = toolCreateNpc,
	group_into_model = toolGroupIntoModel,
	weld_parts = toolWeldParts,
	create_light = toolCreateLight,
	create_sound = toolCreateSound,
	create_atmosphere = toolCreateAtmosphere,
	set_attribute = toolSetAttribute,
	get_attributes = toolGetAttributes,
	create_proximity_prompt = toolCreateProximityPrompt,
	create_click_detector = toolCreateClickDetector,
	insert_asset = toolInsertAsset,
	patch_script = toolPatchScript,
	move_instance = toolMoveInstance,
	create_team = toolCreateTeam,
	create_bindable = toolCreateBindable,
	create_particles = toolCreateParticles,
	align_parts = toolAlignParts,
	session.finished = true
	session.summary = args.summary or "Game build complete."
	return okResult({ finished = true, summary = session.summary })
local function buildToolDeps()
	return {
		track = track,
		okResult = okResult,
		errResult = errResult,
		withRecording = withRecording,
		resolvePath = StudioTools.resolvePath,
		resolveOrCreatePath = resolveOrCreatePath,
		instancePath = instancePath,
		toVector3 = toVector3,
		toColor3 = toColor3,
		defaultParent = defaultParent,
		MATERIALS = MATERIALS,
		SHAPES = SHAPES,
		createScript = toolCreateScript,
		createPart = toolCreatePart,
		createRemote = toolCreateRemote,
		createLeaderstats = toolCreateLeaderstats,
		createNpc = toolCreateNpc,
		createTeam = toolCreateTeam,
	}
end

local toolDeps = buildToolDeps()
for toolName, handler in GameSystems.buildHandlers(toolDeps) do
	TOOL_HANDLERS[toolName] = handler
end
for toolName, handler in ExtraTools.buildHandlers(toolDeps) do
	TOOL_HANDLERS[toolName] = handler
end
for toolName, handler in CreativeTools.buildHandlers(toolDeps) do
	TOOL_HANDLERS[toolName] = handler
end

end

local TOOL_HANDLERS: { [string]: (Session, any) -> string } = {
	create_game_root = toolCreateGameRoot,
	create_folder = toolCreateFolder,
	create_part = toolCreatePart,
	create_spawn_location = toolCreateSpawnLocation,
	create_script = toolCreateScript,
	set_lighting = toolSetLighting,
	list_children = toolListChildren,
	set_property = toolSetProperty,
	delete_instance = toolDeleteInstance,
	finish_build = toolFinishBuild,
}

function StudioTools.execute(toolName: string, args: any, session: Session): (boolean, string)
	local handler = TOOL_HANDLERS[toolName]
	if handler == nil then
		return false, errResult("Unknown tool: " .. toolName)
	end

	local ok, result = pcall(function()
		return handler(session, args or {})
	end)

	if not ok then
		return false, errResult("Tool crashed: " .. tostring(result))
	end
		script_grep = "read",
		get_selection = "read",
		create_tool = "build",
		create_npc = "build",
		group_into_model = "build",
		weld_parts = "build",
		align_parts = "build",
		insert_asset = "build",
		create_leaderstats = "script",
		patch_script = "script",
		create_bindable = "script",
		set_selection = "world",
		move_instance = "world",
		set_attribute = "world",
		get_attributes = "read",
		create_light = "world",
		create_sound = "world",
		create_atmosphere = "world",
		create_proximity_prompt = "world",
		create_click_detector = "world",
		create_particles = "world",
		create_team = "world",

	local decoded = HttpService:JSONDecode(result)
	return decoded.success == true, result
end

function StudioTools.getToolNames(): { string }
	local names = {}
	for name in TOOL_HANDLERS do
		table.insert(names, name)
	end
		scaffold_game_structure = "build",
		scaffold_obby_system = "build",
		scaffold_tycoon_plot = "build",
		scaffold_simulator_economy = "build",
		scaffold_fps_match = "build",
		scaffold_horror_system = "build",
		scaffold_rpg_system = "build",
		scaffold_data_save = "script",
		scaffold_shop_system = "script",
		scaffold_npc_chase = "script",
		scaffold_moving_platform = "script",
		bulk_create_parts = "build",
		create_platform_grid = "build",
		create_spawn_points = "build",
		create_value_object = "script",
		create_configuration = "script",
		create_module_from_template = "script",
		create_decal = "build",
		create_mesh_part = "build",
		create_billboard_gui = "ui",
		create_surface_gui = "ui",
		tag_instance = "world",
		fill_terrain = "world",
		create_sky = "world",
		create_highlight = "world",
		create_vehicle_seat = "build",
		create_gui_layout = "ui",
		create_weapon_tool = "build",
		create_particle_preset = "world",
		bulk_particle_effects = "world",
		create_beam = "world",
		create_trail = "world",
		create_fire = "world",
		create_sparkles = "world",
		create_smoke = "world",
		scaffold_visual_polish = "world",
		build_prop_model = "build",
		bulk_build_props = "build",
		create_model_from_parts = "build",
		create_wedge = "build",
		create_truss = "build",
		create_special_mesh = "build",
		insert_models = "build",
		create_hud = "ui",
		create_shop_ui = "ui",
		create_menu_screen = "ui",
		create_styled_widget = "ui",
		create_progress_bar = "ui",
		apply_ui_style = "ui",
	table.sort(names)
	return names
end

return StudioTools

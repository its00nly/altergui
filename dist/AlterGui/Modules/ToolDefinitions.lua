local ToolDefinitions = {}

local StudioTools = require(script.Parent.StudioTools)
local SYSTEM_TOOL_SPECS = require(script.Parent.ToolDefinitionsSystems)
local CREATIVE_TOOL_SPECS = require(script.Parent.ToolDefinitionsCreative)

local TOOL_SPECS = {
	-- Build
	{
		name = "create_game_root",
		description = "Create the root game folder in Workspace with Map, NPCs, and Interactables subfolders. Always call this first for a new game.",
		parameters = {
			type = "object",
			properties = { name = { type = "string", description = "PascalCase game name, e.g. NeonObby" } },
			required = { "name" },
		},
	},
	{
		name = "create_folder",
		description = "Create an organizational Folder. Use to separate Systems, UI, Zones, etc. before adding content.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string", description = "e.g. Workspace/MyGame/Map or ServerScriptService" },
			},
			required = { "name", "parent" },
		},
	},
	{
		name = "create_part",
		description = "Create anchored level geometry: platforms, walls, floors, decorations. Default parent is the game Map folder.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string" },
				size = { type = "array", items = { type = "number" }, description = "[X,Y,Z] studs" },
				position = { type = "array", items = { type = "number" }, description = "[X,Y,Z] world position" },
				rotation = { type = "array", items = { type = "number" }, description = "[X,Y,Z] degrees" },
				color = { type = "array", items = { type = "number" }, description = "[R,G,B] 0-255" },
				material = { type = "string", enum = { "Plastic", "Grass", "Metal", "Neon", "Wood", "Concrete", "Ice", "Glass", "Slate", "Sand", "Brick" } },
				shape = { type = "string", enum = { "Block", "Ball", "Cylinder" } },
				anchored = { type = "boolean" },
				canCollide = { type = "boolean" },
				transparency = { type = "number" },
			},
			required = { "name", "size", "position" },
		},
	},
	{
		name = "create_spawn_location",
		description = "Create a SpawnLocation where players spawn.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string" },
				position = { type = "array", items = { type = "number" } },
				size = { type = "array", items = { type = "number" } },
			},
			required = { "position" },
		},
	},
	{
		name = "create_script",
		description = "Create a Script, LocalScript, or ModuleScript with Luau source code.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = {
					type = "string",
					description = "ServerScriptService, StarterPlayerScripts, ReplicatedStorage, etc.",
				},
				scriptType = {
					type = "string",
					enum = { "Script", "LocalScript", "ModuleScript" },
				},
				source = { type = "string", description = "Full Luau source code" },
			},
		description = "Place a SpawnLocation on the first playable surface. Position Y = platform top + 3.",
		},
	},
	{
		name = "set_lighting",
		description = "Configure Lighting service for mood and atmosphere.",
		parameters = {
			type = "object",
			properties = {
				ambient = { type = "array", items = { type = "number" } },
				outdoorAmbient = { type = "array", items = { type = "number" } },
				brightness = { type = "number" },
				clockTime = { type = "number", description = "0-24 time of day" },
		name = "clone_instance",
		description = "Clone an existing instance to duplicate platforms, props, or UI elements quickly.",
		parameters = {
			type = "object",
			properties = {
				path = { type = "string" },
				newName = { type = "string" },
				parent = { type = "string" },
				position = { type = "array", items = { type = "number" } },
			},
			required = { "path" },
		},
	},
	-- Read
	{
		name = "search_tree",
		description = "Search the instance hierarchy by path, depth, className, or name. Use before editing to understand the project.",
		parameters = {
			type = "object",
			properties = {
				path = { type = "string", description = "Root to search from, default Workspace" },
				maxDepth = { type = "number", description = "1-6, default 3" },
				className = { type = "string", description = "Filter e.g. Part, Script, Folder" },
				nameContains = { type = "string", description = "Filter by name substring" },
			},
		},
	},
	{
		name = "inspect_instance",
		description = "Get detailed properties and children of a specific instance by path.",
		parameters = {
		description = "Read recent Studio Output log lines. Use after start_playtest; filter messageType MessageError for bugs.",
			properties = { path = { type = "string" } },
			required = { "path" },
		},
	},
	{
		name = "list_children",
		description = "List immediate children of a path. Shorthand for search_tree with maxDepth=1.",
		parameters = {
	{
		name = "script_grep",
		description = "Search all scripts for a text pattern. Use to find existing logic before creating duplicates.",
		parameters = {
			type = "object",
			properties = {
				pattern = { type = "string", description = "Plain text to search for" },
				maxResults = { type = "number" },
			},
			required = { "pattern" },
		},
	},
	{
		name = "get_selection",
		description = "Get instances currently selected in Studio Explorer.",
		parameters = { type = "object", properties = {} },
	},
	{
		name = "set_selection",
		description = "Select instances in Explorer by path array.",
		parameters = {
			type = "object",
			properties = {
				paths = { type = "array", items = { type = "string" } },
			},
			required = { "paths" },
		},
	},
			type = "object",
			properties = { path = { type = "string" } },
			required = { "path" },
		},
	},
	{
		name = "read_script",
		description = "Read Luau source from a Script, LocalScript, or ModuleScript. Use before edit_script to see current code.",
		parameters = {
			type = "object",
			properties = {
				path = { type = "string" },
				startLine = { type = "number" },
				endLine = { type = "number" },
			},
			required = { "path" },
		},
	},
	{
		name = "get_console_output",
		description = "Read recent Studio Output log lines. Use after start_playtest to catch script errors.",
		parameters = {
			type = "object",
			properties = {
				limit = { type = "number", description = "Max lines, default 30" },
				messageType = { type = "string", description = "MessageError, MessageWarning, MessageOutput" },
			},
		},
	},
	-- Script
	{
			},
		description = "Create a new Script (server), LocalScript (client), or ModuleScript (shared config/logic).",
	},
	{
		name = "list_children",
		description = "List instances under a path so you can inspect what was created.",
				parent = { type = "string", description = "ServerScriptService, StarterPlayerScripts, ReplicatedStorage, etc." },
				scriptType = { type = "string", enum = { "Script", "LocalScript", "ModuleScript" } },
				source = { type = "string", description = "Complete valid Luau source" },
		name = "set_property",
		description = "Set a property on an existing instance (Size, Color, Anchored, etc.).",
		parameters = {
			type = "object",
		description = "Run sandboxed Luau for bulk ops (grid of parts). No load/require/HttpService. Returns print output.",
		name = "edit_script",
		description = "Replace the full source of an existing script. Prefer read_script first, then edit with complete updated source.",
				value = { description = "Property value (string, number, boolean, or array for Vector3/Color3)" },
			},
			required = { "path", "property", "value" },
				path = { type = "string" },
	{
		name = "create_tool",
		description = "Create a Tool with Handle part in StarterPack (weapons, keys, items).",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string" },
				handleSize = { type = "array", items = { type = "number" } },
				handleColor = { type = "array", items = { type = "number" } },
				handleMaterial = { type = "string" },
			},
			required = { "name" },
		},
	},
	{
		name = "create_leaderstats",
		description = "Create a ServerScriptService script that sets up leaderstats IntValues on PlayerAdded.",
		parameters = {
			type = "object",
			properties = {
				stats = { type = "array", items = { type = "string" }, description = 'e.g. ["Coins","Wins"]' },
				scriptName = { type = "string" },
			},
		},
	},
	{
		name = "patch_script",
		description = "Replace a line range in a script without rewriting the whole file. Use for small fixes.",
		parameters = {
			type = "object",
			properties = {
				path = { type = "string" },
				startLine = { type = "number" },
				endLine = { type = "number" },
				newContent = { type = "string", description = "Replacement Luau lines" },
			},
			required = { "path", "newContent" },
		},
	},
	{
		name = "create_bindable",
		description = "Create BindableEvent or BindableFunction for same-process signals.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string" },
				bindableType = { type = "string", enum = { "BindableEvent", "BindableFunction" } },
			},
			required = { "name" },
		},
	},
	-- Build advanced
	{
		name = "create_npc",
		description = "Create a simple Humanoid NPC model (R6-style) for enemies, quest givers, or stalkers.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string" },
				position = { type = "array", items = { type = "number" } },
				color = { type = "array", items = { type = "number" } },
				headColor = { type = "array", items = { type = "number" } },
				anchored = { type = "boolean" },
			},
			required = { "name", "position" },
		},
	},
	{
		name = "group_into_model",
		description = "Group multiple parts under a Model and set PrimaryPart.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				partPaths = { type = "array", items = { type = "string" } },
				primaryPart = { type = "string" },
			},
			required = { "name", "partPaths" },
		},
	},
	{
		name = "weld_parts",
		description = "Weld two parts together with WeldConstraint.",
		parameters = {
			type = "object",
			properties = {
				part0 = { type = "string" },
				part1 = { type = "string" },
				name = { type = "string" },
			},
			required = { "part0", "part1" },
		},
	},
	{
		name = "align_parts",
		description = "Space parts evenly along X, Y, or Z axis.",
		parameters = {
			type = "object",
			properties = {
				partPaths = { type = "array", items = { type = "string" } },
				axis = { type = "string", enum = { "x", "y", "z" } },
				spacing = { type = "number" },
			},
			required = { "partPaths" },
		},
	},
	{
		name = "insert_asset",
		description = "Insert a Roblox asset by ID (Creator Store model/mesh). Requires valid assetId number.",
		parameters = {
			type = "object",
			properties = {
				assetId = { type = "number" },
				parent = { type = "string" },
			},
			required = { "assetId" },
		},
	},
	{
		name = "move_instance",
		description = "Reparent an instance to a new folder path.",
		parameters = {
			type = "object",
			properties = {
				path = { type = "string" },
				newParent = { type = "string" },
			},
			required = { "path", "newParent" },
		},
	},
				source = { type = "string" },
				createIfMissing = { type = "boolean" },
				scriptType = { type = "string", enum = { "Script", "LocalScript", "ModuleScript" } },
		description = "Delete an instance by path. Use sparingly to fix mistakes.",
			required = { "path", "source" },
		parameters = {
			type = "object",
				className = { type = "string", enum = { "ScreenGui", "Frame", "TextLabel", "TextButton", "TextBox", "ScrollingFrame", "ImageLabel", "ImageButton" } },
		name = "create_remote",
		description = "Create a RemoteEvent or RemoteFunction in ReplicatedStorage for client-server communication.",
			required = { "path" },
		},
	},
				name = { type = "string" },
				parent = { type = "string" },
				remoteType = { type = "string", enum = { "RemoteEvent", "RemoteFunction" } },
function ToolDefinitions.getToolCount(): number
	return #TOOL_SPECS
end

		name = "finish_build",
			required = { "name" },
		parameters = {
			type = "object",
			properties = {
		name = "execute_luau",
		description = "Run Luau in the plugin context for bulk operations (e.g. arrange 10 parts in a grid). Returns print output.",
		parameters = {
			type = "object",
			properties = { source = { type = "string", description = "Luau code to execute" } },
			required = { "source" },
		},
	},
	-- UI
	{
		name = "create_ui",
		description = "Create ScreenGui, Frame, TextLabel, TextButton, etc. in StarterGui for HUD, shop, or timer UI.",
		parameters = {
			type = "object",
			properties = {
				className = { type = "string", enum = { "ScreenGui", "Frame", "TextLabel", "TextButton", "TextBox", "ScrollingFrame" } },
				name = { type = "string" },
				parent = { type = "string", description = "StarterGui or path to parent GuiObject" },
				properties = {
					type = "object",
					properties = {
						size = { type = "array", items = { type = "number" }, description = "[scaleX, offsetX, scaleY, offsetY]" },
						position = { type = "array", items = { type = "number" } },
						text = { type = "string" },
						backgroundColor = { type = "array", items = { type = "number" } },
					},
				},
			},
			required = { "className", "name" },
		},
	},
	-- World
	{
		name = "set_lighting",
	{
		name = "create_light",
		description = "Add PointLight, SpotLight, or SurfaceLight to a part.",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string", description = "Part path" },
				lightType = { type = "string", enum = { "PointLight", "SpotLight", "SurfaceLight" } },
				name = { type = "string" },
				brightness = { type = "number" },
				range = { type = "number" },
				color = { type = "array", items = { type = "number" } },
			},
			required = { "parent" },
		},
	},
	{
		name = "create_sound",
		description = "Create a Sound on a part or in SoundService.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string" },
				soundId = { type = "string", description = "Numeric ID or rbxassetid:// URL" },
				volume = { type = "number" },
				looped = { type = "boolean" },
			},
			required = { "name" },
		},
	},
	{
		name = "create_atmosphere",
		description = "Add or configure Atmosphere fog/haze in Lighting.",
		parameters = {
			type = "object",
			properties = {
				density = { type = "number" },
				offset = { type = "number" },
				color = { type = "array", items = { type = "number" } },
				decay = { type = "array", items = { type = "number" } },
				glare = { type = "number" },
				haze = { type = "number" },
			},
		},
	},
	{
		name = "set_attribute",
		description = "Set a custom attribute on any instance (questId, IsCheckpoint, etc.).",
		parameters = {
			type = "object",
			properties = {
				path = { type = "string" },
				attribute = { type = "string" },
				value = {},
			},
			required = { "path", "attribute", "value" },
		},
	},
	{
		name = "get_attributes",
		description = "Read all custom attributes on an instance.",
		parameters = {
			type = "object",
			properties = { path = { type = "string" } },
			required = { "path" },
		},
	},
	{
		name = "create_proximity_prompt",
		description = "Add ProximityPrompt for E-to-interact (doors, NPCs, shop).",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				name = { type = "string" },
				actionText = { type = "string" },
				objectText = { type = "string" },
				holdDuration = { type = "number" },
				maxDistance = { type = "number" },
			},
			required = { "parent" },
		},
	},
	{
		name = "create_click_detector",
		description = "Add ClickDetector for mouse-click interactions.",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				name = { type = "string" },
				maxDistance = { type = "number" },
			},
			required = { "parent" },
		},
	},
	{
		name = "create_particles",
		description = "Add ParticleEmitter for fire, sparks, magic, lava glow.",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				name = { type = "string" },
				rate = { type = "number" },
				lifetime = { type = "number" },
				color = { type = "array", items = { type = "number" } },
				enabled = { type = "boolean" },
			},
			required = { "parent" },
		},
	},
	{
		name = "create_team",
		description = "Create a Team for FPS/red-vs-blue or team spawns.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				teamColor = { type = "string", description = "BrickColor name e.g. Bright red" },
				autoAssignable = { type = "boolean" },
			},
			required = { "name" },
		},
	},
		description = "Set atmosphere: ambient color, brightness, time of day. Use for horror (night), sim (bright day), etc.",
		parameters = {
			type = "object",
			properties = {
				ambient = { type = "array", items = { type = "number" } },
				outdoorAmbient = { type = "array", items = { type = "number" } },
				brightness = { type = "number" },
				clockTime = { type = "number", description = "0-24" },
			},
		},
	},
	{
				summary = { type = "string", description = "Brief description of what was built" },
		description = "Set any property on an existing instance: Size, Color, Anchored, Text, etc.",
			required = { "summary" },
		},
	},
}

				value = {},
	local tools = {}
	for _, spec in TOOL_SPECS do
		table.insert(tools, {
			type = "function",
			function = {
				name = spec.name,
		description = "Delete an instance by path. Use to fix mistakes; cannot delete Workspace.",
				parameters = spec.parameters,
			},
			properties = { path = { type = "string" } },
end

function ToolDefinitions.getAnthropicTools(): { any }
	-- Test
	local tools = {}
	for _, spec in SYSTEM_TOOL_SPECS do
		table.insert(tools, {
			type = "function",
			function = {
				name = spec.name,
				description = spec.description,
				parameters = spec.parameters,
			},
		})
	end
	for _, spec in CREATIVE_TOOL_SPECS do
		table.insert(tools, {
			type = "function",
			function = {
				name = spec.name,
				description = spec.description,
				parameters = spec.parameters,
			},
		})
	end
		name = "start_playtest",
		description = "Start Studio run mode to execute server scripts. Follow with get_console_output to check for errors.",
	for _, spec in SYSTEM_TOOL_SPECS do
		table.insert(tools, {
			name = spec.name,
			description = spec.description,
			input_schema = spec.parameters,
		})
	end
	for _, spec in CREATIVE_TOOL_SPECS do
		table.insert(tools, {
			name = spec.name,
			description = spec.description,
			input_schema = spec.parameters,
		})
	end
		parameters = { type = "object", properties = {} },
	},
	{
		name = "stop_playtest",
	return #TOOL_SPECS + #SYSTEM_TOOL_SPECS + #CREATIVE_TOOL_SPECS
		parameters = { type = "object", properties = {} },
	},
	-- Done
	{
	for _, spec in TOOL_SPECS do
		description = "Required final step. Call only after verifying structure and fixing playtest errors.",
			name = spec.name,
			description = spec.description,
			properties = { summary = { type = "string", description = "What was built and how to play it" } },
	return tools
end

local CATEGORY_ORDER = { "read", "build", "script", "ui", "world", "test", "done", "other" }

local CATEGORY_UI_LABEL: { [string]: string } = {
	read = "Read",
	build = "Build",
	script = "Script",
	ui = "UI",
	world = "World",
	test = "Test",
	done = "Done",
	other = "Other",
}

local CATEGORY_HEADING: { [string]: string } = {
	read = "### Read — inspect before you write",
	build = "### Build — geometry, scaffolds, and props",
	script = "### Script — Luau, remotes, and game logic",
	ui = "### UI — ScreenGui, HUD, shops, menus",
	world = "### World — lighting, VFX, audio, atmosphere",
	test = "### Test — playtest in Studio",
	done = "### Done — end the build",
	other = "### Other",
}

local CATEGORY_BLURB: { [string]: string } = {
	read = "Use these to understand the open place. Call search_tree at the start and after major steps; read_script before edit_script or patch_script.",
	build = "Creates instances in the place. Prefer scaffold_* and bulk_* for speed; use create_part for one-offs. Always pass parent paths that already exist.",
	script = "Adds or changes Luau. Server scripts go under ServerScriptService/<GameName>/; ModuleScripts often under ReplicatedStorage/<GameName>/.",
	ui = "Player-facing ScreenGui under StarterGui/<GameName>UI/. Use create_gui_layout first, then create_hud / create_ui / widgets inside it.",
	world = "Polish pass: particles on pads and pickups, lights, fog, sounds. Apply after core geometry and gameplay work.",
	test = "start_playtest runs the place; get_console_output finds errors; stop_playtest returns to edit mode before finish_build.",
	done = "finish_build MUST be your last tool call every run.",
}

local function groupSpecsByCategory(): { [string]: { any } }
	local byCategory: { [string]: { any } } = {}
	for _, cat in CATEGORY_ORDER do
		byCategory[cat] = {}
	end
	for _, spec in ToolDefinitions.getAllSpecs() do
		local cat = StudioTools.getToolCategory(spec.name)
		if not byCategory[cat] then
			byCategory[cat] = {}
		end
		table.insert(byCategory[cat], spec)
	end
	return byCategory
end

export type GuideCategory = {
	id: string,
	label: string,
	blurb: string,
	tools: { { name: string, description: string } },
}

function ToolDefinitions.getGuideCategories(): { GuideCategory }
	local grouped = groupSpecsByCategory()
	local categories: { GuideCategory } = {}
	for _, cat in CATEGORY_ORDER do
		local specs = grouped[cat]
		if specs and #specs > 0 then
			local tools: { { name: string, description: string } } = {}
			for _, spec in specs do
				table.insert(tools, { name = spec.name, description = spec.description })
			end
			table.insert(categories, {
				id = cat,
				label = CATEGORY_UI_LABEL[cat] or cat,
				blurb = CATEGORY_BLURB[cat] or "",
				tools = tools,
			})
		end
	end
	return categories
end

function ToolDefinitions.getAllSpecs(): { any }
	local all = {}
	for _, spec in TOOL_SPECS do
		table.insert(all, spec)
	end
	for _, spec in SYSTEM_TOOL_SPECS do
		table.insert(all, spec)
	end
	for _, spec in CREATIVE_TOOL_SPECS do
		table.insert(all, spec)
	end
	table.sort(all, function(a, b)
		return a.name < b.name
	end)
	return all
end

function ToolDefinitions.buildPromptGuide(): string
	local lines: { string } = {
		"## Tool reference (synced from plugin — what each tool does)",
		"",
	}

	for _, category in ToolDefinitions.getGuideCategories() do
		table.insert(lines, CATEGORY_HEADING[category.id] or ("### " .. category.label))
		if category.blurb ~= "" then
			table.insert(lines, category.blurb)
		end
		table.insert(lines, "")
		for _, tool in category.tools do
			table.insert(lines, "- **" .. tool.name .. "**: " .. tool.description)
		end
		table.insert(lines, "")
	end

	return table.concat(lines, "\n")
end

return ToolDefinitions

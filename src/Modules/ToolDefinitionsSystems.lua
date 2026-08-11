-- Additional tool schemas for full-game building
local SYSTEM_TOOL_SPECS = {
	-- Composite scaffolds (build entire subsystems in one call)
	{
		name = "scaffold_game_structure",
		description = "Create complete game folder architecture: Map, Systems, NPCs, ReplicatedStorage config, ServerScriptService, StarterGui. Call FIRST for any new game.",
		parameters = {
			type = "object",
			properties = {
				gameName = { type = "string" },
				maxPlayers = { type = "number" },
			},
			required = { "gameName" },
		},
	},
	{
		name = "scaffold_obby_system",
		description = "Deploy full obby backend: leaderstats (Wins/Stages), kill floor, ObbyManager script with checkpoint/kill/finish touch logic.",
		parameters = {
			type = "object",
			properties = { gameName = { type = "string" } },
			required = { "gameName" },
		},
	},
	{
		name = "scaffold_tycoon_plot",
		description = "Build one complete tycoon plot: base plate, claim button, dropper, collector pad.",
		parameters = {
			type = "object",
			properties = {
				gameName = { type = "string" },
				plotIndex = { type = "number" },
			},
			required = { "gameName" },
		},
	},
	{
		name = "scaffold_simulator_economy",
		description = "Full simulator economy: leaderstats, 3 coin zones with pickup scripts, rebirth pad.",
		parameters = {
			type = "object",
			properties = {
				gameName = { type = "string" },
				rebirthCost = { type = "number" },
			},
			required = { "gameName" },
		},
	},
	{
		name = "scaffold_fps_match",
		description = "FPS match backend: Kills/Deaths leaderstats, round manager, FireWeapon remote, server hitscan gun logic.",
		parameters = {
			type = "object",
			properties = {
				gameName = { type = "string" },
				roundTime = { type = "number" },
				damage = { type = "number" },
			},
			required = { "gameName" },
		},
	},
	{
		name = "scaffold_horror_system",
		description = "Dark lighting, stalker NPC, and pursuit behavior.",
		parameters = {
			type = "object",
			properties = {
				gameName = { type = "string" },
				chaseRange = { type = "number" },
				stalkerPosition = { type = "array", items = { type = "number" } },
			},
			required = { "gameName" },
		},
	},
	{
		name = "scaffold_rpg_system",
		description = "RPG foundation: Level/XP/Gold leaderstats, quest giver NPC, enemy spawns.",
		parameters = {
			type = "object",
			properties = {
				gameName = { type = "string" },
				enemyCount = { type = "number" },
				npcPosition = { type = "array", items = { type = "number" } },
			},
			required = { "gameName" },
		},
	},
	{
		name = "scaffold_data_save",
		description = "DataStore save/load script for persistent player data (Coins, Level).",
		parameters = {
			type = "object",
			properties = { storeName = { type = "string" } },
		},
	},
	{
		name = "scaffold_shop_system",
		description = "Shop purchase system: RemoteEvent + server validation against coin prices.",
		parameters = {
			type = "object",
			properties = {
				gameName = { type = "string" },
				remoteName = { type = "string" },
				prices = { type = "object", description = "itemId -> price map" },
			},
			required = { "gameName" },
		},
	},
	{
		name = "scaffold_npc_chase",
		description = "Attach pathfinding chase behavior to an existing NPC model.",
		parameters = {
			type = "object",
			properties = {
				npcPath = { type = "string" },
				range = { type = "number" },
			},
			required = { "npcPath" },
		},
	},
	{
		name = "scaffold_moving_platform",
		description = "Add TweenService sliding script to a part (moving obby platform).",
		parameters = {
			type = "object",
			properties = {
				partPath = { type = "string" },
				distance = { type = "number" },
				duration = { type = "number" },
				axis = { type = "array", items = { type = "number" } },
			},
			required = { "partPath" },
		},
	},
	-- Bulk & layout
	{
		name = "bulk_create_parts",
		description = "Create up to 60 parts in ONE call. Use for levels, arenas, buildings. Set zoneType: Checkpoint, Kill, Finish on parts.",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				parts = {
					type = "array",
					items = {
						type = "object",
						properties = {
							name = { type = "string" },
							size = { type = "array", items = { type = "number" } },
							position = { type = "array", items = { type = "number" } },
							color = { type = "array", items = { type = "number" } },
							material = { type = "string" },
							zoneType = { type = "string" },
							parent = { type = "string" },
						},
					},
				},
			},
			required = { "parts" },
		},
	},
	{
		name = "create_platform_grid",
		description = "Auto-generate a row of obby platforms with checkpoints and finish zone.",
		parameters = {
			type = "object",
			properties = {
				count = { type = "number" },
				spacing = { type = "number" },
				startPosition = { type = "array", items = { type = "number" } },
				parent = { type = "string" },
			},
		},
	},
	{
		name = "create_spawn_points",
		description = "Create multiple SpawnLocations at once.",
		parameters = {
			type = "object",
			properties = {
				positions = { type = "array", items = { type = "array", items = { type = "number" } } },
				parent = { type = "string" },
				namePrefix = { type = "string" },
			},
			required = { "positions" },
		},
	},
	-- Data & config
	{
		name = "create_value_object",
		description = "Create IntValue, StringValue, BoolValue, NumberValue for game state.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				className = { type = "string", enum = { "IntValue", "StringValue", "BoolValue", "NumberValue" } },
				parent = { type = "string" },
				value = {},
			},
			required = { "name", "className" },
		},
	},
	{
		name = "create_configuration",
		description = "Configuration folder with Number/String/Bool values for game tuning.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string" },
				values = { type = "object" },
			},
			required = { "name" },
		},
	},
	{
		name = "create_module_from_template",
		description = "Create ModuleScript from preset: GameConfig, WeaponConfig, QuestConfig, PetConfig, ShopConfig.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				template = { type = "string", enum = { "GameConfig", "WeaponConfig", "QuestConfig", "PetConfig", "ShopConfig" } },
				parent = { type = "string" },
			},
			required = { "name", "template" },
		},
	},
	-- Visual & world
	{
		name = "create_decal",
		description = "Apply decal texture to a part face.",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				textureId = { type = "string" },
				face = { type = "string" },
			},
			required = { "parent", "textureId" },
		},
	},
	{
		name = "create_mesh_part",
		description = "Create MeshPart with optional mesh/texture asset IDs.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string" },
				size = { type = "array", items = { type = "number" } },
				position = { type = "array", items = { type = "number" } },
				meshId = { type = "string" },
				textureId = { type = "string" },
			},
			required = { "name" },
		},
	},
	{
		name = "create_billboard_gui",
		description = "Floating name tag, health bar, or label above a part.",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				text = { type = "string" },
				offsetY = { type = "number" },
			},
			required = { "parent" },
		},
	},
	{
		name = "create_surface_gui",
		description = "GUI painted on a part face (posters, screens).",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				face = { type = "string" },
			},
			required = { "parent" },
		},
	},
	{
		name = "tag_instance",
		description = "Add CollectionService tag for systems to find instances (Checkpoint, CoinZone, etc.).",
		parameters = {
			type = "object",
			properties = {
				path = { type = "string" },
				tag = { type = "string" },
			},
			required = { "path", "tag" },
		},
	},
	{
		name = "fill_terrain",
		description = "Fill terrain region with Grass/Rock/Sand etc.",
		parameters = {
			type = "object",
			properties = {
				center = { type = "array", items = { type = "number" } },
				size = { type = "array", items = { type = "number" } },
				material = { type = "string" },
			},
		},
	},
	{
		name = "create_sky",
		description = "Configure Sky skybox in Lighting.",
		parameters = {
			type = "object",
			properties = {
				skyboxBk = { type = "string" },
				skyboxDn = { type = "string" },
				skyboxFt = { type = "string" },
				skyboxLf = { type = "string" },
				skyboxRt = { type = "string" },
				skyboxUp = { type = "string" },
			},
		},
	},
	{
		name = "create_highlight",
		description = "Highlight effect on NPCs, items, or objectives.",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				fillColor = { type = "array", items = { type = "number" } },
			},
			required = { "parent" },
		},
	},
	{
		name = "create_vehicle_seat",
		description = "Drivable VehicleSeat for racing games.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				position = { type = "array", items = { type = "number" } },
				maxSpeed = { type = "number" },
			},
			required = { "name" },
		},
	},
	{
		name = "create_gui_layout",
		description = "ScreenGui + styled Frame with UICorner, UIPadding, UIListLayout — proper HUD shell.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				title = { type = "string" },
				width = { type = "number" },
				height = { type = "number" },
				parent = { type = "string" },
			},
			required = { "name" },
		},
	},
	{
		name = "create_weapon_tool",
		description = "StarterPack weapon Tool with Handle and client fire script.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				gameName = { type = "string" },
			},
			required = { "name" },
		},
	},
}

return SYSTEM_TOOL_SPECS

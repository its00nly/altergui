-- Particles, models, props, and full UI tool schemas
local CREATIVE_TOOL_SPECS = {
	-- Particles & VFX
	{
		name = "create_particle_preset",
		description = "Add styled ParticleEmitter with preset: fire, smoke, sparkles, magic, lava, snow, confetti, heal, water, dust, explosion. Use on finish pads, coins, torches, portals.",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string", description = "BasePart path" },
				preset = {
					type = "string",
					enum = { "fire", "smoke", "sparkles", "magic", "lava", "snow", "confetti", "heal", "water", "dust", "explosion" },
				},
				color = { type = "array", items = { type = "number" } },
				enabled = { type = "boolean" },
				count = { type = "number", description = "For explosion preset: burst count" },
			},
			required = { "parent", "preset" },
		},
	},
	{
		name = "bulk_particle_effects",
		description = "Apply particle presets to multiple parts at once (up to 20). Great for decorating a whole level.",
		parameters = {
			type = "object",
			properties = {
				preset = { type = "string", description = "Default preset if target omits one" },
				targets = {
					type = "array",
					items = {
						type = "object",
						properties = {
							path = { type = "string" },
							preset = { type = "string" },
						},
					},
				},
			},
			required = { "targets" },
		},
	},
	{
		name = "create_beam",
		description = "Laser/beam effect between two parts (force fields, tethers, sci-fi doors).",
		parameters = {
			type = "object",
			properties = {
				part0 = { type = "string" },
				part1 = { type = "string" },
				color = { type = "array", items = { type = "number" } },
				width = { type = "number" },
				lightEmission = { type = "number" },
			},
			required = { "part0", "part1" },
		},
	},
	{
		name = "create_trail",
		description = "Motion trail on a part (speed boosts, projectiles, racing).",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				color = { type = "array", items = { type = "number" } },
				lifetime = { type = "number" },
			},
			required = { "parent" },
		},
	},
	{
		name = "create_fire",
		description = "Classic Fire object (campfires, torches, lava pools).",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				size = { type = "number" },
				heat = { type = "number" },
				color = { type = "array", items = { type = "number" } },
			},
			required = { "parent" },
		},
	},
	{
		name = "create_sparkles",
		description = "Sparkles effect on a part (coins, gems, magic items).",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				color = { type = "array", items = { type = "number" } },
			},
			required = { "parent" },
		},
	},
	{
		name = "create_smoke",
		description = "Smoke effect (chimneys, damaged machines, horror mood).",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				size = { type = "number" },
				color = { type = "array", items = { type = "number" } },
			},
			required = { "parent" },
		},
	},
	{
		name = "scaffold_visual_polish",
		description = "Auto-apply genre lighting, atmosphere, and finish-line confetti particles.",
		parameters = {
			type = "object",
			properties = {
				gameName = { type = "string" },
				genre = { type = "string", enum = { "obby", "tycoon", "simulator", "fps", "horror", "rpg", "default" } },
				finishPartPath = { type = "string" },
				clockTime = { type = "number" },
				brightness = { type = "number" },
			},
		},
	},
	-- Models & props
	{
		name = "build_prop_model",
		description = "Build a ready-made prop Model: tree, lamp_post, crate, rock, pillar, coin, trophy, chest, door, fence, barrel, sign.",
		parameters = {
			type = "object",
			properties = {
				preset = {
					type = "string",
					enum = { "tree", "lamp_post", "crate", "rock", "pillar", "coin", "trophy", "chest", "door", "fence", "barrel", "sign" },
				},
				name = { type = "string" },
				position = { type = "array", items = { type = "number" } },
				parent = { type = "string" },
			},
			required = { "preset" },
		},
	},
	{
		name = "bulk_build_props",
		description = "Place up to 20 prop models in one call. Use to decorate villages, forests, arenas.",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				props = {
					type = "array",
					items = {
						type = "object",
						properties = {
							preset = { type = "string" },
							name = { type = "string" },
							position = { type = "array", items = { type = "number" } },
						},
					},
				},
			},
			required = { "props" },
		},
	},
	{
		name = "create_model_from_parts",
		description = "Build custom Model from part specs with auto-welding and PrimaryPart.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string" },
				position = { type = "array", items = { type = "number" } },
				primaryPart = { type = "string" },
				weldAll = { type = "boolean" },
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
							shape = { type = "string" },
						},
					},
				},
			},
			required = { "name", "parts" },
		},
	},
	{
		name = "create_wedge",
		description = "Create WedgePart for ramps, roofs, slopes.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				size = { type = "array", items = { type = "number" } },
				position = { type = "array", items = { type = "number" } },
				color = { type = "array", items = { type = "number" } },
				material = { type = "string" },
				parent = { type = "string" },
			},
			required = { "name" },
		},
	},
	{
		name = "create_truss",
		description = "Create TrussPart for climbable structures, bridges, scaffolding.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				size = { type = "array", items = { type = "number" } },
				position = { type = "array", items = { type = "number" } },
				color = { type = "array", items = { type = "number" } },
				parent = { type = "string" },
			},
			required = { "name" },
		},
	},
	{
		name = "create_special_mesh",
		description = "Add SpecialMesh to a part (Sphere, Cylinder, FileMesh, etc.).",
		parameters = {
			type = "object",
			properties = {
				parent = { type = "string" },
				meshType = { type = "string", enum = { "Sphere", "Cylinder", "Head", "Wedge", "Brick", "FileMesh" } },
				meshId = { type = "string" },
				scale = { type = "array", items = { type = "number" } },
			},
			required = { "parent", "meshType" },
		},
	},
	{
		name = "insert_models",
		description = "Insert up to 10 Creator Store models by asset ID. Use for high-quality props, vehicles, weapons.",
		parameters = {
			type = "object",
			properties = {
				assetIds = { type = "array", items = { type = "number" } },
				parent = { type = "string" },
				startPosition = { type = "array", items = { type = "number" } },
			},
			required = { "assetIds" },
		},
	},
	-- Full UI
	{
		name = "create_hud",
		description = "Complete game HUD: title, stat labels (Coins/Score/etc), health bar, optional timer. Creates ScreenGui in StarterGui.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				title = { type = "string" },
				stats = { type = "array", items = { type = "string" } },
				showHealth = { type = "boolean" },
				showTimer = { type = "boolean" },
				timerText = { type = "string" },
			},
			required = { "name" },
		},
	},
	{
		name = "create_shop_ui",
		description = "Full shop panel with scrollable item rows and Buy buttons. Wire to scaffold_shop_system remote.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				title = { type = "string" },
				width = { type = "number" },
				height = { type = "number" },
				items = {
					type = "array",
					items = {
						type = "object",
						properties = {
							id = { type = "string" },
							name = { type = "string" },
							price = { type = "number" },
						},
					},
				},
			},
			required = { "name" },
		},
	},
	{
		name = "create_menu_screen",
		description = "Main menu ScreenGui with title, subtitle, and Play button.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				title = { type = "string" },
				subtitle = { type = "string" },
				playButtonText = { type = "string" },
				backgroundColor = { type = "array", items = { type = "number" } },
			},
			required = { "name" },
		},
	},
	{
		name = "create_styled_widget",
		description = "Styled TextButton, TextLabel, or ImageLabel with UICorner and optional UIStroke.",
		parameters = {
			type = "object",
			properties = {
				widgetType = { type = "string", enum = { "button", "label", "image" } },
				name = { type = "string" },
				parent = { type = "string" },
				text = { type = "string" },
				imageId = { type = "string" },
				width = { type = "number" },
				height = { type = "number" },
				position = { type = "array", items = { type = "number" }, description = "[scaleX, offsetX, scaleY, offsetY]" },
				backgroundColor = { type = "array", items = { type = "number" } },
				textColor = { type = "array", items = { type = "number" } },
				cornerRadius = { type = "number" },
				strokeThickness = { type = "number" },
			},
			required = { "widgetType", "name" },
		},
	},
	{
		name = "create_progress_bar",
		description = "Health bar, XP bar, or loading bar with fill frame.",
		parameters = {
			type = "object",
			properties = {
				name = { type = "string" },
				parent = { type = "string" },
				width = { type = "number" },
				height = { type = "number" },
				fillAmount = { type = "number", description = "0-1" },
				fillColor = { type = "array", items = { type = "number" } },
				label = { type = "string" },
				position = { type = "array", items = { type = "number" } },
			},
			required = { "name" },
		},
	},
	{
		name = "apply_ui_style",
		description = "Add UICorner, UIStroke, UIPadding, or UIGradient to an existing GuiObject.",
		parameters = {
			type = "object",
			properties = {
				path = { type = "string" },
				cornerRadius = { type = "number" },
				strokeThickness = { type = "number" },
				strokeColor = { type = "array", items = { type = "number" } },
				padding = { type = "number" },
				gradient = { type = "array", items = { type = "array", items = { type = "number" } } },
			},
			required = { "path" },
		},
	},
}

return CREATIVE_TOOL_SPECS

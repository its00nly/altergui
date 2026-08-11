/** Auto-generated from Lua tool definitions — run: node scripts/generate-docs-tools.js */
export const DOCS_TOOLS = [
  {
    "name": "create_game_root",
    "description": "Create the root game folder in Workspace with Map, NPCs, and Interactables subfolders. Always call this first for a new game.",
    "category": "Build"
  },
  {
    "name": "create_folder",
    "description": "Create an organizational Folder. Use to separate Systems, UI, Zones, etc. before adding content.",
    "category": "Build"
  },
  {
    "name": "create_part",
    "description": "Create anchored level geometry: platforms, walls, floors, decorations. Default parent is the game Map folder.",
    "category": "Build"
  },
  {
    "name": "create_spawn_location",
    "description": "Create a SpawnLocation where players spawn.",
    "category": "Systems"
  },
  {
    "name": "create_script",
    "description": "Create a Script, LocalScript, or ModuleScript with Luau source code.",
    "category": "Script"
  },
  {
    "name": "set_lighting",
    "description": "Configure Lighting service for mood and atmosphere.",
    "category": "World"
  },
  {
    "name": "clone_instance",
    "description": "Clone an existing instance to duplicate platforms, props, or UI elements quickly.",
    "category": "Build"
  },
  {
    "name": "search_tree",
    "description": "Search the instance hierarchy by path, depth, className, or name. Use before editing to understand the project.",
    "category": "Read"
  },
  {
    "name": "inspect_instance",
    "description": "Get detailed properties and children of a specific instance by path.",
    "category": "Read"
  },
  {
    "name": "list_children",
    "description": "List immediate children of a path. Shorthand for search_tree with maxDepth=1.",
    "category": "Read"
  },
  {
    "name": "script_grep",
    "description": "Search all scripts for a text pattern. Use to find existing logic before creating duplicates.",
    "category": "Read"
  },
  {
    "name": "get_selection",
    "description": "Get instances currently selected in Studio Explorer.",
    "category": "Read"
  },
  {
    "name": "set_selection",
    "description": "Select instances in Explorer by path array.",
    "category": "Read"
  },
  {
    "name": "read_script",
    "description": "Read Luau source from a Script, LocalScript, or ModuleScript. Use before edit_script to see current code.",
    "category": "Read"
  },
  {
    "name": "get_console_output",
    "description": "Read recent Studio Output log lines. Use after start_playtest to catch script errors.",
    "category": "Read"
  },
  {
    "name": "list_children",
    "description": "List instances under a path so you can inspect what was created.",
    "category": "Read"
  },
  {
    "name": "set_property",
    "description": "Set a property on an existing instance (Size, Color, Anchored, etc.).",
    "category": "Build"
  },
  {
    "name": "edit_script",
    "description": "Replace the full source of an existing script. Prefer read_script first, then edit with complete updated source.",
    "category": "Script"
  },
  {
    "name": "create_tool",
    "description": "Create a Tool with Handle part in StarterPack (weapons, keys, items).",
    "category": "Build"
  },
  {
    "name": "create_leaderstats",
    "description": "Create a ServerScriptService script that sets up leaderstats IntValues on PlayerAdded.",
    "category": "Script"
  },
  {
    "name": "patch_script",
    "description": "Replace a line range in a script without rewriting the whole file. Use for small fixes.",
    "category": "Script"
  },
  {
    "name": "create_bindable",
    "description": "Create BindableEvent or BindableFunction for same-process signals.",
    "category": "Script"
  },
  {
    "name": "create_npc",
    "description": "Create a simple Humanoid NPC model (R6-style) for enemies, quest givers, or stalkers.",
    "category": "Systems"
  },
  {
    "name": "group_into_model",
    "description": "Group multiple parts under a Model and set PrimaryPart.",
    "category": "Build"
  },
  {
    "name": "weld_parts",
    "description": "Weld two parts together with WeldConstraint.",
    "category": "Build"
  },
  {
    "name": "align_parts",
    "description": "Space parts evenly along X, Y, or Z axis.",
    "category": "Build"
  },
  {
    "name": "insert_asset",
    "description": "Insert a Roblox asset by ID (Creator Store model/mesh). Requires valid assetId number.",
    "category": "Build"
  },
  {
    "name": "move_instance",
    "description": "Reparent an instance to a new folder path.",
    "category": "Build"
  },
  {
    "name": "create_remote",
    "description": "Create a RemoteEvent or RemoteFunction in ReplicatedStorage for client-server communication.",
    "category": "Script"
  },
  {
    "name": "execute_luau",
    "description": "Run Luau in the plugin context for bulk operations (e.g. arrange 10 parts in a grid). Returns print output.",
    "category": "Script"
  },
  {
    "name": "create_ui",
    "description": "Create ScreenGui, Frame, TextLabel, TextButton, etc. in StarterGui for HUD, shop, or timer UI.",
    "category": "UI"
  },
  {
    "name": "create_light",
    "description": "Add PointLight, SpotLight, or SurfaceLight to a part.",
    "category": "World"
  },
  {
    "name": "create_sound",
    "description": "Create a Sound on a part or in SoundService.",
    "category": "World"
  },
  {
    "name": "create_atmosphere",
    "description": "Add or configure Atmosphere fog/haze in Lighting.",
    "category": "World"
  },
  {
    "name": "set_attribute",
    "description": "Set a custom attribute on any instance (questId, IsCheckpoint, etc.).",
    "category": "Build"
  },
  {
    "name": "get_attributes",
    "description": "Read all custom attributes on an instance.",
    "category": "Read"
  },
  {
    "name": "create_proximity_prompt",
    "description": "Add ProximityPrompt for E-to-interact (doors, NPCs, shop).",
    "category": "Build"
  },
  {
    "name": "create_click_detector",
    "description": "Add ClickDetector for mouse-click interactions.",
    "category": "Build"
  },
  {
    "name": "create_particles",
    "description": "Add ParticleEmitter for fire, sparks, magic, lava glow.",
    "category": "World"
  },
  {
    "name": "create_team",
    "description": "Create a Team for FPS/red-vs-blue or team spawns.",
    "category": "Systems"
  },
  {
    "name": "start_playtest",
    "description": "Start Studio run mode to execute server scripts. Follow with get_console_output to check for errors.",
    "category": "Build"
  },
  {
    "name": "scaffold_game_structure",
    "description": "Create complete game folder architecture: Map, Systems, NPCs, ReplicatedStorage config, ServerScriptService, StarterGui. Call FIRST for any new game.",
    "category": "Scaffolds"
  },
  {
    "name": "scaffold_obby_system",
    "description": "Deploy full obby backend: leaderstats (Wins/Stages), kill floor, ObbyManager script with checkpoint/kill/finish touch logic.",
    "category": "Scaffolds"
  },
  {
    "name": "scaffold_tycoon_plot",
    "description": "Build one complete tycoon plot: base plate, claim button, dropper, collector pad.",
    "category": "Scaffolds"
  },
  {
    "name": "scaffold_simulator_economy",
    "description": "Full simulator economy: leaderstats, 3 coin zones with pickup scripts, rebirth pad.",
    "category": "Scaffolds"
  },
  {
    "name": "scaffold_fps_match",
    "description": "FPS match backend: Kills/Deaths leaderstats, round manager, FireWeapon remote, server hitscan gun logic.",
    "category": "Scaffolds"
  },
  {
    "name": "scaffold_horror_system",
    "description": "Dark lighting, stalker NPC, and pursuit behavior.",
    "category": "Scaffolds"
  },
  {
    "name": "scaffold_rpg_system",
    "description": "RPG foundation: Level/XP/Gold leaderstats, quest giver NPC, enemy spawns.",
    "category": "Scaffolds"
  },
  {
    "name": "scaffold_data_save",
    "description": "DataStore save/load script for persistent player data (Coins, Level).",
    "category": "Scaffolds"
  },
  {
    "name": "scaffold_shop_system",
    "description": "Shop purchase system: RemoteEvent + server validation against coin prices.",
    "category": "Scaffolds"
  },
  {
    "name": "scaffold_npc_chase",
    "description": "Attach pathfinding chase behavior to an existing NPC model.",
    "category": "Scaffolds"
  },
  {
    "name": "scaffold_moving_platform",
    "description": "Add TweenService sliding script to a part (moving obby platform).",
    "category": "Scaffolds"
  },
  {
    "name": "bulk_create_parts",
    "description": "Create up to 60 parts in ONE call. Use for levels, arenas, buildings. Set zoneType: Checkpoint, Kill, Finish on parts.",
    "category": "Build"
  },
  {
    "name": "create_platform_grid",
    "description": "Auto-generate a row of obby platforms with checkpoints and finish zone.",
    "category": "Build"
  },
  {
    "name": "create_spawn_points",
    "description": "Create multiple SpawnLocations at once.",
    "category": "Systems"
  },
  {
    "name": "create_value_object",
    "description": "Create IntValue, StringValue, BoolValue, NumberValue for game state.",
    "category": "Build"
  },
  {
    "name": "create_configuration",
    "description": "Configuration folder with Number/String/Bool values for game tuning.",
    "category": "Build"
  },
  {
    "name": "create_module_from_template",
    "description": "Create ModuleScript from preset: GameConfig, WeaponConfig, QuestConfig, PetConfig, ShopConfig.",
    "category": "Script"
  },
  {
    "name": "create_decal",
    "description": "Apply decal texture to a part face.",
    "category": "World"
  },
  {
    "name": "create_mesh_part",
    "description": "Create MeshPart with optional mesh/texture asset IDs.",
    "category": "Build"
  },
  {
    "name": "create_billboard_gui",
    "description": "Floating name tag, health bar, or label above a part.",
    "category": "UI"
  },
  {
    "name": "create_surface_gui",
    "description": "GUI painted on a part face (posters, screens).",
    "category": "UI"
  },
  {
    "name": "tag_instance",
    "description": "Add CollectionService tag for systems to find instances (Checkpoint, CoinZone, etc.).",
    "category": "Build"
  },
  {
    "name": "fill_terrain",
    "description": "Fill terrain region with Grass/Rock/Sand etc.",
    "category": "World"
  },
  {
    "name": "create_sky",
    "description": "Configure Sky skybox in Lighting.",
    "category": "World"
  },
  {
    "name": "create_highlight",
    "description": "Highlight effect on NPCs, items, or objectives.",
    "category": "World"
  },
  {
    "name": "create_vehicle_seat",
    "description": "Drivable VehicleSeat for racing games.",
    "category": "Build"
  },
  {
    "name": "create_gui_layout",
    "description": "ScreenGui + styled Frame with UICorner, UIPadding, UIListLayout — proper HUD shell.",
    "category": "UI"
  },
  {
    "name": "create_weapon_tool",
    "description": "StarterPack weapon Tool with Handle and client fire script.",
    "category": "Systems"
  },
  {
    "name": "create_particle_preset",
    "description": "Add styled ParticleEmitter with preset: fire, smoke, sparkles, magic, lava, snow, confetti, heal, water, dust, explosion. Use on finish pads, coins, torches, portals.",
    "category": "World"
  },
  {
    "name": "bulk_particle_effects",
    "description": "Apply particle presets to multiple parts at once (up to 20). Great for decorating a whole level.",
    "category": "World"
  },
  {
    "name": "create_beam",
    "description": "Laser/beam effect between two parts (force fields, tethers, sci-fi doors).",
    "category": "Build"
  },
  {
    "name": "create_trail",
    "description": "Motion trail on a part (speed boosts, projectiles, racing).",
    "category": "Build"
  },
  {
    "name": "create_fire",
    "description": "Classic Fire object (campfires, torches, lava pools).",
    "category": "Build"
  },
  {
    "name": "create_sparkles",
    "description": "Sparkles effect on a part (coins, gems, magic items).",
    "category": "Build"
  },
  {
    "name": "create_smoke",
    "description": "Smoke effect (chimneys, damaged machines, horror mood).",
    "category": "Build"
  },
  {
    "name": "scaffold_visual_polish",
    "description": "Auto-apply genre lighting, atmosphere, and finish-line confetti particles.",
    "category": "Scaffolds"
  },
  {
    "name": "build_prop_model",
    "description": "Build a ready-made prop Model: tree, lamp_post, crate, rock, pillar, coin, trophy, chest, door, fence, barrel, sign.",
    "category": "UI"
  },
  {
    "name": "bulk_build_props",
    "description": "Place up to 20 prop models in one call. Use to decorate villages, forests, arenas.",
    "category": "UI"
  },
  {
    "name": "create_model_from_parts",
    "description": "Build custom Model from part specs with auto-welding and PrimaryPart.",
    "category": "Build"
  },
  {
    "name": "create_wedge",
    "description": "Create WedgePart for ramps, roofs, slopes.",
    "category": "Build"
  },
  {
    "name": "create_truss",
    "description": "Create TrussPart for climbable structures, bridges, scaffolding.",
    "category": "Build"
  },
  {
    "name": "create_special_mesh",
    "description": "Add SpecialMesh to a part (Sphere, Cylinder, FileMesh, etc.).",
    "category": "Build"
  },
  {
    "name": "insert_models",
    "description": "Insert up to 10 Creator Store models by asset ID. Use for high-quality props, vehicles, weapons.",
    "category": "Build"
  },
  {
    "name": "create_hud",
    "description": "Complete game HUD: title, stat labels (Coins/Score/etc), health bar, optional timer. Creates ScreenGui in StarterGui.",
    "category": "UI"
  },
  {
    "name": "create_shop_ui",
    "description": "Full shop panel with scrollable item rows and Buy buttons. Wire to scaffold_shop_system remote.",
    "category": "UI"
  },
  {
    "name": "create_menu_screen",
    "description": "Main menu ScreenGui with title, subtitle, and Play button.",
    "category": "UI"
  },
  {
    "name": "create_styled_widget",
    "description": "Styled TextButton, TextLabel, or ImageLabel with UICorner and optional UIStroke.",
    "category": "UI"
  },
  {
    "name": "create_progress_bar",
    "description": "Health bar, XP bar, or loading bar with fill frame.",
    "category": "UI"
  },
  {
    "name": "apply_ui_style",
    "description": "Add UICorner, UIStroke, UIPadding, or UIGradient to an existing GuiObject.",
    "category": "UI"
  }
];

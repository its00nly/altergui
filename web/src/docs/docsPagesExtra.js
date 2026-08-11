/** Extended guide pages — deep dives & reference */
export const DOCS_PAGES_EXTRA = {
  concepts: {
    title: "Core concepts",
    description: "Spec, build, tool, scaffold — the vocabulary of AlterGui.",
    sections: [
      { type: "lead", text: "AlterGui speaks in specs and tools. Understanding the vocabulary makes every build faster." },
      { type: "h2", id: "spec", text: "Spec" },
      { type: "p", text: "Natural-language instructions you write in Compose. One spec per build run." },
      { type: "h2", id: "build", text: "Build" },
      { type: "p", text: "One agent loop from spec to finish_build. Everything written in that loop is one undo stack." },
      { type: "h2", id: "tool", text: "Tool" },
      { type: "p", text: "A single Studio operation the agent invokes — create_part, edit_script, scaffold_obby_system, etc." },
      { type: "h2", id: "scaffold", text: "Scaffold" },
      { type: "p", text: "High-level tools that deploy entire systems (obby backend, tycoon plot, FPS match) in one call." },
      { type: "h2", id: "preset", text: "Genre preset" },
      { type: "p", text: "Seeds both your spec text and a bias toward genre-specific scaffolds and tools." },
    ],
  },
  glossary: {
    title: "Glossary",
    description: "Terms you'll see in logs, docs, and settings.",
    sections: [
      { type: "table", headers: ["Term", "Meaning"], rows: [
        ["AlterGui Cloud", "Hosted models — unlocked with your license key"],
        ["Agent loop", "Repeated model → tool → result cycles until finish_build"],
        ["Context budget", "Max tokens sent to the model per turn (60k–128k)"],
        ["Tool memory", "How aggressively past tool results are compressed"],
        ["Session memory", "Pro feature — place state remembered between Studio sessions"],
        ["finish_build", "Required final tool — ends the agent loop"],
        ["zoneType", "Part metadata: Checkpoint, Kill, Finish for obby geometry"],
      ]},
    ],
  },
  "writing-specs": {
    title: "Writing specs",
    description: "How to describe worlds the agent understands.",
    sections: [
      { type: "lead", text: "Good specs are concrete, scoped, and spatial. Vague poetry confuses tool selection." },
      { type: "h2", id: "structure", text: "Structure" },
      { type: "list", items: [
        "What — obby, tycoon, horror hallway",
        "Scale — stage count, stud sizes, room count",
        "Systems — checkpoints, shop, kill floor, round timer",
        "Style — neon, dark, pizza theme, red vs blue teams",
      ]},
      { type: "h2", id: "good", text: "Good example" },
      { type: "code", lang: "text", text: "12-stage neon obby, 8-stud platforms, checkpoint pads with sparkles,\nlava at Y=0, stage counter HUD, gold finish trophy." },
      { type: "h2", id: "bad", text: "Avoid" },
      { type: "list", items: [
        "Make it fun (no actionable detail)",
        "Build everything at once (split across runs)",
        "Ignore existing instance names when iterating",
      ]},
    ],
  },
  iterating: {
    title: "Iterating on a place",
    description: "Follow-up builds on an existing place.",
    sections: [
      { type: "lead", text: "AlterGui reads the open place before every run. Reference what already exists." },
      { type: "h2", id: "reference", text: "Reference by name" },
      { type: "p", text: "Use Explorer names: Stage_08, CashCollector, ObbyManager. The agent uses search_tree and inspect_instance first." },
      { type: "h2", id: "examples", text: "Follow-up specs" },
      { type: "list", items: [
        "Add 5 harder stages after Stage_08",
        "Patch round timer to 90 seconds",
        "Style the shop UI with rounded corners and orange accent",
        "Add particle sparkles to all checkpoint pads",
      ]},
      { type: "callout", variant: "tip", title: "Undo", text: "Each follow-up is its own build. Ctrl+Z undoes the whole follow-up run." },
    ],
  },
  playtesting: {
    title: "Playtesting",
    description: "start_playtest, console output, and fixing errors.",
    sections: [
      { type: "h2", id: "flow", text: "Playtest flow" },
      { type: "steps", items: [
        { title: "finish_build", body: "Ensure the agent completed the loop." },
        { title: "start_playtest", body: "Studio enters run mode — server scripts execute." },
        { title: "get_console_output", body: "Read Output for errors. Filter MessageError in your head." },
        { title: "stop_playtest", body: "Return to edit mode." },
        { title: "Follow-up spec", body: "Patch scripts or fix paths based on errors." },
      ]},
    ],
  },
  "log-tab": {
    title: "Log tab",
    description: "Reading tool output during a build.",
    sections: [
      { type: "p", text: "Each line: tool_name · short detail. The progress bar shows loop completion." },
      { type: "h2", id: "patterns", text: "Common patterns" },
      { type: "list", items: [
        "scaffold_* early — system backends first",
        "bulk_create_parts mid-run — geometry batches",
        "create_hud / create_shop_ui — UI near the end",
        "finish_build last — always",
      ]},
    ],
  },
  models: {
    title: "Model tiers",
    description: "Speck through Vast.",
    sections: [
      { type: "grid", items: [
        { title: "Speck · Micro", body: "Fastest — simple geometry and small specs" },
        { title: "Small · Medium", body: "Default range for most full-world builds" },
        { title: "Heavy · Large", body: "Multi-system scaffolds and complex scripts" },
        { title: "Vast", body: "Maximum depth — optional custom model routing" },
      ]},
      { type: "callout", variant: "tip", title: "Start at Medium", text: "Move up when builds miss systems or scripts get truncated." },
    ],
  },
  providers: {
    title: "AlterGui Cloud",
    description: "How models are routed.",
    sections: [
      { type: "p", text: "You pick a tier in Settings — Speck through Vast. AlterGui Cloud routes the model. There is no provider toggle or API key field." },
      { type: "p", text: "Pro and Pro+ include more Cloud credit each billing cycle." },
    ],
  },
  "custom-models": {
    title: "Vast tier",
    description: "Maximum depth and custom routing.",
    sections: [
      { type: "p", text: "Select Vast in Settings for the most thorough builds. Optionally paste a custom model ID for Cloud routing." },
      { type: "callout", variant: "warn", title: "Tool calling", text: "Custom models must support function/tool calling." },
    ],
  },
  "session-memory": {
    title: "Session memory",
    description: "Pro feature — context between Studio days.",
    sections: [
      { type: "lead", text: "Pro saves build state so the agent remembers map layout, scripts, and progress when you reopen Studio." },
      { type: "p", text: "Pair with resume for long projects split across sessions." },
    ],
  },
  "cloud-api": {
    title: "AlterGui Cloud",
    description: "Hosted models on Pro and Pro+.",
    sections: [
      { type: "p", text: "No API key in Settings — license key unlocks Cloud. Models run through AlterGui's API." },
      { type: "p", text: "Track usage in Settings. Overage details in lander billing section." },
    ],
  },
  "folder-structure": {
    title: "Place folder structure",
    description: "Where AlterGui writes content.",
    sections: [
      { type: "table", headers: ["Service", "Typical content"], rows: [
        ["Workspace", "Map geometry, spawn, props, NPCs"],
        ["ServerScriptService", "Game logic, managers, data save"],
        ["ReplicatedStorage", "Remotes, modules, config"],
        ["StarterGui", "HUD, menus, shops"],
        ["StarterPack", "Tools, weapons"],
        ["Lighting", "Atmosphere, sky, time of day"],
      ]},
      { type: "callout", variant: "tip", title: "scaffold_game_structure", text: "Creates Map, NPCs, Interactables under a PascalCase game root." },
    ],
  },
  "place-anatomy": {
    title: "Place anatomy",
    description: "What the agent reads before building.",
    sections: [
      { type: "p", text: "search_tree, inspect_instance, read_script, and script_grep run before destructive edits on existing places." },
      { type: "list", items: [
        "Instance hierarchy up to configurable depth",
        "Script sources (preview lines depend on compression mode)",
        "Current Explorer selection",
        "Custom attributes on instances",
      ]},
    ],
  },
  "ui-patterns": {
    title: "UI patterns",
    description: "HUDs, shops, and menus.",
    sections: [
      { type: "list", items: [
        "create_hud — stat labels, health bar, timer",
        "create_shop_ui — scrollable item rows + Buy buttons",
        "create_menu_screen — title + Play button",
        "create_gui_layout — styled shell with UICorner/UIPadding",
        "apply_ui_style — polish existing GuiObjects",
      ]},
      { type: "p", text: "Wire shop UI to scaffold_shop_system remotes for purchase validation." },
    ],
  },
  "particles-guide": {
    title: "Particles & VFX",
    description: "Presets, bulk effects, beams, trails.",
    sections: [
      { type: "p", text: "create_particle_preset supports fire, smoke, sparkles, magic, lava, snow, confetti, heal, water, dust, explosion." },
      { type: "p", text: "bulk_particle_effects decorates up to 20 parts in one call — great for checkpoint rows." },
      { type: "list", items: ["create_beam", "create_trail", "create_fire", "create_sparkles", "create_smoke", "scaffold_visual_polish"] },
    ],
  },
  "scripting-patterns": {
    title: "Scripting patterns",
    description: "create, edit, patch — when to use each.",
    sections: [
      { type: "grid", items: [
        { title: "create_script", body: "New Script/LocalScript/Module from scratch" },
        { title: "edit_script", body: "Full rewrite — read_script first" },
        { title: "patch_script", body: "Line-range replace for small fixes" },
        { title: "execute_luau", body: "Sandboxed bulk ops — grids of parts" },
      ]},
    ],
  },
  "scaffolds-overview": {
    title: "Scaffolds overview",
    description: "System-deploy tools — start here for new games.",
    sections: [
      { type: "lead", text: "Scaffolds write folders, scripts, remotes, and config in one shot. Always before bulk geometry." },
      { type: "p", text: "See the Scaffolds section in the sidebar for every scaffold_* tool with pairing suggestions." },
      { type: "callout", variant: "tip", title: "Order", text: "scaffold_game_structure → genre scaffold → bulk_create_parts → UI → finish_build" },
    ],
  },
  greenfield: {
    title: "Greenfield builds",
    description: "Empty place → playable world.",
    sections: [
      { type: "steps", items: [
        { title: "Pick genre preset", body: "Seeds spec + tool bias." },
        { title: "Run scaffold", body: "Backend systems first." },
        { title: "Geometry pass", body: "bulk_create_parts or create_platform_grid." },
        { title: "UI + polish", body: "HUD, particles, atmosphere." },
        { title: "Playtest", body: "start_playtest → fix → finish_build." },
      ]},
    ],
  },
  "existing-place": {
    title: "Existing places",
    description: "Building on top of work in progress.",
    sections: [
      { type: "p", text: "The agent inspects first. Name instances clearly so follow-up specs can reference them." },
      { type: "p", text: "Prefer patch_script for small logic changes; bulk_create_parts for new geometry zones." },
    ],
  },
  "first-build": {
    title: "Your first build",
    description: "Step-by-step first session.",
    sections: [
      { type: "p", text: "See Quickstart for the full walkthrough. This page is the checklist." },
      { type: "list", items: [
        "Install plugin · restart Studio",
        "Enable HTTP on place",
        "Activate license key",
        "Open Compose · pick Obby preset",
        "Send · watch Log tab",
        "Explorer review · Play test",
      ]},
    ],
  },
  "http-setup": {
    title: "HTTP setup",
    description: "Enable API calls from Studio.",
    sections: [
      { type: "steps", items: [
        { title: "Game Settings", body: "Home → Game Settings" },
        { title: "Security", body: "Allow HTTP Requests → ON" },
        { title: "Save place", body: "Required for setting to persist" },
      ]},
      { type: "callout", variant: "warn", title: "Symptom", text: "Builds that silently produce nothing often mean HTTP is off." },
    ],
  },
  "keyboard-shortcuts": {
    title: "Keyboard shortcuts",
    description: "Docs and Studio.",
    sections: [
      { type: "table", headers: ["Shortcut", "Action"], rows: [
        ["⌘K / Ctrl+K", "Search docs (on /docs)"],
        ["Ctrl+Z", "Undo last tool call / Studio edit"],
        ["Ctrl+Shift+Z", "Redo in Studio"],
        ["F5", "Play in Studio (after start_playtest or manual)"],
      ]},
    ],
  },
  "studio-permissions": {
    title: "Studio permissions",
    description: "What AlterGui needs from Studio.",
    sections: [
      { type: "list", items: [
        "Plugin execution enabled",
        "HTTP enabled on place",
        "Network access from Studio",
        "Write access to open place (not read-only)",
      ]},
    ],
  },
  performance: {
    title: "Performance tips",
    description: "Faster builds, fewer tokens.",
    sections: [
      { type: "list", items: [
        "Use Compact context for simple geometry-only specs",
        "Save tokens compression for iteration-heavy sessions",
        "Split mega-specs into 2–3 focused builds",
        "Use bulk_* tools instead of dozens of create_part calls",
      ]},
    ],
  },
  remotes: {
    title: "Remotes & modules",
    description: "Client-server wiring patterns.",
    sections: [
      { type: "p", text: "create_remote for RemoteEvent/RemoteFunction. scaffold_shop_system and scaffold_fps_match create standard remotes." },
      { type: "p", text: "create_module_from_template for GameConfig, WeaponConfig, ShopConfig presets." },
    ],
  },
  "error-recovery": {
    title: "Error recovery",
    description: "When builds go wrong.",
    sections: [
      { type: "list", items: [
        "Ctrl+Z to undo the entire run",
        "Check Log tab for failed tool names",
        "get_console_output after playtest",
        "Simpler spec on retry",
        "Revert place file from version history if needed",
      ]},
    ],
  },
  faq: {
    title: "Docs FAQ",
    description: "Quick answers.",
    sections: [
      { type: "h2", id: "publish", text: "Does it run in live games?" },
      { type: "p", text: "No — Studio plugin only. Publish normally when ready." },
      { type: "h2", id: "undo", text: "Can I undo?" },
      { type: "p", text: "Yes — full Studio undo stack." },
      { type: "h2", id: "key", text: "Need an API key?" },
      { type: "p", text: "No — activate your license key. AlterGui Cloud includes the models." },
    ],
  },
};

export const DOCS_NAV_EXTRA = [
  {
    title: "Fundamentals",
    items: [
      { slug: "concepts", title: "Core concepts", description: "Spec, build, tool, scaffold" },
      { slug: "glossary", title: "Glossary", description: "Terms & definitions" },
      { slug: "writing-specs", title: "Writing specs", description: "Describe worlds clearly" },
      { slug: "first-build", title: "Your first build", description: "First session checklist" },
    ],
  },
  {
    title: "Workflows",
    items: [
      { slug: "greenfield", title: "Greenfield builds", description: "Empty place → world" },
      { slug: "existing-place", title: "Existing places", description: "Iterate on WIP" },
      { slug: "iterating", title: "Iterating", description: "Follow-up specs" },
      { slug: "playtesting", title: "Playtesting", description: "Test & fix scripts" },
      { slug: "cookbook", title: "Spec cookbook", description: "Copy-paste specs" },
    ],
  },
  {
    title: "Panel deep dives",
    items: [
      { slug: "log-tab", title: "Log tab", description: "Reading tool output" },
      { slug: "models", title: "Model tiers", description: "Speck → Vast" },
      { slug: "providers", title: "AlterGui Cloud", description: "Hosted routing" },
      { slug: "custom-models", title: "Vast tier", description: "Maximum depth" },
      { slug: "session-memory", title: "Session memory", description: "Pro persistence" },
      { slug: "cloud-api", title: "AlterGui Cloud", description: "Hosted API" },
    ],
  },
  {
    title: "Architecture",
    items: [
      { slug: "scaffolds-overview", title: "Scaffolds overview", description: "System-deploy tools" },
      { slug: "folder-structure", title: "Folder structure", description: "Where content goes" },
      { slug: "place-anatomy", title: "Place anatomy", description: "What the agent reads" },
      { slug: "ui-patterns", title: "UI patterns", description: "HUDs & shops" },
      { slug: "particles-guide", title: "Particles & VFX", description: "Effects guide" },
      { slug: "scripting-patterns", title: "Scripting patterns", description: "create / edit / patch" },
      { slug: "remotes", title: "Remotes & modules", description: "Client-server wiring" },
    ],
  },
  {
    title: "Help",
    items: [
      { slug: "http-setup", title: "HTTP setup", description: "Enable API calls" },
      { slug: "studio-permissions", title: "Studio permissions", description: "Requirements" },
      { slug: "performance", title: "Performance", description: "Speed & tokens" },
      { slug: "error-recovery", title: "Error recovery", description: "When builds fail" },
      { slug: "keyboard-shortcuts", title: "Shortcuts", description: "Keyboard reference" },
      { slug: "faq", title: "Docs FAQ", description: "Quick answers" },
    ],
  },
];

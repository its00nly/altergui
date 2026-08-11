/** Checkout URLs — swap for your Lemon Squeezy / Stripe links when live */
export const SITE = {
  pricingUrl: "/#pricing",
  demoProKey: "AGPRO-DEMO-2026-ALTER",
  quotaWindowHours: 12,
  freeMessagesPerWindow: 5,
  proMessagesPerWindow: 25,
  proPlusMessagesPerWindow: 50,
};

/** Roblox Studio plugin — keep version in sync with src/Modules/AppConfig.lua */
export const PLUGIN = {
  version: "1.9.7",
  name: "AlterGui",
  downloadZip: "/AlterGui-plugin.zip",
  installScript: ".\\install.bat",
  pluginsFolderHint: "Roblox → Plugins → Plugins Folder → AlterGui/",
};

export const CLOUD_API = {
  billingCycleLabel: "billing cycle",
  overageLabel: "Pay as you go",
  tiers: {
    pro: { priceUsd: 14, includedCreditUsd: 10 },
    proPlus: { priceUsd: 30, includedCreditUsd: 25 },
  },
  overageExplainer:
    "Pro includes $10 and Pro+ includes $25 of AlterGui Cloud API usage each billing cycle. We meter token spend at provider cost. If you exceed your included amount before the cycle resets, overage is billed pay-as-you-go on your subscription.",
  freeTierNote: "Free tier includes AlterGui Cloud with a starter license key.",
};

export const MESSAGE_EXPLAINER =
  "One message = one build. You send a spec and AlterGui runs until the world is assembled.";

export const PLANS = [
  {
    id: "free",
    name: "Studio",
    tagline: "Start creating",
    price: "Free",
    period: "",
    desc: "Download and run AlterGui in Studio — five builds every 12 hours.",
    cta: "Download",
    href: "#install",
    hidden: true,
    features: ["5 builds every 12 hours", "All genre presets", "AlterGui Cloud starter key"],
  },
  {
    id: "pro",
    name: "Pro",
    tagline: "Cloud-powered building",
    price: "$14",
    period: "/ month",
    desc: "AlterGui Cloud, session memory, and resume — the full creative loop.",
    cta: "Get Pro",
    href: "#pricing",
    highlight: true,
    badge: "Recommended",
    features: [
      "25 builds every 12 hours",
      "$10 AlterGui Cloud credit / cycle",
      "Session memory & resume",
      "All model tiers",
    ],
  },
  {
    id: "pro-plus",
    name: "Pro+",
    tagline: "For daily creators",
    price: "$30",
    period: "/ month",
    desc: "Everything in Pro with expanded Cloud for back-to-back sessions.",
    cta: "Get Pro+",
    href: "#pricing",
    features: [
      "50 builds every 12 hours",
      "$25 AlterGui Cloud credit / cycle",
      "Everything in Pro",
      "Priority throughput",
    ],
  },
];

export const HERO_TAGS = [
  "Obby worlds",
  "Tycoon plots",
  "FPS arenas",
  "Horror halls",
  "RPG villages",
];

export const VALUE_PROPS = [
  {
    icon: "studio",
    title: "Right inside Studio",
    desc: "No tab switching — the agent lives in your docked panel.",
  },
  {
    icon: "undo",
    title: "Nothing is permanent",
    desc: "Every change is a Studio edit. Undo anytime.",
  },
  {
    icon: "cloud",
    title: "AlterGui Cloud",
    desc: "Models run through Cloud on Pro — just describe and go.",
  },
  {
    icon: "genres",
    title: "World templates",
    desc: "Obby, tycoon, FPS — pick a vibe and start.",
  },
];

export const GENRES = [
  {
    id: "obby",
    label: "Obby",
    description: "Multi-stage courses with checkpoints, kill floors, moving hazards, and finish pads.",
    highlights: ["Stage layout", "Checkpoints", "Kill floor", "Finish trophy"],
    prompt: "A 12-stage neon obby with checkpoint platforms every 8 studs, lava kill floor at Y=0, and a gold trophy finish.",
  },
  {
    id: "tycoon",
    label: "Tycoon",
    description: "Claimable plots, droppers, conveyors, cash collectors, and upgrade shops.",
    highlights: ["Claim plots", "Droppers & belts", "Cash collector", "Upgrade shop"],
    prompt: "A pizza tycoon with 4 purchasable droppers, conveyor belts, cash collection pad, and upgrade shop UI.",
  },
  {
    id: "simulator",
    label: "Simulator",
    description: "Coin zones, rebirth pads, leaderstats, and hatch-style progression UI.",
    highlights: ["Coin zones", "Rebirth pad", "Leaderstats", "Hatch UI"],
    prompt: "A pet coin simulator with 3 coin zones, a rebirth pad, leaderstats for Coins and Rebirths, and a hatch button UI.",
  },
  {
    id: "fps",
    label: "FPS",
    description: "Team arenas, round timers, weapons, and kill tracking.",
    highlights: ["Team spawns", "Round timer", "Weapons", "Scoreboard"],
    prompt: "Team deathmatch arena with cover walls, red/blue spawns, 60-second rounds, and hitscan gun logic with ammo UI.",
  },
  {
    id: "horror",
    label: "Horror",
    description: "Dark corridors, stalker NPCs, proximity doors, and atmosphere.",
    highlights: ["Dark corridors", "Stalker AI", "Locked doors", "Fog & mood"],
    prompt: "Dark hallway horror escape with flickering lights, locked doors requiring keys, and a stalker NPC that chases on proximity.",
  },
  {
    id: "rpg",
    label: "RPG",
    description: "Quest givers, enemy spawns, weapon pickups, and XP progression.",
    highlights: ["Quest NPC", "Enemies", "Weapon pickup", "XP & levels"],
    prompt: "Small RPG village with quest giver NPC, sword tool pickup, 3 enemy spawns, and XP/Level leaderstats.",
  },
];

export const TOOL_CATEGORIES = [
  {
    id: "build",
    label: "Build",
    count: 38,
    description: "Parts, scaffolds, props, terrain, and world geometry.",
    samples: ["create_part", "bulk_create_parts", "scaffold_game_structure"],
  },
  {
    id: "script",
    label: "Script",
    count: 22,
    description: "Luau modules, remotes, patches, and game systems.",
    samples: ["create_script", "patch_script", "scaffold_shop_system"],
  },
  {
    id: "ui",
    label: "UI",
    count: 12,
    description: "HUDs, shops, menus, and styled ScreenGui layouts.",
    samples: ["create_hud", "create_shop_ui", "create_gui_layout"],
  },
  {
    id: "world",
    label: "World",
    count: 18,
    description: "Lighting, particles, sound, atmosphere, and effects.",
    samples: ["create_light", "create_particle_preset", "create_atmosphere"],
  },
];

export const BUILD_EXAMPLES = [
  {
    title: "Expand an existing obby",
    spec: "Add 5 harder neon stages after Stage_08, widen gaps to 10 studs, add moving platforms on stages 10–12.",
    outcome: "bulk_create_parts · scaffold_moving_platform · patch_script",
  },
  {
    title: "Polish a tycoon MVP",
    spec: "Style the cash HUD, add particle sparkles on the collector pad, and patch the shop UI with rounded corners.",
    outcome: "create_hud · create_particle_preset · apply_ui_style",
  },
  {
    title: "Horror corridor pass",
    spec: "Extend the hallway 40 studs, add flickering PointLights, fog atmosphere, and ambient wind sound.",
    outcome: "bulk_create_parts · create_light · create_atmosphere · create_sound",
  },
  {
    title: "FPS arena iteration",
    spec: "Add 6 cover walls in the center, rebalance red/blue spawn points, and patch round timer to 90 seconds.",
    outcome: "bulk_create_parts · create_spawn_points · patch_script",
  },
];

export const FAQ_ITEMS = [
  {
    q: "Does AlterGui run in published games?",
    a: "No — it's a Studio plugin. It writes into your open place while you edit. Publish when you're ready, like any other project.",
  },
  {
    q: "Can I undo what it creates?",
    a: "Yes. Every change is a normal Studio edit. Ctrl+Z works across the whole run.",
  },
  {
    q: "Which models work best?",
    a: "Speck and Micro are fastest. Medium is the default for most worlds. Heavy and Large for complex builds. Vast for maximum depth.",
  },
  {
    q: "Do I need an API key?",
    a: "No. AlterGui Cloud runs the models — activate your license key in Settings and pick a tier.",
  },
  {
    q: "How does licensing work?",
    a: "Enter your key after checkout (or use the free starter key). Pro unlocks more Cloud credit, resume, and session memory.",
  },
  {
    q: "What are the Studio requirements?",
    a: "HTTP enabled on the place and network access from Studio. Install via install.sh into your Plugins folder.",
  },
];

export const BILLING_FAQ = [
  {
    q: "What's the difference between Pro and Pro+?",
    a: "Pro is $14/mo with AlterGui Cloud included. Pro+ is $30/mo with expanded Cloud headroom. Both include session resume and memory.",
  },
  {
    q: "What counts as a build?",
    a: MESSAGE_EXPLAINER,
  },
  {
    q: "What about overage?",
    a: CLOUD_API.overageExplainer,
  },
];

export const BENTO_CARDS = [
  {
    title: "Everything at once",
    description: "Geometry, terrain, scripts, UI, particles, and props — orchestrated in one run.",
  },
  {
    title: "Genre presets",
    description: "Obby, tycoon, simulator, FPS, horror, RPG — seeded specs that know where to start.",
  },
  {
    title: "Scripts & UI",
    description: "Patch scripts, create HUDs, shops, and menus directly in the place.",
  },
  {
    title: "Full undo support",
    description: "Every change is a normal Studio edit. Ctrl+Z works across the whole build run.",
  },
  {
    title: "Reads before it writes",
    description: "AlterGui inspects your open place first so new work lands in the right folders.",
  },
  {
    title: "AlterGui Cloud",
    description: "Hosted models on Pro — describe your world and let Cloud handle the rest.",
    pro: true,
  },
  {
    title: "Session resume",
    description: "Close Studio today, open tomorrow — pick up mid-world.",
    pro: true,
  },
];

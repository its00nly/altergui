import { GENRES, BUILD_EXAMPLES } from "../siteConfig";
import { DOCS_TOOLS } from "./docsTools";

const CATEGORIES = [...new Set(DOCS_TOOLS.map((t) => t.category))].sort();

const SCAFFOLD_RELATED = {
  scaffold_obby_system: ["bulk_create_parts", "create_platform_grid", "create_hud", "scaffold_moving_platform"],
  scaffold_tycoon_plot: ["scaffold_shop_system", "create_shop_ui", "bulk_create_parts"],
  scaffold_simulator_economy: ["create_gui_layout", "create_module_from_template", "create_hud"],
  scaffold_fps_match: ["create_weapon_tool", "create_spawn_points", "create_team"],
  scaffold_horror_system: ["create_atmosphere", "create_light", "scaffold_npc_chase"],
  scaffold_rpg_system: ["create_npc", "create_weapon_tool", "scaffold_data_save"],
  scaffold_game_structure: ["create_folder", "create_game_root", "scaffold_shop_system"],
  scaffold_shop_system: ["create_shop_ui", "create_remote", "create_module_from_template"],
  scaffold_data_save: ["create_module_from_template", "create_script"],
  scaffold_npc_chase: ["create_npc", "patch_script"],
  scaffold_moving_platform: ["bulk_create_parts", "patch_script"],
  scaffold_visual_polish: ["create_particle_preset", "create_atmosphere", "set_lighting"],
};

const GENRE_SCAFFOLDS = {
  obby: "scaffold_obby_system",
  tycoon: "scaffold_tycoon_plot",
  simulator: "scaffold_simulator_economy",
  fps: "scaffold_fps_match",
  horror: "scaffold_horror_system",
  rpg: "scaffold_rpg_system",
};

function genreTools(g) {
  const primary = GENRE_SCAFFOLDS[g.id] ?? "scaffold_game_structure";
  const related = SCAFFOLD_RELATED[primary] ?? ["bulk_create_parts", "create_hud", "finish_build"];
  return [primary, ...related.filter((t) => t !== primary)].slice(0, 6);
}

function genrePage(g) {
  const tools = genreTools(g);
  const primary = tools[0];
  return {
    title: `${g.label} worlds`,
    description: g.description,
    sections: [
      { type: "lead", text: g.description },
      { type: "h2", id: "scaffold", text: "Primary scaffold" },
      { type: "p", text: `Most ${g.label.toLowerCase()} builds start with ${primary} — it lays down folders, scripts, and core systems before geometry.` },
      { type: "h2", id: "tools", text: "Typical tool chain" },
      { type: "list", items: tools },
      { type: "h2", id: "starter-spec", text: "Starter spec" },
      { type: "code", lang: "text", text: g.prompt },
      { type: "h2", id: "tips", text: "Tips" },
      { type: "list", items: [
        "Run one genre scaffold first, then iterate with follow-up specs",
        "Reference existing instance names when expanding a place",
        "Use start_playtest after finish_build to catch script errors",
      ]},
      { type: "callout", variant: "tip", title: "Next", text: `See the full tool list in the ${g.label} category tools or browse scaffolds for ${primary}.` },
    ],
  };
}

function categoryPage(cat) {
  const tools = DOCS_TOOLS.filter((t) => t.category === cat);
  const samples = tools.slice(0, 8).map((t) => t.name);
  return {
    title: `${cat} tools`,
    description: `${tools.length} tools in the ${cat} category.`,
    toolCategory: cat,
    sections: [
      { type: "lead", text: `The agent calls ${cat.toLowerCase()} tools when your spec needs ${cat === "Read" ? "place inspection before editing" : cat === "Scaffolds" ? "full game system backends" : cat === "Control" ? "playtest and build lifecycle" : `${cat.toLowerCase()} work in Studio`}.` },
      { type: "h2", id: "count", text: `${tools.length} tools` },
      { type: "p", text: `Browse the full list below or open the tool library filtered to ${cat}.` },
      { type: "h2", id: "common", text: "Commonly used" },
      { type: "list", items: samples },
    ],
  };
}

function scaffoldPage(tool) {
  const related = SCAFFOLD_RELATED[tool.name] ?? ["bulk_create_parts", "create_hud", "finish_build"];
  return {
    title: tool.name,
    description: tool.description,
    sections: [
      { type: "lead", text: tool.description },
      { type: "h2", id: "when", text: "When to use" },
      { type: "p", text: `Call ${tool.name} early in a greenfield build — before bulk geometry — so folders and backend scripts exist for later tools to target.` },
      { type: "h2", id: "related", text: "Often paired with" },
      { type: "list", items: related },
      { type: "callout", variant: "info", title: "Reference", text: "Full parameter schemas live in the plugin ToolDefinitions source. This guide covers intent and workflow." },
    ],
  };
}

export function buildGeneratedPages() {
  const pages = {};

  for (const g of GENRES) {
    pages[`genre-${g.id}`] = genrePage(g);
  }

  for (const cat of CATEGORIES) {
    pages[`cat-${cat.toLowerCase()}`] = categoryPage(cat);
  }

  for (const tool of DOCS_TOOLS.filter((t) => t.name.startsWith("scaffold_"))) {
    pages[`scaffold-${tool.name.replace(/^scaffold_/, "")}`] = scaffoldPage(tool);
  }

  pages.cookbook = {
    title: "Spec cookbook",
    description: "Copy-paste specs that work — iterate from these.",
    sections: [
      { type: "lead", text: "Real specs from production-style builds. Tweak and re-run." },
      ...BUILD_EXAMPLES.flatMap((ex) => [
        { type: "h2", id: ex.title.toLowerCase().replace(/\s+/g, "-"), text: ex.title },
        { type: "code", lang: "text", text: ex.spec },
        { type: "p", text: `Typical tools: ${ex.outcome}` },
      ]),
      { type: "h2", id: "more", text: "More ideas" },
      { type: "list", items: [
        "Neon obby with moving platforms and rainbow checkpoints",
        "Pizza tycoon with 4 droppers and upgrade conveyor",
        "Horror hallway with flickering lights and locked doors",
        "Team deathmatch with 90-second rounds and cover walls",
        "Pet simulator with 3 coin zones and rebirth pad",
        "RPG village with quest NPC and sword pickup",
      ]},
    ],
  };

  return pages;
}

export function buildGeneratedNav() {
  return [
    {
      title: "Genre worlds",
      items: GENRES.map((g) => ({
        slug: `genre-${g.id}`,
        title: g.label,
        description: g.description.slice(0, 60) + "…",
      })),
    },
    {
      title: "Scaffolds",
      items: DOCS_TOOLS.filter((t) => t.name.startsWith("scaffold_")).map((t) => ({
        slug: `scaffold-${t.name.replace(/^scaffold_/, "")}`,
        title: t.name.replace(/^scaffold_/, "").replace(/_/g, " "),
        description: t.description.slice(0, 55) + "…",
      })),
    },
    {
      title: "Tool categories",
      items: CATEGORIES.map((cat) => ({
        slug: `cat-${cat.toLowerCase()}`,
        title: cat,
        description: `${DOCS_TOOLS.filter((t) => t.category === cat).length} tools`,
      })),
    },
  ];
}

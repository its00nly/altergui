#!/usr/bin/env node
/** Regenerate web/src/docs/docsTools.js from Lua tool definitions */
const fs = require("fs");
const path = require("path");

const root = path.join(__dirname, "..");
const files = [
  "src/Modules/ToolDefinitions.lua",
  "src/Modules/ToolDefinitionsSystems.lua",
  "src/Modules/ToolDefinitionsCreative.lua",
];
const tools = [];

for (const f of files) {
  const s = fs.readFileSync(path.join(root, f), "utf8");
  const re = /name = "([^"]+)",\s*\n\s*description = "([^"]+)"/g;
  let m;
  while ((m = re.exec(s))) tools.push({ name: m[1], description: m[2] });
}

function cat(name) {
  if (name.startsWith("scaffold_")) return "Scaffolds";
  if (["search_tree", "inspect_instance", "list_children", "read_script", "get_console_output", "script_grep", "get_selection", "set_selection", "get_attributes"].includes(name)) return "Read";
  if (["create_script", "edit_script", "patch_script", "create_remote", "execute_luau", "create_module_from_template", "create_leaderstats", "create_bindable"].includes(name)) return "Script";
  if (/ui|hud|shop|menu|gui|widget|progress_bar|apply_ui|billboard|surface_gui/.test(name)) return "UI";
  if (/light|particle|sound|atmosphere|terrain|lighting|fog|sky|effect|vfx|decal/.test(name)) return "World";
  if (/npc|team|weapon|spawn|round|match|data_save|shop_system|obby|tycoon|simulator|fps|horror|rpg/.test(name)) return "Systems";
  return "Build";
}

const out = tools.map((t) => ({ name: t.name, description: t.description, category: cat(t.name) }));
const js = `/** Auto-generated from Lua tool definitions — run: node scripts/generate-docs-tools.js */\nexport const DOCS_TOOLS = ${JSON.stringify(out, null, 2)};\n`;
fs.writeFileSync(path.join(root, "web/src/docs/docsTools.js"), js);
console.log(`Generated ${out.length} tools → web/src/docs/docsTools.js`);

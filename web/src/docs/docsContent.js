import { DOCS_PAGES_EXTRA, DOCS_NAV_EXTRA } from "./docsPagesExtra";
import { buildGeneratedPages, buildGeneratedNav } from "./docsPagesGenerated";
import { buildSearchIndex } from "./docsUtils";

const BASE_NAV = [
  {
    title: "Start",
    items: [
      { slug: "", title: "Overview", description: "What AlterGui is and how it works" },
      { slug: "quickstart", title: "Quickstart", description: "First world in under 5 minutes" },
      { slug: "install", title: "Install", description: "Studio setup & requirements" },
    ],
  },
  {
    title: "Using AlterGui",
    items: [
      { slug: "compose", title: "Compose tab", description: "Writing specs & genre presets" },
      { slug: "agent-loop", title: "The agent loop", description: "How a build run works" },
      { slug: "settings", title: "Settings", description: "Models, Cloud, licensing" },
      { slug: "context", title: "Context & memory", description: "Token budgets & compression" },
    ],
  },
  {
    title: "Reference",
    items: [
      { slug: "tools", title: "Tool library", description: "All 92 agent tools", route: "tools" },
      { slug: "genres", title: "Genre presets", description: "Overview table" },
      { slug: "licensing", title: "Licensing", description: "Pro, Pro+, AlterGui Cloud" },
      { slug: "troubleshooting", title: "Troubleshooting", description: "Common fixes" },
    ],
  },
];

export const DOCS_NAV = [
  ...BASE_NAV,
  ...DOCS_NAV_EXTRA,
  ...buildGeneratedNav(),
];

const BASE_PAGES = {
  "": {
    title: "Overview",
    description: "AlterGui is a Roblox Studio plugin that turns natural-language specs into live place content.",
    sections: [
      { type: "lead", text: "Describe a world in the Compose tab. AlterGui reads your open place and writes parts, scripts, and UI — every change is a normal Studio edit you can undo." },
      { type: "h2", id: "architecture", text: "Architecture" },
      { type: "p", text: "AlterGui docks as a Studio widget with three tabs: Compose (write specs), Activity (watch the world come together), and Settings (models, Cloud, license). Each build is one agent loop — you describe, AlterGui assembles." },
      { type: "grid", items: [
        { title: "Studio-native", body: "Writes directly into Workspace, ServerScriptService, StarterGui — not a separate runtime." },
        { title: "Full undo", body: "Every change uses Studio's change history. Ctrl+Z works across the entire run." },
        { title: "Genre seeds", body: "Six presets seed specs and tool playbooks for obby, tycoon, FPS, horror, RPG, and simulator." },
        { title: "AlterGui Cloud", body: "Pro and Pro+ include hosted models — no API key required." },
      ]},
      { type: "h2", id: "flow", text: "Build flow" },
      { type: "steps", items: [
        { title: "Open a place", body: "Any .rbxl — greenfield or existing. Enable HTTP on the place for API calls." },
        { title: "Write a spec", body: "Plain language in Compose, or pick a genre preset to seed the prompt." },
        { title: "Run", body: "AlterGui inspects the tree and streams progress in the Activity tab." },
        { title: "Review", body: "Playtest, undo, tweak the spec, run again. Pro saves session state between days." },
      ]},
      { type: "callout", variant: "tip", title: "Get lost", text: "Open Explore all pages in the sidebar — 60+ guides, scaffolds, genre worlds, and tool categories." },
    ],
  },
  quickstart: {
    title: "Quickstart",
    description: "Go from zero to a playable obby scaffold in Studio.",
    sections: [
      { type: "lead", text: "Five minutes. One spec. A place full of geometry and scripts." },
      { type: "h2", id: "install", text: "1. Install" },
      { type: "code", lang: "bash", text: "git clone <repo-url>\ncd altergui\n./install.sh" },
      { type: "p", text: "Restart Roblox Studio. Open Plugins → AlterGui." },
      { type: "h2", id: "spec", text: "2. Write a spec" },
      { type: "p", text: "Open Compose. Pick the Obby preset or paste:" },
      { type: "code", lang: "text", text: "A 12-stage neon obby with checkpoint pads every 8 studs,\nlava kill floor at Y=0, and a gold trophy finish." },
      { type: "h2", id: "run", text: "3. Run the build" },
      { type: "p", text: "Hit send. Watch the Log tab — you'll see scaffold_obby_system, bulk_create_parts, create_hud, and finish_build." },
      { type: "h2", id: "review", text: "4. Review in Explorer" },
      { type: "p", text: "Workspace fills with stages, ServerScriptService gets ObbyManager, StarterGui gets a stage counter. Press Play to test." },
      { type: "callout", variant: "warn", title: "HTTP required", text: "Enable Allow HTTP Requests in Game Settings → Security, or API calls will fail silently." },
    ],
  },
  install: {
    title: "Install",
    description: "Get AlterGui running in Roblox Studio.",
    sections: [
      { type: "h2", id: "requirements", text: "Requirements" },
      { type: "list", items: [
        "Roblox Studio (latest)",
        "Network access from Studio",
        "HTTP enabled on the place (Game Settings → Security)",
        "OpenAI or Anthropic API key — or AlterGui Cloud on Pro",
      ]},
      { type: "h2", id: "steps", text: "Installation" },
      { type: "steps", items: [
        { title: "Clone the repo", body: "git clone and cd into altergui." },
        { title: "Run install.sh", body: "Copies the plugin to your local Roblox Plugins folder." },
        { title: "Restart Studio", body: "Required for the toolbar to pick up the new plugin." },
        { title: "Open AlterGui", body: "Plugins toolbar → AlterGui. Dock the widget where you like." },
      ]},
      { type: "code", lang: "bash", text: "git clone <repo-url>\ncd altergui\n./install.sh" },
      { type: "h2", id: "verify", text: "Verify" },
      { type: "p", text: "You should see the AlterGui panel with Compose, Log, and Settings tabs. In Settings, connect Cloud or paste your API key." },
    ],
  },
  compose: {
    title: "Compose tab",
    description: "Where you describe the world.",
    sections: [
      { type: "lead", text: "The Compose tab is your spec editor. Write what you want — AlterGui handles how." },
      { type: "h2", id: "specs", text: "Writing good specs" },
      { type: "list", items: [
        "Be specific about scale: stage count, stud sizes, colors",
        "Name systems: checkpoint pads, kill floor, shop UI",
        "Reference existing instances when iterating: \"after Stage_08\"",
        "One cohesive goal per build — split big projects across runs",
      ]},
      { type: "h2", id: "presets", text: "Genre presets" },
      { type: "p", text: "Six presets seed both the prompt and a tool playbook. See Genre worlds in the sidebar for deep dives." },
      { type: "callout", variant: "tip", title: "Iterate", text: "Follow-up specs work on existing places: \"Add 5 harder stages after Stage_08\" or \"Style the cash HUD with rounded corners.\"" },
    ],
  },
  "agent-loop": {
    title: "The agent loop",
    description: "What happens when you press send.",
    sections: [
      { type: "lead", text: "One message = one build. AlterGui runs until finish_build or the iteration limit." },
      { type: "h2", id: "phases", text: "Phases" },
      { type: "steps", items: [
        { title: "Context assembly", body: "AlterGui reads your place tree, selection, and prior session memory (Pro)." },
        { title: "Tool selection", body: "The model picks from 92 tools based on your spec and current state." },
        { title: "Execution", body: "Each tool writes to Studio — parts, scripts, UI, particles." },
        { title: "Compression", body: "Tool results are summarized per your memory mode to stay within token budget." },
        { title: "Finish", body: "finish_build ends the loop. Optional: start_playtest → get_console_output for errors." },
      ]},
      { type: "h2", id: "log", text: "Reading the Log tab" },
      { type: "p", text: "Each line is tool_name · detail. Errors surface in red. Progress bar shows loop completion." },
      { type: "callout", variant: "info", title: "Undo", text: "The entire run is undoable. Ctrl+Z steps back through every tool call." },
    ],
  },
  settings: {
    title: "Settings",
    description: "Models, providers, Cloud, and licensing.",
    sections: [
      { type: "h2", id: "provider", text: "Provider & model" },
      { type: "p", text: "Choose OpenAI or Anthropic. Pick Low / Medium / High tier presets, or Custom to paste any model ID your provider supports." },
      { type: "h2", id: "cloud", text: "AlterGui Cloud" },
      { type: "p", text: "Pro and Pro+ include hosted model access — no key required. Enter your license key after checkout." },
      { type: "h2", id: "license", text: "License key" },
      { type: "p", text: "Paste your key from checkout. Pro unlocks Cloud, session resume, and saved build memory." },
      { type: "callout", variant: "tip", title: "BYOK", text: "You can still use your own OpenAI or Anthropic key on any plan via Settings." },
    ],
  },
  context: {
    title: "Context & memory",
    description: "Token budgets and tool-result compression.",
    sections: [
      { type: "h2", id: "budget", text: "Context budget" },
      { type: "grid", items: [
        { title: "Compact · 60k", body: "Smaller places, simple specs" },
        { title: "Standard · 90k", body: "Default — most builds" },
        { title: "Large · 128k", body: "Complex multi-system scaffolds" },
      ]},
      { type: "h2", id: "compression", text: "Tool memory" },
      { type: "p", text: "Controls how aggressively tool results are summarized between turns:" },
      { type: "list", items: [
        "Save tokens — shorter summaries, fewer script lines",
        "Balanced — default",
        "Keep detail — full tool output preserved longer",
      ]},
      { type: "callout", variant: "tip", title: "When to use Large", text: "Multi-system builds (tycoon + shop + save data) benefit from 128k and Balanced or Keep detail." },
    ],
  },
  genres: {
    title: "Genre presets",
    description: "Seeded specs and tool playbooks.",
    sections: [
      { type: "p", text: "Each preset loads a starter spec and biases the agent toward genre-specific scaffolds. See Genre worlds in the sidebar for full guides." },
      { type: "table", headers: ["Preset", "Scaffold", "Guide"], rows: [
        ["Obby", "scaffold_obby_system", "genre-obby"],
        ["Tycoon", "scaffold_tycoon_plot", "genre-tycoon"],
        ["Simulator", "scaffold_simulator_economy", "genre-simulator"],
        ["FPS", "scaffold_fps_match", "genre-fps"],
        ["Horror", "scaffold_horror_system", "genre-horror"],
        ["RPG", "scaffold_rpg_system", "genre-rpg"],
      ]},
    ],
  },
  licensing: {
    title: "Licensing",
    description: "Plans, Cloud, and keys.",
    sections: [
      { type: "h2", id: "plans", text: "Plans" },
      { type: "grid", items: [
        { title: "Studio", body: "Download and build with your own API key." },
        { title: "Pro · $14/mo", body: "AlterGui Cloud, session resume, session memory." },
        { title: "Pro+ · $30/mo", body: "Expanded Cloud for daily building." },
      ]},
      { type: "h2", id: "activate", text: "Activate" },
      { type: "p", text: "After checkout, paste your license key in Settings. The panel shows your plan tier." },
    ],
  },
  troubleshooting: {
    title: "Troubleshooting",
    description: "Common issues and fixes.",
    sections: [
      { type: "h2", id: "http", text: "API calls fail" },
      { type: "p", text: "Enable Allow HTTP Requests in Game Settings → Security. See HTTP setup guide." },
      { type: "h2", id: "plugin", text: "Plugin not showing" },
      { type: "p", text: "Re-run install.sh and restart Studio. Check Plugins folder path matches your OS." },
      { type: "h2", id: "empty", text: "Build produces nothing" },
      { type: "list", items: [
        "Check Log tab for errors",
        "Verify API key or Cloud license",
        "Try a simpler spec first",
        "Ensure the place is saved",
      ]},
      { type: "h2", id: "undo", text: "Undo a bad build" },
      { type: "p", text: "Ctrl+Z reverts tool calls in reverse order. See Error recovery for more." },
    ],
  },
};

export const DOCS_PAGES = {
  ...BASE_PAGES,
  ...DOCS_PAGES_EXTRA,
  ...buildGeneratedPages(),
};

export function getDocsSearchIndex() {
  return buildSearchIndex(DOCS_NAV, DOCS_PAGES);
}

export { countPages, flattenNav, getAdjacentPages } from "./docsUtils";

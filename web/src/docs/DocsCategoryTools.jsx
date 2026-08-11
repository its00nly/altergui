import { Link } from "react-router-dom";
import { DOCS_TOOLS } from "./docsTools";

export default function DocsCategoryTools({ category }) {
  const tools = DOCS_TOOLS.filter((t) => t.category === category);

  async function copy(name) {
    try {
      await navigator.clipboard.writeText(name);
    } catch { /* ignore */ }
  }

  return (
    <div className="mt-10 border-t border-border pt-10">
      <div className="mb-4 flex items-center justify-between gap-4">
        <h2 className="text-lg font-semibold text-ink">All {category} tools</h2>
        <Link
          to={`/docs/tools?cat=${encodeURIComponent(category)}`}
          className="text-xs font-medium text-accent hover:underline"
        >
          Open in library →
        </Link>
      </div>
      <div className="grid gap-2 sm:grid-cols-2">
        {tools.map((tool) => (
          <div
            key={tool.name}
            className="group rounded-lg border border-border bg-surface/50 p-3 transition hover:border-border-strong"
          >
            <div className="flex items-start justify-between gap-2">
              <code className="font-mono text-xs text-accent">{tool.name}</code>
              <button
                type="button"
                onClick={() => copy(tool.name)}
                className="shrink-0 font-mono text-[10px] text-faint opacity-0 group-hover:opacity-100"
              >
                copy
              </button>
            </div>
            <p className="mt-1 text-xs leading-relaxed text-muted-fg">{tool.description}</p>
          </div>
        ))}
      </div>
    </div>
  );
}

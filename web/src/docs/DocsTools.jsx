import { useEffect, useMemo, useState } from "react";
import { Link, useSearchParams } from "react-router-dom";
import { DOCS_TOOLS } from "./docsTools";
import { cn } from "../lib/utils";

const CATEGORIES = [...new Set(DOCS_TOOLS.map((t) => t.category))].sort();

export default function DocsTools() {
  const [searchParams] = useSearchParams();
  const [query, setQuery] = useState("");
  const [cat, setCat] = useState("All");

  useEffect(() => {
    setQuery(searchParams.get("q") || "");
    setCat(searchParams.get("cat") || "All");
  }, [searchParams]);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    return DOCS_TOOLS.filter((t) => {
      if (cat !== "All" && t.category !== cat) return false;
      if (!q) return true;
      return t.name.includes(q) || t.description.toLowerCase().includes(q);
    });
  }, [query, cat]);

  async function copyName(name) {
    try {
      await navigator.clipboard.writeText(name);
    } catch { /* ignore */ }
  }

  return (
    <div className="mx-auto max-w-5xl">
      <p className="text-xs font-semibold uppercase tracking-wider text-accent">Reference</p>
      <h1 className="display-title mt-2 text-3xl md:text-4xl">Tool library</h1>
      <p className="prose-muted mt-3">
        {DOCS_TOOLS.length} tools the agent can call during a build — synced from the plugin source.
      </p>

      <div className="mt-8 flex flex-col gap-4 sm:flex-row sm:items-center">
        <input
          type="search"
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="Filter tools…"
          className="min-h-11 flex-1 rounded-xl border border-border bg-surface px-4 text-sm text-ink outline-none placeholder:text-faint focus:border-accent/40"
        />
        <p className="shrink-0 font-mono text-xs text-faint">{filtered.length} shown</p>
      </div>

      <div className="mt-4 flex flex-wrap gap-2">
        {["All", ...CATEGORIES].map((c) => (
          <button
            key={c}
            type="button"
            onClick={() => setCat(c)}
            className={cn(
              "rounded-full border px-3 py-1.5 text-xs font-medium transition",
              cat === c
                ? "border-accent/40 bg-accent-soft text-ink"
                : "border-border text-muted-fg hover:border-border-strong"
            )}
          >
            {c}
          </button>
        ))}
      </div>

      <div className="mt-8 grid gap-3 sm:grid-cols-2">
        {filtered.map((tool) => (
          <article
            key={tool.name}
            className="group rounded-xl border border-border bg-surface/80 p-4 transition hover:border-accent/25 hover:shadow-md"
          >
            <div className="flex items-start justify-between gap-2">
              <code className="font-mono text-sm font-medium text-accent">{tool.name}</code>
              <button
                type="button"
                onClick={() => copyName(tool.name)}
                className="shrink-0 rounded-md px-2 py-0.5 font-mono text-[10px] text-faint opacity-0 transition hover:bg-surface-2 hover:text-ink group-hover:opacity-100"
              >
                copy
              </button>
            </div>
            <span className="mt-1 inline-block rounded-md bg-surface-2 px-1.5 py-0.5 font-mono text-[10px] text-faint">
              {tool.category}
            </span>
            <p className="mt-2 text-sm leading-relaxed text-muted-fg">{tool.description}</p>
          </article>
        ))}
      </div>

      {filtered.length === 0 && (
        <p className="mt-12 text-center text-sm text-faint">No tools match your filter.</p>
      )}

      <p className="mt-10 text-center text-xs text-faint">
        <Link to="/docs/agent-loop" className="text-accent hover:underline">How the agent picks tools →</Link>
      </p>
    </div>
  );
}

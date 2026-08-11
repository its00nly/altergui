import { useOutletContext } from "react-router-dom";
import { Link } from "react-router-dom";
import { DOCS_NAV } from "./docsContent";
import { DOCS_TOOLS } from "./docsTools";
import { DocsSearchButton } from "./DocsSearch";

export default function DocsHome() {
  const { openSearch } = useOutletContext();

  return (
    <div className="mx-auto max-w-4xl">
      <div className="relative overflow-hidden rounded-3xl border border-border bg-surface/80 p-8 shadow-xl sm:p-10 md:p-12">
        <div className="pointer-events-none absolute inset-0 bg-gradient-to-br from-accent/15 via-transparent to-accent/5" aria-hidden="true" />
        <div className="relative">
          <p className="text-xs font-semibold uppercase tracking-[0.14em] text-accent">✦ Documentation</p>
          <h1 className="display-title mt-3 text-3xl md:text-5xl">
            Everything about
            <span className="block gradient-text shimmer-text">AlterGui.</span>
          </h1>
          <p className="prose-muted mt-4 max-w-xl">
            Install guides, agent internals, context settings, and a searchable reference for all {DOCS_TOOLS.length} tools.
          </p>
          <div className="mt-6 max-w-md">
            <DocsSearchButton onClick={openSearch} />
          </div>
          <div className="mt-8 flex flex-wrap gap-6 text-sm">
            <div>
              <p className="text-2xl font-semibold tabular-nums text-ink">{DOCS_TOOLS.length}</p>
              <p className="text-xs text-faint">tools documented</p>
            </div>
            <div>
              <p className="text-2xl font-semibold tabular-nums text-ink">6</p>
              <p className="text-xs text-faint">genre presets</p>
            </div>
            <div>
              <p className="text-2xl font-semibold tabular-nums text-ink">3</p>
              <p className="text-xs text-faint">panel tabs</p>
            </div>
          </div>
        </div>
      </div>

      <div className="mt-10 grid gap-4 sm:grid-cols-2">
        {DOCS_NAV.flatMap((g) => g.items).slice(0, 6).map((item) => (
          <Link
            key={item.slug || "overview"}
            to={item.slug ? `/docs/${item.slug}` : "/docs"}
            className="group rounded-2xl border border-border bg-surface/60 p-5 transition hover:border-accent/30 hover:shadow-md"
          >
            <p className="font-semibold text-ink group-hover:text-accent">{item.title}</p>
            <p className="mt-1 text-sm text-muted-fg">{item.description}</p>
          </Link>
        ))}
      </div>

      <div className="mt-10">
        <h2 className="text-lg font-semibold text-ink">Tool categories</h2>
        <div className="mt-4 flex flex-wrap gap-2">
          {[...new Set(DOCS_TOOLS.map((t) => t.category))].sort().map((cat) => (
            <Link
              key={cat}
              to={`/docs/tools?cat=${encodeURIComponent(cat)}`}
              className="rounded-full border border-border bg-surface px-3 py-1.5 text-xs font-medium text-muted-fg transition hover:border-accent/30 hover:text-ink"
            >
              {cat}
            </Link>
          ))}
        </div>
      </div>

      <div className="mt-10 rounded-2xl border border-border bg-surface-2/50 p-6">
        <h2 className="font-semibold text-ink">Popular paths</h2>
        <ul className="mt-3 space-y-2 text-sm">
          <li><Link to="/docs/quickstart" className="text-accent hover:underline">Quickstart → first obby in 5 minutes</Link></li>
          <li><Link to="/docs/tools" className="text-accent hover:underline">Tool library → all {DOCS_TOOLS.length} tools</Link></li>
          <li><Link to="/docs/agent-loop" className="text-accent hover:underline">Agent loop → what happens when you press send</Link></li>
        </ul>
      </div>
    </div>
  );
}

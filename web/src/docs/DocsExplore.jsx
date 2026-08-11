import { Link } from "react-router-dom";
import { DOCS_NAV, DOCS_PAGES, countPages } from "./docsContent";
import { DOCS_TOOLS } from "./docsTools";

export default function DocsExplore() {
  const total = countPages(DOCS_NAV);

  return (
    <div className="mx-auto max-w-5xl">
      <p className="text-xs font-semibold uppercase tracking-wider text-accent">Explore</p>
      <h1 className="display-title mt-2 text-3xl md:text-4xl">All {total} pages</h1>
      <p className="prose-muted mt-3">
        Genre guides, scaffolds, tool categories, workflows — pick a rabbit hole.
        {DOCS_TOOLS.length} tools in the library on top of this.
      </p>

      <div className="mt-10 space-y-10">
        {DOCS_NAV.map((group) => (
          <section key={group.title}>
            <h2 className="mb-4 flex items-center gap-2 text-sm font-semibold uppercase tracking-wider text-faint">
              {group.title}
              <span className="rounded-full bg-surface-2 px-2 py-0.5 font-mono text-[10px] normal-case tracking-normal text-muted-fg">
                {group.items.length}
              </span>
            </h2>
            <div className="grid gap-2 sm:grid-cols-2 lg:grid-cols-3">
              {group.items.map((item) => {
                const href = item.route === "tools"
                  ? "/docs/tools"
                  : item.slug
                    ? `/docs/${item.slug}`
                    : "/docs";
                const page = DOCS_PAGES[item.slug ?? ""];
                return (
                  <Link
                    key={item.slug + item.title}
                    to={href}
                    className="group rounded-xl border border-border bg-surface/60 p-4 transition hover:border-accent/30 hover:bg-surface hover:shadow-sm"
                  >
                    <p className="text-sm font-medium text-ink group-hover:text-accent">{item.title}</p>
                    <p className="mt-1 line-clamp-2 text-xs leading-relaxed text-muted-fg">
                      {item.description || page?.description}
                    </p>
                  </Link>
                );
              })}
            </div>
          </section>
        ))}
      </div>

      <div className="mt-12 rounded-2xl border border-dashed border-border bg-surface-2/40 p-6 text-center">
        <p className="text-sm text-muted-fg">Still browsing?</p>
        <Link to="/docs/tools" className="mt-2 inline-block text-sm font-medium text-accent hover:underline">
          Open the full tool library →
        </Link>
      </div>
    </div>
  );
}

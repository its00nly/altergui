import { useParams, useNavigate } from "react-router-dom";
import { DOCS_PAGES } from "./docsContent";
import { DocRenderer } from "./DocsComponents";

export default function DocsPage() {
  const { slug } = useParams();
  const navigate = useNavigate();
  const page = DOCS_PAGES[slug ?? ""];

  if (!page) {
    return (
      <div className="mx-auto max-w-3xl text-center">
        <h1 className="text-2xl font-semibold text-ink">Page not found</h1>
        <button type="button" onClick={() => navigate("/docs")} className="mt-4 text-accent">
          Back to docs
        </button>
      </div>
    );
  }

  const toc = page.sections.filter((s) => s.type === "h2");

  return (
    <div className="mx-auto flex max-w-6xl gap-10">
      <article className="min-w-0 max-w-3xl flex-1">
        <p className="text-xs font-semibold uppercase tracking-wider text-accent">Docs</p>
        <h1 className="display-title mt-2 text-3xl md:text-4xl">{page.title}</h1>
        {page.description && <p className="prose-muted mt-3">{page.description}</p>}
        <div className="mt-8">
          <DocRenderer sections={page.sections} />
        </div>
      </article>

      {toc.length > 0 && (
        <aside className="hidden w-48 shrink-0 xl:block">
          <p className="sticky top-20 text-xs font-semibold uppercase tracking-wider text-faint">On this page</p>
          <ul className="sticky top-28 mt-3 space-y-2 border-l border-border pl-3 text-sm">
            {toc.map((h) => (
              <li key={h.id}>
                <a href={`#${h.id}`} className="text-muted-fg transition hover:text-accent">
                  {h.text}
                </a>
              </li>
            ))}
          </ul>
        </aside>
      )}
    </div>
  );
}

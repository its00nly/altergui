import { useEffect, useMemo, useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import { DOCS_TOOLS } from "./docsTools";
import { getDocsSearchIndex } from "./docsContent";
import { cn } from "../lib/utils";

export default function DocsSearch({ open, onClose }) {
  const [query, setQuery] = useState("");
  const [active, setActive] = useState(0);
  const navigate = useNavigate();

  const index = useMemo(() => {
    const pages = getDocsSearchIndex();
    const tools = DOCS_TOOLS.map((t) => ({
      type: "tool",
      slug: "tools",
      title: t.name,
      description: t.description,
      category: t.category,
      group: "Tools",
    }));
    return [...pages, ...tools];
  }, []);

  const results = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return index.slice(0, 12);
    return index
      .filter(
        (item) =>
          item.title.toLowerCase().includes(q) ||
          item.description?.toLowerCase().includes(q) ||
          item.group?.toLowerCase().includes(q)
      )
      .slice(0, 16);
  }, [query, index]);

  useEffect(() => {
    if (!open) {
      setQuery("");
      setActive(0);
    }
  }, [open]);

  useEffect(() => {
    if (!open) return;
    function onKey(e) {
      if (e.key === "Escape") onClose();
      if (e.key === "ArrowDown") {
        e.preventDefault();
        setActive((a) => Math.min(a + 1, results.length - 1));
      }
      if (e.key === "ArrowUp") {
        e.preventDefault();
        setActive((a) => Math.max(a - 1, 0));
      }
      if (e.key === "Enter" && results[active]) {
        e.preventDefault();
        go(results[active]);
      }
    }
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [open, results, active, onClose]);

  function go(item) {
    onClose();
    if (item.type === "tool") {
      navigate(`/docs/tools?q=${encodeURIComponent(item.title)}`);
    } else if (item.anchor) {
      navigate(`/docs/${item.slug || ""}#${item.anchor}`);
    } else {
      navigate(item.slug ? `/docs/${item.slug}` : "/docs");
    }
  }

  if (!open) return null;

  return (
    <div className="fixed inset-0 z-[100] flex items-start justify-center p-4 pt-[12vh] sm:pt-[15vh]">
      <div className="absolute inset-0 bg-[var(--overlay)] backdrop-blur-sm" onClick={onClose} aria-hidden="true" />
      <div className="relative w-full max-w-xl overflow-hidden rounded-2xl border border-border bg-surface shadow-2xl">
        <div className="flex items-center gap-3 border-b border-border px-4">
          <svg className="h-4 w-4 shrink-0 text-faint" viewBox="0 0 16 16" fill="none" aria-hidden="true">
            <path d="M7 12A5 5 0 107 2a5 5 0 000 10zM14 14l-3.5-3.5" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" />
          </svg>
          <input
            autoFocus
            value={query}
            onChange={(e) => { setQuery(e.target.value); setActive(0); }}
            placeholder="Search docs & tools…"
            className="min-h-12 flex-1 bg-transparent py-3 text-sm text-ink outline-none placeholder:text-faint"
          />
          <kbd className="hidden rounded-md border border-border bg-surface-2 px-1.5 py-0.5 font-mono text-[10px] text-faint sm:inline">esc</kbd>
        </div>
        <ul className="max-h-[min(420px,50vh)] overflow-y-auto p-2">
          {results.length === 0 ? (
            <li className="px-3 py-8 text-center text-sm text-faint">No results</li>
          ) : (
            results.map((item, i) => (
              <li key={`${item.type}-${item.title}-${i}`}>
                <button
                  type="button"
                  onClick={() => go(item)}
                  className={cn(
                    "flex w-full flex-col rounded-lg px-3 py-2.5 text-left transition",
                    i === active ? "bg-accent-soft" : "hover:bg-surface-2"
                  )}
                >
                  <span className="flex items-center gap-2">
                    <span className="text-sm font-medium text-ink">{item.title}</span>
                    <span className="rounded-md bg-surface-2 px-1.5 py-0.5 font-mono text-[10px] text-faint">
                      {item.type === "tool" ? item.category : item.group}
                    </span>
                  </span>
                  {item.description && (
                    <span className="mt-0.5 line-clamp-1 text-xs text-muted-fg">{item.description}</span>
                  )}
                </button>
              </li>
            ))
          )}
        </ul>
        <div className="border-t border-border px-4 py-2 text-[10px] text-faint">
          ↑↓ navigate · ↵ open · {DOCS_TOOLS.length} tools indexed
        </div>
      </div>
    </div>
  );
}

/** Global ⌘K / Ctrl+K listener */
export function useDocsSearchShortcut(setOpen) {
  useEffect(() => {
    function onKey(e) {
      if ((e.metaKey || e.ctrlKey) && e.key === "k") {
        e.preventDefault();
        setOpen((v) => !v);
      }
    }
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [setOpen]);
}

export function DocsSearchButton({ onClick, className }) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={cn(
        "flex min-h-9 flex-1 items-center gap-2 rounded-lg border border-border bg-surface-2/80 px-3 text-left text-sm text-faint transition hover:border-border-strong hover:text-muted-fg",
        className
      )}
    >
      <svg className="h-3.5 w-3.5 shrink-0" viewBox="0 0 16 16" fill="none" aria-hidden="true">
        <path d="M7 12A5 5 0 107 2a5 5 0 000 10zM14 14l-3.5-3.5" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" />
      </svg>
      <span className="flex-1 truncate">Search docs…</span>
      <kbd className="hidden rounded border border-border bg-surface px-1.5 py-0.5 font-mono text-[10px] sm:inline">⌘K</kbd>
    </button>
  );
}

export function DocsBreadcrumb({ title }) {
  return (
    <nav className="mb-6 flex items-center gap-2 text-xs text-faint">
      <Link to="/docs" className="transition hover:text-ink">Docs</Link>
      {title && (
        <>
          <span>/</span>
          <span className="text-muted-fg">{title}</span>
        </>
      )}
    </nav>
  );
}

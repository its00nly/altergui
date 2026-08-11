import { useState, useCallback } from "react";
import { Link, Outlet, useLocation } from "react-router-dom";
import Logo from "../components/Logo";
import ThemeToggle from "../components/ThemeToggle";
import PageBackground from "../components/PageBackground";
import DocsSearch, { DocsSearchButton, useDocsSearchShortcut } from "./DocsSearch";
import { DOCS_NAV } from "./docsContent";
import { cn } from "../lib/utils";

export default function DocsLayout() {
  const [searchOpen, setSearchOpen] = useState(false);
  const [sidebarOpen, setSidebarOpen] = useState(false);
  const location = useLocation();
  useDocsSearchShortcut(setSearchOpen);

  const currentSlug = location.pathname.replace(/^\/docs\/?/, "").split("#")[0].replace(/\/$/, "");
  const openSearch = useCallback(() => setSearchOpen(true), []);

  function isActive(item) {
    if (item.slug === "") return currentSlug === "" || currentSlug === undefined;
    return currentSlug === item.slug;
  }

  return (
    <>
      <PageBackground />
      <DocsSearch open={searchOpen} onClose={() => setSearchOpen(false)} />

      <div className="relative flex min-h-screen flex-col text-ink">
        <header className="sticky top-0 z-50 border-b border-border bg-canvas/95 shadow-sm supports-[padding:max(0px)]:pt-[env(safe-area-inset-top)]">
          <div className="mx-auto flex h-14 max-w-[1600px] items-center gap-3 px-4 sm:px-6">
            <Link to="/" className="flex shrink-0 items-center gap-2 text-sm font-semibold text-ink">
              <Logo size={22} />
              <span className="hidden sm:inline">AlterGui</span>
            </Link>
            <span className="text-faint/50">/</span>
            <Link to="/docs" className="shrink-0 text-sm font-medium text-muted-fg transition hover:text-ink">
              Docs
            </Link>

            <div className="mx-2 hidden max-w-md flex-1 md:flex">
              <DocsSearchButton onClick={() => setSearchOpen(true)} className="w-full" />
            </div>

            <div className="ml-auto flex items-center gap-2">
              <button
                type="button"
                onClick={() => setSearchOpen(true)}
                className="inline-flex h-9 w-9 items-center justify-center rounded-lg border border-border text-faint md:hidden"
                aria-label="Search"
              >
                <svg className="h-4 w-4" viewBox="0 0 16 16" fill="none"><path d="M7 12A5 5 0 107 2a5 5 0 000 10zM14 14l-3.5-3.5" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" /></svg>
              </button>
              <ThemeToggle />
              <Link
                to="/#install"
                className="hidden rounded-lg bg-accent px-3 py-2 text-xs font-semibold text-accent-fg sm:inline-flex"
              >
                Download
              </Link>
              <button
                type="button"
                onClick={() => setSidebarOpen((v) => !v)}
                className="inline-flex h-9 w-9 items-center justify-center rounded-lg border border-border lg:hidden"
                aria-label="Menu"
              >
                <svg className="h-4 w-4" viewBox="0 0 18 18" fill="none"><path d="M3 5h12M3 9h12M3 13h12" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" /></svg>
              </button>
            </div>
          </div>
        </header>

        <div className="mx-auto flex w-full max-w-[1600px] flex-1">
          <aside
            className={cn(
              "fixed inset-y-0 left-0 z-40 w-72 transform border-r border-border bg-canvas pt-14 transition-transform lg:static lg:translate-x-0 lg:pt-0",
              sidebarOpen ? "translate-x-0" : "-translate-x-full lg:translate-x-0"
            )}
          >
            <nav className="sticky top-14 h-[calc(100vh-3.5rem)] overflow-y-auto p-4 lg:top-0 lg:h-[calc(100vh-3.5rem)]">
              {DOCS_NAV.map((group) => (
                <div key={group.title} className="mb-6">
                  <p className="mb-2 px-2 text-[10px] font-semibold uppercase tracking-wider text-faint">
                    {group.title}
                  </p>
                  <ul className="space-y-0.5">
                    {group.items.map((item) => {
                      const href = item.slug ? `/docs/${item.slug}` : "/docs";
                      const active = isActive(item);
                      return (
                        <li key={item.slug}>
                          <Link
                            to={href}
                            onClick={() => setSidebarOpen(false)}
                            className={cn(
                              "block rounded-lg border-l-2 px-2 py-2 text-sm transition",
                              active
                                ? "border-accent bg-accent-soft font-medium text-ink"
                                : "border-transparent text-muted-fg hover:bg-surface-2 hover:text-ink"
                            )}
                          >
                            {item.title}
                          </Link>
                        </li>
                      );
                    })}
                  </ul>
                </div>
              ))}
            </nav>
          </aside>

          {sidebarOpen && (
            <div className="fixed inset-0 z-30 bg-[var(--overlay)] lg:hidden" onClick={() => setSidebarOpen(false)} aria-hidden="true" />
          )}

          <main className="min-w-0 flex-1 px-4 py-8 sm:px-8 lg:px-10 lg:py-10">
            <Outlet context={{ openSearch }} />
          </main>
        </div>
      </div>
    </>
  );
}

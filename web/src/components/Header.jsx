import { useEffect, useState } from "react";
import { Link } from "react-router-dom";
import Logo from "./Logo";
import ThemeToggle from "./ThemeToggle";
import { PrimaryButton } from "./ui/Button";
import { cn } from "../lib/utils";

const links = [
  { href: "#showcase", label: "Demo" },
  { to: "/docs", label: "Docs" },
  { href: "#genres", label: "Presets" },
  { href: "#capabilities", label: "Features" },
  { href: "#pricing", label: "Pricing" },
  { href: "#faq", label: "FAQ" },
  { href: "#install", label: "Install" },
];

function NavLink({ link, className, onClick }) {
  if (link.to) {
    return (
      <Link to={link.to} className={className} onClick={onClick}>
        {link.label}
      </Link>
    );
  }
  return (
    <a href={link.href} className={className} onClick={onClick}>
      {link.label}
    </a>
  );
}

export default function Header() {
  const [open, setOpen] = useState(false);
  const [scrolled, setScrolled] = useState(false);

  useEffect(() => {
    function onScroll() {
      setScrolled(window.scrollY > 8);
    }
    onScroll();
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  useEffect(() => {
    if (!open) return;

    const scrollY = window.scrollY;
    document.body.style.position = "fixed";
    document.body.style.top = `-${scrollY}px`;
    document.body.style.left = "0";
    document.body.style.right = "0";
    document.body.style.overflow = "hidden";

    function onKeyDown(e) {
      if (e.key === "Escape") setOpen(false);
    }
    window.addEventListener("keydown", onKeyDown);

    return () => {
      document.body.style.position = "";
      document.body.style.top = "";
      document.body.style.left = "";
      document.body.style.right = "";
      document.body.style.overflow = "";
      window.scrollTo(0, scrollY);
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [open]);

  function closeMenu() {
    setOpen(false);
  }

  return (
    <>
      <header
        className={cn(
          "sticky top-0 z-50 border-b transition-[background-color,box-shadow,border-color] duration-200 supports-[padding:max(0px)]:pt-[env(safe-area-inset-top)]",
          scrolled
            ? "border-border bg-canvas/95 shadow-sm"
            : "border-transparent bg-canvas/90"
        )}
      >
        <div className="mx-auto flex h-14 max-w-[1300px] items-center gap-3 px-4 sm:h-[52px] sm:gap-4 sm:px-6">
          <a
            className="flex min-h-11 min-w-0 flex-1 items-center gap-2.5 text-sm font-semibold text-ink sm:flex-none"
            href="#"
            onClick={closeMenu}
          >
            <Logo size={24} />
            AlterGui
          </a>

          <nav className="hidden flex-1 justify-center gap-1 md:flex">
            {links.map((l) => (
              <NavLink
                key={l.to ?? l.href}
                link={l}
                className="rounded-lg px-3 py-2 text-sm text-muted-fg transition hover:bg-surface-2 hover:text-ink"
              />
            ))}
          </nav>

          <div className="flex shrink-0 items-center gap-2">
            <ThemeToggle className="inline-flex sm:hidden" />
            <PrimaryButton
              href="#install"
              className={cn("hidden px-3 py-2 text-xs min-[360px]:inline-flex", open && "min-[360px]:hidden")}
            >
              Download
            </PrimaryButton>
            <button
              type="button"
              aria-expanded={open}
              aria-controls="mobile-nav"
              aria-label={open ? "Close menu" : "Open menu"}
              onClick={() => setOpen((v) => !v)}
              className="inline-flex h-11 w-11 items-center justify-center rounded-lg border border-border-strong bg-surface/50 text-ink md:hidden"
            >
              {open ? (
                <svg width="18" height="18" viewBox="0 0 18 18" fill="none" aria-hidden="true">
                  <path d="M4 4l10 10M14 4L4 14" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" />
                </svg>
              ) : (
                <svg width="18" height="18" viewBox="0 0 18 18" fill="none" aria-hidden="true">
                  <path d="M3 5h12M3 9h12M3 13h12" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" />
                </svg>
              )}
            </button>
          </div>
        </div>
      </header>

      <div
        className={cn(
          "fixed inset-0 z-[60] bg-[var(--overlay)] transition-opacity duration-200 md:hidden",
          open ? "opacity-100" : "pointer-events-none opacity-0"
        )}
        onClick={closeMenu}
        aria-hidden="true"
      />

      <nav
        id="mobile-nav"
        className={cn(
          "fixed inset-y-0 right-0 z-[70] flex w-[min(100vw,20rem)] flex-col border-l border-border bg-canvas shadow-2xl transition-transform duration-200 ease-out md:hidden supports-[padding:max(0px)]:pt-[env(safe-area-inset-top)] supports-[padding:max(0px)]:pb-[env(safe-area-inset-bottom)]",
          open ? "translate-x-0" : "pointer-events-none translate-x-full"
        )}
        aria-hidden={!open}
      >
        <div className="flex h-14 items-center justify-between border-b border-border px-4">
          <span className="text-sm font-medium text-ink">Menu</span>
          <div className="flex items-center gap-1">
            <ThemeToggle />
            <button
              type="button"
              aria-label="Close menu"
              onClick={closeMenu}
              className="inline-flex h-11 w-11 items-center justify-center rounded-lg text-ink"
            >
              <svg width="18" height="18" viewBox="0 0 18 18" fill="none" aria-hidden="true">
                <path d="M4 4l10 10M14 4L4 14" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" />
              </svg>
            </button>
          </div>
        </div>

        <ul className="flex-1 overflow-y-auto px-3 py-3">
          {links.map((l) => (
            <li key={l.to ?? l.href}>
              <NavLink
                link={l}
                onClick={closeMenu}
                className="flex min-h-12 items-center rounded-lg px-3 text-base text-ink active:bg-surface-2"
              />
            </li>
          ))}
        </ul>

        <div className="border-t border-border p-4">
          <PrimaryButton href="#install" className="w-full justify-center" onClick={closeMenu}>
            Download for Studio
          </PrimaryButton>
        </div>
      </nav>
    </>
  );
}

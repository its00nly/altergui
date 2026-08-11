import { PrimaryButton } from "./ui/Button";

const FOOTER_LINKS = {
  Product: [
    { href: "#showcase", label: "Demo" },
    { href: "#genres", label: "Presets" },
    { href: "#capabilities", label: "Features" },
    { href: "#examples", label: "Examples" },
    { href: "#pricing", label: "Pricing" },
    { href: "#install", label: "Install" },
  ],
  Resources: [
    { href: "/docs", label: "Docs" },
    { href: "#context", label: "Settings" },
    { href: "#faq", label: "FAQ" },
    { href: "#pricing", label: "Plans" },
  ],
};

export default function Footer() {
  return (
    <footer className="border-t border-border supports-[padding:max(0px)]:pb-[max(3rem,env(safe-area-inset-bottom))]">
      <div className="footer-pad border-b border-border bg-surface-2/40">
        <div className="mx-auto flex max-w-[1300px] flex-col items-center gap-5 text-center sm:flex-row sm:justify-between sm:text-left">
          <div>
            <p className="text-sm font-semibold text-ink">Ready to build?</p>
            <p className="mt-1 text-sm text-muted-fg">Describe a world. Watch it appear in Studio.</p>
          </div>
          <PrimaryButton href="#install" className="w-full shrink-0 sm:w-auto">
            Download for Studio
          </PrimaryButton>
        </div>
      </div>

      <div className="footer-pad">
        <div className="mx-auto grid max-w-[1300px] gap-10 sm:grid-cols-2 md:grid-cols-[1fr_auto_auto]">
          <div className="sm:col-span-2 md:col-span-1">
            <a className="flex min-h-11 items-center gap-2.5 font-semibold text-ink" href="#">
              <img src="/icon.png" alt="" width={22} height={22} className="rounded-md" />
              AlterGui
            </a>
          <p className="mt-3 max-w-xs text-sm leading-relaxed text-muted-fg">
            Describe worlds in Studio — AlterGui makes them real.
          </p>
          </div>
          {Object.entries(FOOTER_LINKS).map(([title, links]) => (
            <div key={title}>
              <p className="text-xs font-semibold uppercase tracking-wide text-faint">{title}</p>
              <ul className="mt-3 space-y-1">
                {links.map((l) => (
                  <li key={l.href + l.label}>
                    <a
                      href={l.href}
                      className="flex min-h-10 items-center text-sm text-muted-fg transition hover:text-ink"
                    >
                      {l.label}
                    </a>
                  </li>
                ))}
              </ul>
            </div>
          ))}
        </div>
        <div className="mx-auto mt-10 flex max-w-[1300px] flex-col gap-2 text-xs text-faint sm:mt-12 sm:flex-row sm:flex-wrap sm:items-center sm:justify-between sm:gap-4">
          <span>© {new Date().getFullYear()} AlterGui</span>
          <span>Built for creators</span>
        </div>
      </div>
    </footer>
  );
}

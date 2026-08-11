import { VALUE_PROPS } from "../siteConfig";
import Section from "./ui/Section";
import Reveal, { RevealItem, RevealStagger } from "./ui/Reveal";

const ICONS = {
  studio: (
    <path d="M3 4h10v8H3V4zm1 1v6h8V5H4zm2 8h4v1H6v-1z" fill="currentColor" />
  ),
  undo: (
    <path d="M8 3a5 5 0 00-4.9 4H2l2.5 2.5L7 7H5.1A3 3 0 118 11V9a5 5 0 010-6z" fill="currentColor" />
  ),
  cloud: (
    <path d="M11 7.5a2.5 2.5 0 00-4.8-.9A2 2 0 004 8.5h7.5a1.5 1.5 0 000-3H11z" fill="currentColor" />
  ),
  genres: (
    <path d="M2 3h5v5H2V3zm7 0h5v5H9V3zM2 10h5v5H2v-5zm7 0h5v5H9v-5z" fill="currentColor" />
  ),
};

export default function ValueStrip() {
  return (
    <Section className="py-10 sm:py-12 md:py-14">
      <RevealStagger className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        {VALUE_PROPS.map((item) => (
          <RevealItem key={item.title}>
            <div className="flex h-full gap-4 rounded-2xl border border-border bg-surface/70 p-5 shadow-sm backdrop-blur-sm transition-[border-color,box-shadow,transform] duration-300 hover:-translate-y-0.5 hover:border-border-strong hover:shadow-md">
              <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-accent-soft text-accent ring-1 ring-accent/10">
                <svg width="18" height="18" viewBox="0 0 16 16" aria-hidden="true">
                  {ICONS[item.icon]}
                </svg>
              </div>
              <div className="min-w-0">
                <h3 className="text-sm font-semibold text-ink">{item.title}</h3>
                <p className="mt-1 text-sm leading-relaxed text-muted-fg">{item.desc}</p>
              </div>
            </div>
          </RevealItem>
        ))}
      </RevealStagger>
    </Section>
  );
}

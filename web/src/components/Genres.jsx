import { useState } from "react";
import { GENRES } from "../siteConfig";
import { StudioTerminal } from "./StudioShell";
import Section from "./ui/Section";
import SectionHeading from "./ui/SectionHeading";
import Card from "./ui/Card";
import { cn } from "../lib/utils";

export default function Genres() {
  const [active, setActive] = useState(GENRES[0].id);
  const genre = GENRES.find((g) => g.id === active) ?? GENRES[0];

  return (
    <Section id="genres">
      <SectionHeading
        label="Presets"
        title="Start from a genre"
        subtitle="Each preset seeds a spec and a build path — obby courses, tycoon plots, FPS arenas, and more."
        className="mb-12"
      />

      <div className="-mx-4 flex gap-2 overflow-x-auto overscroll-x-contain px-4 pb-1 sm:mx-0 sm:flex-wrap sm:justify-center sm:overflow-visible sm:px-0 sm:pb-0">
        {GENRES.map((g) => (
          <button
            key={g.id}
            type="button"
            onClick={() => setActive(g.id)}
            className={cn(
              "min-h-11 shrink-0 rounded-xl border px-4 py-2.5 text-sm transition",
              active === g.id
                ? "border-accent/40 bg-accent-soft text-ink shadow-sm"
                : "border-border bg-surface/60 text-muted-fg hover:border-border-strong hover:text-ink"
            )}
          >
            {g.label}
          </button>
        ))}
      </div>

      <div className="mt-8 grid gap-5 lg:grid-cols-2">
        <Card>
          <h3 className="text-lg font-semibold text-ink">{genre.label}</h3>
          <p className="mt-2 text-sm leading-relaxed text-muted-fg">{genre.description}</p>
          <div className="mt-5 flex flex-wrap gap-1.5">
            {(genre.highlights ?? []).map((item) => (
              <span
                key={item}
                className="rounded-full border border-border bg-surface-2 px-2.5 py-0.5 text-[11px] text-muted-fg"
              >
                {item}
              </span>
            ))}
          </div>
        </Card>

        <StudioTerminal label="Example spec">{genre.prompt}</StudioTerminal>
      </div>
    </Section>
  );
}

import Section from "./ui/Section";
import SectionHeading from "./ui/SectionHeading";
import { TextLink } from "./ui/Button";
import Card from "./ui/Card";

const STEPS = [
  {
    step: "01",
    title: "Describe it",
    body: "A sentence, a paragraph, or a genre preset — tell AlterGui what the place should feel like.",
    detail: "Obby, tycoon, FPS, horror, RPG, and simulator seeds included.",
  },
  {
    step: "02",
    title: "Watch it appear",
    body: "Parts land in Workspace. Scripts compile. UI shows up in StarterGui — all in your open file.",
    detail: "Geometry, scaffolds, particles, HUDs — orchestrated in one run.",
  },
  {
    step: "03",
    title: "Shape it",
    body: "Undo anything, tweak the spec, run again. Pro remembers where you left off.",
    detail: "Every change is a normal Studio edit until you're happy.",
  },
];

export default function Pipeline() {
  return (
    <Section>
      <SectionHeading
        label="How it works"
        title="Describe → appear → shape"
        subtitle="Three beats from idea to playable geometry in Studio."
        className="mb-14"
      />
      <div className="relative grid gap-5 md:grid-cols-3 md:gap-4">
        <div
          className="pointer-events-none absolute left-[16.67%] right-[16.67%] top-8 hidden h-px bg-gradient-to-r from-transparent via-accent/30 to-transparent md:block"
          aria-hidden="true"
        />
        {STEPS.map((s) => (
          <Card key={s.title} hover className="relative">
            <div className="mb-4 flex h-10 w-10 items-center justify-center rounded-full border border-accent/30 bg-accent-soft font-mono text-xs font-medium text-accent">
              {s.step}
            </div>
            <h3 className="text-lg font-semibold tracking-[-0.02em] text-ink">{s.title}</h3>
            <p className="mt-2 text-sm leading-relaxed text-muted-fg">{s.body}</p>
            <p className="mt-4 border-t border-border pt-4 text-xs leading-relaxed text-faint">{s.detail}</p>
          </Card>
        ))}
      </div>
      <div className="mt-12 flex flex-col items-center gap-2 text-center sm:flex-row sm:justify-center sm:gap-3">
        <TextLink href="#genres">Browse world templates →</TextLink>
        <span className="hidden text-faint/70 sm:inline">·</span>
        <TextLink href="#showcase">Watch the demo →</TextLink>
      </div>
    </Section>
  );
}

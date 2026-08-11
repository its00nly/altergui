import { BENTO_CARDS } from "../siteConfig";
import Section from "./ui/Section";
import SectionHeading from "./ui/SectionHeading";
import Card from "./ui/Card";

export default function Bento() {
  return (
    <Section id="capabilities" alt>
      <SectionHeading
        label="Capabilities"
        title="What it does"
        subtitle="One panel turns a spec into geometry, scripts, and UI — you never see the machinery."
        className="mb-12"
      />
      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        {BENTO_CARDS.map((c) => (
          <Card key={c.title} hover>
            <div className="flex items-center gap-2">
              <h3 className="font-medium text-ink">{c.title}</h3>
              {c.pro && (
                <span className="rounded-full border border-accent/30 bg-accent-soft px-2 py-0.5 text-[10px] font-medium text-accent">
                  Pro
                </span>
              )}
            </div>
            <p className="mt-3 text-sm leading-relaxed text-muted-fg">{c.description}</p>
          </Card>
        ))}
      </div>
    </Section>
  );
}

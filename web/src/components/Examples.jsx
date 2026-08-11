import { BUILD_EXAMPLES } from "../siteConfig";
import Section from "./ui/Section";
import SectionHeading from "./ui/SectionHeading";
import Card from "./ui/Card";

export default function Examples() {
  return (
    <Section id="examples">
      <SectionHeading
        label="Use cases"
        title="Specs that work"
        subtitle="Not just greenfield games — iterate on an existing place with follow-up builds."
        className="mb-12"
      />

      <div className="grid gap-4 md:grid-cols-2">
        {BUILD_EXAMPLES.map((ex) => (
          <Card key={ex.title} hover>
            <h3 className="font-semibold text-ink">{ex.title}</h3>
            <blockquote className="mt-3 border-l-2 border-accent/40 pl-4 text-sm italic leading-relaxed text-muted-fg">
              "{ex.spec}"
            </blockquote>
            <p className="mt-4 font-mono text-[10px] text-faint">{ex.outcome}</p>
          </Card>
        ))}
      </div>
    </Section>
  );
}

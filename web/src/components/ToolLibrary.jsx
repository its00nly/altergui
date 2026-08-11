import { TOOL_CATEGORIES } from "../siteConfig";
import Section from "./ui/Section";
import SectionHeading from "./ui/SectionHeading";
import Card from "./ui/Card";

export default function ToolLibrary() {
  return (
    <Section className="border-t border-border">
      <SectionHeading
        label="Library"
        title="The full toolkit"
        subtitle="Build, script, UI, world, and read — the agent picks what your place needs."
        className="mb-12"
      />

      <div className="grid gap-4 md:grid-cols-2 lg:grid-cols-3">
        {TOOL_CATEGORIES.map((cat) => (
          <Card key={cat.id} hover className="flex flex-col">
            <div className="flex items-baseline justify-between gap-2">
              <h3 className="font-semibold text-ink">{cat.label}</h3>
            </div>
            <p className="mt-2 text-sm text-muted-fg">{cat.description}</p>
            <ul className="mt-4 flex flex-wrap gap-1.5">
              {cat.samples.map((tool) => (
                <li key={tool}>
                  <code className="rounded-md border border-border bg-surface-2 px-1.5 py-0.5 font-mono text-[10px] text-muted-fg">
                    {tool}
                  </code>
                </li>
              ))}
            </ul>
          </Card>
        ))}

        <Card className="flex flex-col justify-center border-dashed bg-surface-2/50">
          <h3 className="font-semibold text-ink">Plus test & finish</h3>
          <p className="mt-2 text-sm text-muted-fg">
            start_playtest, stop_playtest, and finish_build wrap up each run when the agent is done.
          </p>
        </Card>
      </div>
    </Section>
  );
}

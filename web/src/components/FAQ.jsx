import { useState } from "react";
import { FAQ_ITEMS } from "../siteConfig";
import Section from "./ui/Section";
import SectionHeading from "./ui/SectionHeading";
import { cn } from "../lib/utils";

export default function FAQ() {
  const [open, setOpen] = useState(0);

  return (
    <Section id="faq">
      <SectionHeading
        label="FAQ"
        title="Common questions"
        subtitle="Everything you need before your first world appears."
        className="mb-12"
      />

      <div className="mx-auto max-w-2xl space-y-2">
        {FAQ_ITEMS.map((item, i) => {
          const isOpen = open === i;
          return (
            <div
              key={item.q}
              className={cn(
                "overflow-hidden rounded-2xl border transition",
                isOpen ? "border-accent/25 bg-surface shadow-sm" : "border-border bg-surface/80"
              )}
            >
              <button
                type="button"
                onClick={() => setOpen(isOpen ? -1 : i)}
                className="flex min-h-12 w-full items-start justify-between gap-4 px-5 py-4 text-left transition hover:bg-surface-2/40"
              >
                <span className="text-sm font-medium text-ink">{item.q}</span>
                <span
                  className={cn(
                    "mt-0.5 flex h-6 w-6 shrink-0 items-center justify-center rounded-full text-sm transition",
                    isOpen ? "bg-accent-soft text-accent" : "bg-surface-2 text-faint"
                  )}
                >
                  {isOpen ? "−" : "+"}
                </span>
              </button>
              <div
                className={cn(
                  "grid transition-all duration-200 ease-out",
                  isOpen ? "grid-rows-[1fr] opacity-100" : "grid-rows-[0fr] opacity-0"
                )}
              >
                <div className="overflow-hidden">
                  <p className="px-5 pb-5 text-sm leading-relaxed text-muted-fg">{item.a}</p>
                </div>
              </div>
            </div>
          );
        })}
      </div>
    </Section>
  );
}

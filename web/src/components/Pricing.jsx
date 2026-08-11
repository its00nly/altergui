import { PLANS, BILLING_FAQ } from "../siteConfig";
import Section from "./ui/Section";
import SectionHeading from "./ui/SectionHeading";
import CheckItem from "./ui/CheckItem";
import { PrimaryButton, SecondaryButton, TextLink } from "./ui/Button";
import { cn } from "../lib/utils";

const PAID_PLANS = PLANS.filter((p) => !p.hidden);

export default function Pricing() {
  return (
    <Section id="pricing" className="section-alt">
      <SectionHeading
        label="Go further"
        title="Unlock the full experience"
        subtitle="AlterGui Cloud, session memory, and resume — keep the creative flow going."
        className="mb-14"
        large
      />

      <div className="mx-auto grid max-w-3xl gap-5 lg:grid-cols-2 lg:items-stretch">
        {PAID_PLANS.map((plan) => (
          <div
            key={plan.id}
            className={cn(
              "flex flex-col rounded-2xl border p-6 transition",
              plan.highlight
                ? "relative z-10 border-accent/40 bg-surface shadow-xl ring-1 ring-accent/20 lg:-my-1 lg:py-8"
                : "border-border bg-surface/80"
            )}
          >
            {plan.highlight && plan.badge && (
              <div className="absolute -top-3 left-1/2 -translate-x-1/2 rounded-full bg-accent px-3 py-0.5 text-[10px] font-semibold uppercase tracking-wide text-accent-fg">
                {plan.badge}
              </div>
            )}
            <div className="flex items-center gap-2">
              <h3 className="text-lg font-semibold text-ink">{plan.name}</h3>
              {plan.badge && !plan.highlight && (
                <span className="rounded-full border border-border-strong px-2 py-0.5 text-[10px] text-faint">
                  {plan.badge}
                </span>
              )}
            </div>
            <p className="mt-1 text-xs text-faint">{plan.tagline}</p>
            <p className="mt-5 flex items-baseline gap-1">
              <span className="text-4xl font-semibold tabular-nums tracking-tight text-ink">{plan.price}</span>
              <span className="text-sm text-faint">{plan.period}</span>
            </p>
            <p className="mt-3 text-sm leading-relaxed text-muted-fg">{plan.desc}</p>
            <ul className="mt-6 flex-1 space-y-3 border-t border-border pt-6">
              {plan.features.map((f) => (
                <CheckItem key={f}>{f}</CheckItem>
              ))}
            </ul>
            <div className="mt-8">
              {plan.highlight ? (
                <PrimaryButton href={plan.href} className="w-full justify-center">
                  {plan.cta}
                </PrimaryButton>
              ) : (
                <SecondaryButton href={plan.href} className="w-full justify-center">
                  {plan.cta}
                </SecondaryButton>
              )}
            </div>
          </div>
        ))}
      </div>

      <p className="mx-auto mt-10 max-w-md text-center text-sm text-muted-fg">
        New here?{" "}
        <TextLink href="#install">Download and try in Studio</TextLink>
        {" "}— no card required.
      </p>

      <details className="mx-auto mt-10 max-w-md text-center">
        <summary className="cursor-pointer text-xs text-faint transition hover:text-muted-fg">
          Billing details
        </summary>
        <div className="mt-4 space-y-4 text-left text-sm text-muted-fg">
          {BILLING_FAQ.map((item) => (
            <div key={item.q}>
              <p className="font-medium text-ink">{item.q}</p>
              <p className="mt-1 leading-relaxed">{item.a}</p>
            </div>
          ))}
        </div>
      </details>
    </Section>
  );
}

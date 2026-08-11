import Section from "./ui/Section";
import { PrimaryButton, SecondaryButton } from "./ui/Button";

export default function FinalCTA() {
  return (
    <Section className="pb-20 pt-4 sm:pb-28" innerClassName="max-w-4xl">
      <div className="magic-border relative overflow-hidden rounded-3xl bg-surface p-8 text-center shadow-xl sm:p-12 md:p-14">
        <div
          className="pointer-events-none absolute inset-0 bg-gradient-to-br from-accent/12 via-transparent to-accent/6 dark:from-accent/20"
          aria-hidden="true"
        />
        <div className="relative">
          <p className="text-xs font-semibold uppercase tracking-[0.14em] text-accent">✦ Your turn</p>
          <h2 className="display-title mt-3 text-2xl md:text-4xl">
            Open Studio. Write a world.
          </h2>
          <p className="prose-muted mx-auto mt-4 max-w-lg">
            Download AlterGui, describe what you want, and watch your place come together.
          </p>
          <div className="mt-8 flex flex-col gap-3 sm:flex-row sm:flex-wrap sm:justify-center">
            <PrimaryButton href="#install" className="w-full sm:w-auto">
              Download for Studio
            </PrimaryButton>
            <SecondaryButton href="#pricing" className="w-full sm:w-auto">
              Go Pro
            </SecondaryButton>
          </div>
        </div>
      </div>
    </Section>
  );
}

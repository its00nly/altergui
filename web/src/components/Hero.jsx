import { HERO_TAGS } from "../siteConfig";
import PluginPreview from "./PluginPreview";
import Section from "./ui/Section";
import GlowFrame from "./ui/GlowFrame";
import { PrimaryButton, SecondaryButton } from "./ui/Button";

export default function Hero() {
  return (
    <Section className="pb-8 pt-6 sm:pb-14 sm:pt-14 md:pt-16 lg:pb-20 lg:pt-20">
      <div className="grid items-center gap-8 sm:gap-10 lg:grid-cols-[1fr_1.05fr] lg:gap-14 xl:gap-16">
        <div className="order-2 mx-auto flex max-w-xl flex-col items-center text-center lg:order-none lg:mx-0 lg:max-w-none lg:items-start lg:text-left">
          <span className="badge-accent badge mb-4 sm:mb-5">✦ Roblox Studio</span>
          <h1 className="display-title text-[1.875rem] sm:text-[2.625rem] md:text-[3.25rem] lg:text-[3.5rem] xl:text-[3.75rem]">
            Type it.
            <span className="block gradient-text shimmer-text">It&apos;s there.</span>
          </h1>
          <p className="prose-muted mt-4 max-w-lg sm:mt-5 lg:max-w-md xl:max-w-lg">
            Open Studio, describe an obby or a tycoon or a horror hall — AlterGui fills your place while you watch Explorer light up. No keys. No setup.
          </p>
          <div className="mt-6 flex w-full max-w-md flex-col gap-2.5 sm:mt-8 sm:flex-row sm:gap-3 lg:max-w-none lg:justify-start" id="hero-cta-anchor">
            <PrimaryButton href="#install" className="w-full sm:w-auto">
              Download for Studio
            </PrimaryButton>
            <SecondaryButton href="#showcase" className="w-full sm:w-auto">
              See the magic
            </SecondaryButton>
          </div>
          <div className="mt-6 flex flex-wrap justify-center gap-1.5 sm:mt-10 sm:gap-2 lg:justify-start">
            {HERO_TAGS.map((tag) => (
              <span
                key={tag}
                className="rounded-full border border-border bg-surface/60 px-3 py-1.5 text-xs text-muted-fg backdrop-blur-sm"
              >
                {tag}
              </span>
            ))}
          </div>
        </div>

        <div className="order-1 mx-auto w-full max-w-md lg:order-none lg:max-w-none">
          <GlowFrame>
            <PluginPreview embedded />
          </GlowFrame>
          <p className="mt-3 text-center text-xs text-faint sm:mt-4 lg:text-left">
            The same panel, docked in your Studio session
          </p>
        </div>
      </div>
    </Section>
  );
}

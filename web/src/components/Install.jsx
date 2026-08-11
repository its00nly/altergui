import { useState } from "react";
import { PLUGIN } from "../siteConfig";
import PluginPreview from "./PluginPreview";
import Section from "./ui/Section";
import SectionHeading from "./ui/SectionHeading";
import { PrimaryButton, SecondaryButton } from "./ui/Button";
import GlowFrame from "./ui/GlowFrame";

const STEPS = [
  {
    n: 1,
    title: "Get the plugin",
    body: "Clone the repo and run .\\install.bat (Windows) or ./install.sh (Mac/Linux), or download the zip into your Plugins folder.",
  },
  {
    n: 2,
    title: "Restart Studio",
    body: "Quit and reopen Roblox Studio so the toolbar picks up AlterGui v" + PLUGIN.version + ".",
  },
  {
    n: 3,
    title: "Enable HTTP",
    body: "In your place: Game Settings → Security → Allow HTTP Requests. Required for API calls.",
  },
  {
    n: 4,
    title: "Open & configure",
    body: "Plugins → AlterGui. Describe your world in Compose and hit ↑ — that's it.",
  },
];

export default function Install() {
  const [copied, setCopied] = useState(false);

  async function copy() {
    try {
      await navigator.clipboard.writeText(
        `git clone https://github.com/its00nly/altergui.git\ncd altergui\n.\\install.bat`
      );
      setCopied(true);
      setTimeout(() => setCopied(false), 1500);
    } catch {
      /* ignore */
    }
  }

  return (
    <Section id="install" className="border-t border-border">
      <SectionHeading
        label="Studio plugin"
        title="Install AlterGui in Studio"
        subtitle={`v${PLUGIN.version} — the panel below is what docks in your session. Not a runtime script; lives in Plugins.`}
        className="mb-10"
      />

      <div className="grid gap-10 lg:grid-cols-[1fr_min(100%,22rem)] lg:items-start lg:gap-12 xl:grid-cols-[1.1fr_24rem]">
        <div>
          <ol className="space-y-3">
            {STEPS.map((step) => (
              <li
                key={step.n}
                className="flex gap-4 rounded-2xl border border-border bg-surface/80 p-4 shadow-sm"
              >
                <span className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-accent-soft font-mono text-sm font-semibold text-accent">
                  {step.n}
                </span>
                <div>
                  <h3 className="text-sm font-semibold text-ink">{step.title}</h3>
                  <p className="mt-1 text-sm leading-relaxed text-muted-fg">{step.body}</p>
                </div>
              </li>
            ))}
          </ol>

          <div className="mt-6 flex flex-col gap-3 sm:flex-row sm:flex-wrap">
            <PrimaryButton href={PLUGIN.downloadZip} download>
              Download plugin zip
            </PrimaryButton>
            <SecondaryButton href="#pricing">View plans</SecondaryButton>
          </div>

          <p className="mt-4 text-xs text-faint">
            Zip contents: <code className="text-muted-fg">init.plugin.lua</code> +{" "}
            <code className="text-muted-fg">Modules/</code> → {PLUGIN.pluginsFolderHint}
          </p>
        </div>

        <div className="lg:sticky lg:top-24">
          <GlowFrame>
            <PluginPreview embedded />
          </GlowFrame>
          <div className="studio-terminal mt-4 overflow-hidden rounded-2xl">
            <div className="flex items-center justify-between border-b border-white/10 px-4 py-2.5 font-mono text-[10px] text-terminal-muted">
              <span>terminal</span>
              <button
                type="button"
                onClick={copy}
                className="min-h-10 min-w-10 rounded-lg px-2 text-terminal-muted transition hover:bg-white/5 hover:text-terminal-fg"
              >
                {copied ? "Copied" : "Copy"}
              </button>
            </div>
            <pre className="overflow-x-auto p-4 font-mono text-xs leading-relaxed text-terminal-fg">
              <code>
                git clone https://github.com/its00nly/altergui.git{"\n"}
                cd altergui{"\n"}
                .\install.bat
              </code>
            </pre>
          </div>
        </div>
      </div>
    </Section>
  );
}

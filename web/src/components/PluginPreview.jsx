import { useState } from "react";
import { AnimatePresence, motion } from "framer-motion";
import { cn } from "../lib/utils";
import TierGridIcon from "./TierGridIcon";

const PRESETS = [
  "Obby",
  "Tycoon",
  "Simulator",
  "FPS",
  "Horror",
  "RPG",
  "Racing",
  "Survival",
  "Puzzle",
  "Tower Defense",
  "Social",
  "Adventure",
];

const TABS = ["Compose", "Activity", "Guide", "Settings"];

const MARQUEE = [
  "Stages appear",
  "Scripts compile",
  "HUD lights up",
  "Checkpoints glow",
  "World takes shape",
];

const ACTIVITY = [
  "Setting up the foundation…",
  "Placing geometry…",
  "Designing the interface…",
  "Writing logic…",
  "Adding atmosphere…",
];

const TIERS = [
  { id: "speck", label: "Speck", complexity: 1, color: "#60a5fa" },
  { id: "micro", label: "Micro", complexity: 2, color: "#818cf8" },
  { id: "small", label: "Small", complexity: 3, color: "#8b5cf6" },
  { id: "medium", label: "Medium", complexity: 4, color: "#a78bfa" },
  { id: "heavy", label: "Heavy", complexity: 5, color: "#c084fc" },
  { id: "large", label: "Large", complexity: 6, color: "#f472b6" },
  { id: "vast", label: "Vast", complexity: 7, color: "#fb7185" },
];

const GUIDE_STEPS = [
  "Activate your license, then pick a genre preset in Compose.",
  "Pick a preset or describe your place.",
  "Hit ↑ — parts, scripts, and UI land in Explorer.",
  "Activity narrates what's happening in plain language.",
  "Every step is undoable. Pro resumes where you left off.",
];

const GUIDE_FILTERS = ["All", "Build", "Script", "UI", "World", "VFX"];

const GUIDE_TOOLS = [
  { n: "scaffold_game_structure", d: "Full folder layout — call first." },
  { n: "bulk_create_parts", d: "Up to 60 parts per call." },
  { n: "create_hud", d: "Complete game HUD with stats and health bar." },
];

function DotRow({ children }) {
  return (
    <div className="flex gap-2 text-[10px] leading-relaxed text-zinc-400">
      <span className="mt-1.5 h-1 w-1 shrink-0 rounded-full bg-[#ff6b2b]" />
      <span>{children}</span>
    </div>
  );
}

function Card({ title, sparkle, children, className }) {
  return (
    <div className={cn("rounded-[14px] border border-white/[0.08] bg-[#111113]/90 p-3", className)}>
      {sparkle && !title && <span className="text-[10px] text-[#ff6b2b]">✦</span>}
      {title && (
        <p className={cn("text-xs font-semibold text-[#fafaf9]", sparkle && "mt-1")}>
          {sparkle && <span className="mr-1 text-[#ff6b2b]">✦</span>}
          {title}
        </p>
      )}
      {children}
    </div>
  );
}

export default function PluginPreview({ embedded = false }) {
  const [tab, setTab] = useState("Compose");
  const [preset, setPreset] = useState("Obby");
  const [tier, setTier] = useState("medium");
  const [guideFilter, setGuideFilter] = useState("All");

  const selectedTier = TIERS.find((t) => t.id === tier) ?? TIERS[3];

  const shell = (
    <div className="overflow-hidden rounded-xl border border-white/[0.08] bg-[#09090b] text-[#fafaf9] shadow-2xl">
      <div className="border-b border-white/[0.08] bg-[#111113] px-3 py-2.5 sm:px-4 sm:py-3">
        <div className="flex items-start gap-2.5 sm:gap-3">
          <img
            src="/icon.png"
            alt=""
            className="h-9 w-9 shrink-0 rounded-[10px] border border-white/[0.08] sm:h-11 sm:w-11"
          />
          <div className="min-w-0 flex-1">
            <div className="flex flex-wrap items-center gap-1.5 sm:gap-2">
              <p className="text-sm font-semibold tracking-tight text-[#fafaf9] sm:text-base">AlterGui</p>
              <span className="font-mono text-[9px] text-zinc-500">v1.9.7</span>
              <span className="hidden rounded-md border border-white/[0.08] bg-[#18181b] px-2 py-0.5 text-[9px] text-zinc-500 min-[380px]:inline">
                Docs
              </span>
              <span className="rounded-full border border-[#ff6b2b]/30 bg-[#ff6b2b]/10 px-2 py-0.5 text-[9px] text-[#ff9a6b]">
                Ready
              </span>
            </div>
            <p className="mt-0.5 text-[10px] leading-snug text-zinc-500">Type it. It&apos;s there.</p>
          </div>
        </div>
        <div className="mt-2.5 h-0.5 w-full rounded-full bg-gradient-to-r from-transparent via-[#ff6b2b]/60 to-transparent sm:mt-3" />
      </div>

      <div className="bg-[#09090b] px-2.5 py-2 sm:px-3 sm:py-2.5">
        <div className="relative flex gap-0.5 rounded-[10px] border border-white/[0.08] bg-[#18181b] p-0.5 sm:gap-1 sm:p-1">
          {TABS.map((t) => (
            <button
              key={t}
              type="button"
              onClick={() => setTab(t)}
              className={cn(
                "relative z-10 min-h-9 flex-1 rounded-lg px-0.5 py-1.5 text-[9px] font-medium transition-colors duration-200 sm:px-1 sm:text-[11px]",
                tab === t ? "text-[#fafaf9]" : "text-zinc-500 hover:text-zinc-300"
              )}
            >
              {tab === t && (
                <motion.span
                  layoutId="plugin-tab-pill"
                  className="absolute inset-0 rounded-lg bg-[#111113] shadow-sm ring-1 ring-white/[0.04]"
                  transition={{ type: "spring", stiffness: 380, damping: 32 }}
                />
              )}
              <span className="relative">{t}</span>
            </button>
          ))}
        </div>
      </div>

      <div className="min-h-[260px] bg-[#09090b] p-3 sm:min-h-[280px] sm:p-3.5">
        <AnimatePresence mode="wait" initial={false}>
          <motion.div
            key={tab}
            initial={{ opacity: 0, y: 6 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -4 }}
            transition={{ duration: 0.2, ease: [0.22, 1, 0.36, 1] }}
          >
            {tab === "Compose" && (
              <div className="flex h-full flex-col gap-2.5 sm:gap-3">
                <div className="scroll-strip -mx-0.5 pb-0.5 sm:mx-0 sm:grid sm:grid-cols-4 sm:gap-1.5 sm:overflow-visible sm:pb-0">
                  {PRESETS.map((p) => (
                    <button
                      key={p}
                      type="button"
                      onClick={() => setPreset(p)}
                      className={cn(
                        "shrink-0 rounded-full border px-2.5 py-1 text-[9px] font-medium transition sm:shrink sm:px-2 sm:text-[10px]",
                        preset === p
                          ? "border-[#ff6b2b]/40 bg-[#ff6b2b]/10 text-[#ff9a6b]"
                          : "border-white/[0.08] bg-[#18181b] text-zinc-500"
                      )}
                    >
                      {p}
                    </button>
                  ))}
                </div>

                <Card sparkle className="relative flex-1">
                  <p className="mt-1 text-xs font-semibold text-[#fafaf9]">Type anything.</p>
                  <p className="text-xs font-semibold text-[#ff9a6b]">It appears in your place.</p>
                  <p className="mt-1 text-[10px] text-zinc-500">Pick a preset or describe below — no setup.</p>
                  <div className="mt-3 overflow-hidden rounded-full border border-white/[0.06] bg-[#18181b]/80 py-1">
                    <div className="flex animate-scroll gap-2 whitespace-nowrap px-2 text-[9px] text-zinc-500">
                      {[...MARQUEE, ...MARQUEE].map((m, i) => (
                        <span
                          key={`${m}-${i}`}
                          className="rounded-full border border-white/[0.06] bg-[#09090b]/60 px-2 py-0.5"
                        >
                          {m}
                        </span>
                      ))}
                    </div>
                  </div>
                </Card>

                <div className="flex items-end gap-2 rounded-[14px] border border-white/[0.08] bg-[#111113] p-2 sm:p-2.5">
                  <span className="min-h-[2.25rem] min-w-0 flex-1 text-[10px] text-zinc-400 sm:min-h-[2.5rem] sm:text-[11px]">
                    Twelve-stage neon obby with checkpoints…
                    <span className="cursor-blink ml-0.5 inline-block text-[#ff6b2b]">▍</span>
                  </span>
                  <span className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full bg-[#ff6b2b] text-sm font-bold text-[#09090b] shadow-[0_0_20px_-4px_rgba(255,107,43,0.6)] transition-transform duration-200 active:scale-95 sm:h-10 sm:w-10">
                    ↑
                  </span>
                </div>
              </div>
            )}

            {tab === "Activity" && (
              <Card className="h-full">
                <div className="flex items-center gap-1.5">
                  <span className="text-[10px] text-[#ff6b2b]">✦</span>
                  <p className="text-xs font-semibold">Live activity</p>
                </div>
                <div className="mt-2 flex gap-3 text-[9px] text-zinc-500">
                  <span>In place: 24</span>
                  <span>Context: 12k (14%)</span>
                </div>
                <div className="mt-2 h-0.5 overflow-hidden rounded-full bg-[#18181b]">
                  <div className="h-full w-[14%] rounded-full bg-[#ff6b2b]" />
                </div>
                <div className="my-3 h-px bg-white/[0.06]" />
                <div className="space-y-2">
                  {ACTIVITY.map((line) => (
                    <DotRow key={line}>{line}</DotRow>
                  ))}
                </div>
              </Card>
            )}

            {tab === "Guide" && (
              <div className="flex h-full flex-col gap-2.5">
                <Card sparkle title="How it works">
                  <div className="mt-2 space-y-2">
                    {GUIDE_STEPS.map((step) => (
                      <DotRow key={step}>{step}</DotRow>
                    ))}
                  </div>
                </Card>
                <p className="text-[9px] text-zinc-500">Tool reference</p>
                <div className="flex gap-1 overflow-x-auto pb-0.5">
                  {GUIDE_FILTERS.map((f) => (
                    <button
                      key={f}
                      type="button"
                      onClick={() => setGuideFilter(f)}
                      className={cn(
                        "shrink-0 rounded-full border px-2.5 py-1 text-[9px] font-medium",
                        guideFilter === f
                          ? "border-[#ff6b2b]/40 bg-[#ff6b2b]/10 text-[#ff9a6b]"
                          : "border-white/[0.08] bg-[#18181b] text-zinc-500"
                      )}
                    >
                      {f}
                    </button>
                  ))}
                </div>
                <Card className="min-h-0 flex-1 space-y-2 overflow-hidden">
                  {GUIDE_TOOLS.map((t) => (
                    <div key={t.n} className="rounded-lg border border-white/[0.06] bg-[#18181b] p-2">
                      <code className="text-[10px] text-[#ff9a6b]">{t.n}</code>
                      <p className="mt-0.5 text-[10px] text-zinc-500">{t.d}</p>
                    </div>
                  ))}
                </Card>
              </div>
            )}

            {tab === "Settings" && (
              <div className="space-y-3">
                <Card>
                  <div className="flex items-start gap-1.5">
                    <span className="text-[10px] text-[#ff6b2b]">✦</span>
                    <div>
                      <p className="text-xs text-zinc-400">Just type in Compose</p>
                      <p className="text-[9px] text-zinc-600">Model tier lives under Advanced if you want it.</p>
                    </div>
                  </div>
                </Card>
                <Card>
                  <p className="text-xs font-semibold text-[#fafaf9]">Model tier</p>
                  <div className="scroll-strip-fade scroll-strip mt-2 pb-1">
                    {TIERS.map((t) => (
                      <button
                        key={t.id}
                        type="button"
                        onClick={() => setTier(t.id)}
                        className={cn(
                          "flex w-12 shrink-0 flex-col items-center rounded-lg border p-1.5 transition",
                          tier === t.id
                            ? "border-[#ff6b2b]/40 bg-[#ff6b2b]/10"
                            : "border-white/[0.08] bg-[#18181b]"
                        )}
                      >
                        <TierGridIcon complexity={t.complexity} color={t.color} active={tier === t.id} />
                        <span
                          className={cn(
                            "mt-1 text-[8px] font-medium",
                            tier === t.id ? "text-[#fafaf9]" : "text-zinc-500"
                          )}
                        >
                          {t.label}
                        </span>
                      </button>
                    ))}
                  </div>
                  <div className="mt-3 space-y-2.5">
                    <p className="text-xs font-semibold">
                      OpenAI · {selectedTier.label} · Context 90k
                    </p>
                    <p className="text-[9px] text-zinc-500">Your current connection profile</p>
                  </div>
                  <p className="mt-2 text-[9px] text-zinc-600">Free plan · 5 builds left</p>
                  <button
                    type="button"
                    className="mt-2 w-full rounded-lg bg-[#ff6b2b] py-2.5 text-xs font-bold text-[#09090b]"
                  >
                    Save
                  </button>
                </Card>
                <div className="flex gap-2">
                  <button
                    type="button"
                    className="flex-1 rounded-lg border border-white/[0.08] bg-[#18181b] py-2 text-[10px] text-zinc-500"
                  >
                    Docs
                  </button>
                  <button
                    type="button"
                    className="flex-1 rounded-lg border border-[#ff6b2b]/30 bg-[#ff6b2b]/10 py-2 text-[10px] text-[#ff9a6b]"
                  >
                    Upgrade
                  </button>
                </div>
              </div>
            )}
          </motion.div>
        </AnimatePresence>
      </div>

      <div className="border-t border-white/[0.08] bg-[#111113] px-3 py-2">
        <div className="mb-1.5 h-0.5 overflow-hidden rounded-full bg-[#18181b]">
          <div className="h-full w-2/5 rounded-full bg-[#ff6b2b]" />
        </div>
        <p className="truncate font-mono text-[9px] text-zinc-500">Waiting for your words…</p>
      </div>
    </div>
  );

  if (embedded) return shell;

  return (
    <section className="section-pad border-b border-neutral-800">
      <div className="mx-auto max-w-md">{shell}</div>
    </section>
  );
}

import { useState } from "react";
import Section from "./ui/Section";
import SectionHeading from "./ui/SectionHeading";
import Card from "./ui/Card";
import { cn } from "../lib/utils";
import TierGridIcon from "./TierGridIcon";

const BUDGETS = [
  { id: "compact", label: "Compact", tokens: "60k" },
  { id: "standard", label: "Standard", tokens: "90k" },
  { id: "large", label: "Large", tokens: "128k" },
];

const MODES = [
  { id: "compact", label: "Save tokens" },
  { id: "balanced", label: "Balanced" },
  { id: "full", label: "Keep detail" },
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

const CLOUD_MODELS = {
  speck: "gpt-4.1-nano",
  micro: "gpt-4.1-mini",
  small: "gpt-4.1-mini",
  medium: "gpt-5.6-terra",
  heavy: "o3-mini",
  large: "o3",
  vast: "custom routing",
};

export default function ContextControl() {
  const [modelTier, setModelTier] = useState("medium");
  const [budget, setBudget] = useState("standard");
  const [mode, setMode] = useState("balanced");

  const modelId = CLOUD_MODELS[modelTier];

  return (
    <Section id="context" alt>
      <div className="grid gap-10 lg:grid-cols-2 lg:items-start">
        <div>
          <SectionHeading
            label="Settings"
            title="Model and context"
            subtitle="Pick a tier — AlterGui Cloud handles the rest. Just type and go."
            align="left"
            className="mx-0"
          />
          <ul className="mt-8 space-y-3 text-sm text-muted-fg">
            <li className="flex gap-2"><span className="text-accent">·</span>Seven tiers from Speck to Vast</li>
            <li className="flex gap-2"><span className="text-accent">·</span>Context budgets up to 128k tokens</li>
            <li className="flex gap-2"><span className="text-accent">·</span>License key unlocks AlterGui Cloud</li>
          </ul>
        </div>

        <Card className="space-y-5">
          <Field label="Model size">
            <div className="flex gap-1.5 overflow-x-auto pb-1">
              {TIERS.map((t) => (
                <button
                  key={t.id}
                  type="button"
                  onClick={() => setModelTier(t.id)}
                  className={cn(
                    "flex w-12 shrink-0 flex-col items-center rounded-lg border p-1.5 transition",
                    modelTier === t.id
                      ? "border-accent/40 bg-accent-soft"
                      : "border-border bg-surface-2"
                  )}
                >
                  <TierGridIcon complexity={t.complexity} color={t.color} active={modelTier === t.id} />
                  <span className={cn("mt-1 text-[9px] font-medium", modelTier === t.id ? "text-ink" : "text-faint")}>
                    {t.label}
                  </span>
                </button>
              ))}
            </div>
            <p className="mt-2 break-all font-mono text-[11px] text-faint">{modelId}</p>
          </Field>
          <Field label="Context budget">
            <Pills options={BUDGETS.map((b) => b.id)} labels={BUDGETS.map((b) => `${b.label} · ${b.tokens}`)} value={budget} onChange={setBudget} />
          </Field>
          <Field label="Tool memory">
            <Pills options={MODES.map((m) => m.id)} labels={MODES.map((m) => m.label)} value={mode} onChange={setMode} />
          </Field>
          <div>
            <div className="mb-1.5 flex justify-between text-[10px] text-faint">
              <span>Context used</span>
              <span>{BUDGETS.find((b) => b.id === budget)?.tokens}</span>
            </div>
            <div className="h-1.5 overflow-hidden rounded-full bg-surface-2">
              <div className="h-full w-[68%] rounded-full bg-accent/70" />
            </div>
          </div>
        </Card>
      </div>
    </Section>
  );
}

function Field({ label, children }) {
  return (
    <div>
      <span className="mb-2 block text-xs font-medium text-faint">{label}</span>
      {children}
    </div>
  );
}

function Pills({ options, labels, value, onChange }) {
  return (
    <div className="flex flex-wrap gap-1.5">
      {options.map((opt, i) => (
        <button
          key={opt}
          type="button"
          onClick={() => onChange(opt)}
          className={cn(
            "min-h-10 rounded-lg border px-2.5 py-2 text-xs transition",
            value === opt
              ? "border-accent/40 bg-accent-soft text-ink"
              : "border-border text-muted-fg hover:border-border-strong hover:text-ink"
          )}
        >
          {labels ? labels[i] : opt}
        </button>
      ))}
    </div>
  );
}

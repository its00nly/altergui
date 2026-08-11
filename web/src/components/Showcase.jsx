import { motion, useInView } from "framer-motion";
import { useEffect, useRef, useState } from "react";
import { StudioWindow, StudioTitleBar } from "./StudioShell";
import Section from "./ui/Section";
import SectionHeading from "./ui/SectionHeading";
import ShowcasePluginPanel from "./ShowcasePluginPanel";
import ShowcaseViewport from "./ShowcaseViewport";

const STEPS = [
  { log: "Setting up the foundation… ObbyWorld", pct: 12, tree: [], part: 0 },
  { log: "Placing geometry… spawn", pct: 28, tree: ["spawn"], part: 1 },
  { log: "Shaping the course… stage 1", pct: 42, tree: ["stage1", "stage2"], part: 2 },
  { log: "Building structure… stage 2", pct: 55, tree: [], part: 3 },
  { log: "Laying out the scene… stage 3", pct: 68, tree: [], part: 4 },
  { log: "World building… checkpoint glow", pct: 78, tree: ["checkpoint"], part: 5 },
  { log: "Writing logic… ObbyManager", pct: 88, tree: ["script"] },
  { log: "Designing the interface… stage counter", pct: 95, tree: ["gui"] },
  { log: "Finishing touches…", pct: 100, tree: [] },
];

const PROMPT = "Twelve-stage obby, checkpoint pads, kill floor";

function ExplorerPanel({ visibleTree }) {
  return (
    <aside className="hidden border-r border-neutral-800 py-3 font-mono text-[11px] md:block">
      <div className="px-3 pb-2 text-[10px] uppercase tracking-wider text-neutral-600">Explorer</div>
      <ul className="m-0 list-none p-0">
        <li className="px-3 py-0.5 text-neutral-500">Workspace</li>
        {["spawn", "stage1", "stage2", "checkpoint"].map((id) => (
          <motion.li
            key={id}
            className="px-3 py-0.5 pl-6 text-neutral-400"
            initial={{ opacity: 0, x: -12 }}
            animate={visibleTree.includes(id) ? { opacity: 1, x: 0 } : { opacity: 0.15, x: -8 }}
            transition={{ type: "spring", stiffness: 260, damping: 22 }}
          >
            {id === "spawn" && "SpawnLocation"}
            {id === "stage1" && "Stage_01"}
            {id === "stage2" && "Stage_02"}
            {id === "checkpoint" && "CheckpointPad"}
          </motion.li>
        ))}
        <li className="px-3 py-0.5 text-neutral-500">ServerScriptService</li>
        <motion.li
          className="px-3 py-0.5 pl-6 text-neutral-400"
          animate={visibleTree.includes("script") ? { opacity: 1, x: 0 } : { opacity: 0.15, x: -8 }}
        >
          ObbyManager
        </motion.li>
        <li className="px-3 py-0.5 text-neutral-500">StarterGui</li>
        <motion.li
          className="px-3 py-0.5 pl-6 text-neutral-400"
          animate={visibleTree.includes("gui") ? { opacity: 1, x: 0 } : { opacity: 0.15, x: -8 }}
        >
          HUD
        </motion.li>
      </ul>
    </aside>
  );
}

export default function Showcase() {
  const sectionRef = useRef(null);
  const inView = useInView(sectionRef, { margin: "-80px 0px -80px 0px", once: true });
  const [visibleTree, setVisibleTree] = useState([]);
  const [visibleParts, setVisibleParts] = useState([]);
  const [logs, setLogs] = useState([{ id: 0, text: "Ready", dim: true }]);
  const [prompt, setPrompt] = useState("");
  const [progress, setProgress] = useState(0);
  const [status, setStatus] = useState("Waiting…");
  const logId = useRef(1);

  useEffect(() => {
    if (!inView) return;
    let cancelled = false;

    async function sleep(ms) {
      return new Promise((r) => setTimeout(r, ms));
    }

    async function cycle() {
      while (!cancelled) {
        setVisibleTree([]);
        setVisibleParts([]);
        setLogs([{ id: logId.current++, text: "Ready", dim: true }]);
        setPrompt("");
        setProgress(0);
        setStatus("Waiting…");

        await sleep(1200);
        if (cancelled || !inView) return;

        for (let i = 0; i <= PROMPT.length; i++) {
          if (cancelled || !inView) return;
          setPrompt(PROMPT.slice(0, i));
          await sleep(28 + Math.random() * 18);
        }
        await sleep(400);
        if (cancelled || !inView) return;
        setStatus("Assembling…");

        for (const step of STEPS) {
          if (cancelled || !inView) return;
          await sleep(650);
          setLogs((prev) => [...prev.slice(-7), { id: logId.current++, text: step.log }]);
          setProgress(step.pct);
          setStatus(step.log);
          if (step.tree.length) setVisibleTree((t) => [...new Set([...t, ...step.tree])]);
          if (step.part !== undefined) setVisibleParts((p) => [...new Set([...p, step.part])]);
        }

        setStatus("Done · 12 instances in your place");
        await sleep(4000);
      }
    }

    cycle();
    return () => { cancelled = true; };
  }, [inView]);

  const panelProps = { logs, prompt, progress, status };

  return (
    <Section
      id="showcase"
      ref={sectionRef}
      className="pb-14 pt-2 sm:pb-20 sm:pt-4"
    >
      <SectionHeading
        label="Demo"
        title="Watch a world come together"
        subtitle="Spawn pads, stages, scripts, and HUD — written into the open place while you watch."
        className="mb-8 sm:mb-10"
      />

      <StudioWindow className="md:hidden">
        <StudioTitleBar />
        <ShowcaseViewport visibleParts={visibleParts} className="h-40" />
        <ShowcasePluginPanel {...panelProps} compact />
      </StudioWindow>

      <StudioWindow className="hidden md:block">
        <StudioTitleBar />
        <div className="grid h-[420px] bg-neutral-900 md:grid-cols-[160px_1fr_260px]">
          <ExplorerPanel visibleTree={visibleTree} />
          <ShowcaseViewport visibleParts={visibleParts} className="min-h-0" />
          <ShowcasePluginPanel {...panelProps} />
        </div>
      </StudioWindow>

      <p className="mt-3 text-center text-xs text-faint sm:mt-4">
        Simulated run — same flow as the docked plugin.
      </p>
    </Section>
  );
}

import { AnimatePresence, motion } from "framer-motion";

export default function ShowcasePluginPanel({ logs, prompt, progress, status, compact = false }) {
  return (
    <aside className="flex min-h-0 flex-col bg-[#09090b] text-xs text-[#fafaf9]">
      <div className="border-b border-white/[0.08] bg-[#111113] px-3 py-3">
        <div className="flex items-start gap-2.5">
          <img src="/icon.png" alt="" width={36} height={36} className="rounded-[10px] border border-white/[0.08]" />
          <div className="min-w-0 flex-1">
            <span className="rounded-full border border-[#ff6b2b]/30 bg-[#ff6b2b]/10 px-1.5 py-0.5 text-[8px] font-medium text-[#ff6b2b]">
              ✦ Studio
            </span>
            <strong className="mt-1 block text-sm font-semibold tracking-tight">AlterGui</strong>
            <small className="text-[10px] text-zinc-500">Write the world. Watch it appear.</small>
          </div>
        </div>
      </div>

      <div className="bg-[#09090b] px-2 py-2">
        <div className="flex gap-0.5 rounded-[10px] border border-white/[0.08] bg-[#18181b] p-1">
          {["Compose", "Activity", "Guide", "Settings"].map((tab) => (
            <span
              key={tab}
              className={`flex-1 rounded-lg py-1.5 text-center text-[8px] font-medium sm:text-[9px] ${
                tab === "Compose" ? "bg-[#111113] text-[#fafaf9]" : "text-zinc-500"
              }`}
            >
              {tab}
            </span>
          ))}
        </div>
      </div>

      <div className="flex gap-1 overflow-x-auto px-2.5 pb-2">
        {["Obby", "Tycoon", "FPS"].map((p) => (
          <span
            key={p}
            className={`shrink-0 rounded-full border px-2 py-0.5 text-[9px] ${
              p === "Obby"
                ? "border-[#ff6b2b]/40 bg-[#ff6b2b]/10 text-[#ff9a6b]"
                : "border-white/[0.08] text-zinc-500"
            }`}
          >
            {p}
          </span>
        ))}
      </div>

      <div
        className={`mx-2 mb-2 shrink-0 overflow-hidden rounded-[12px] border border-white/[0.06] bg-[#111113]/80 p-2.5 text-[10px] leading-relaxed ${
          compact ? "h-[100px]" : "h-[118px]"
        }`}
      >
        <AnimatePresence initial={false}>
          {logs.map((line) => (
            <motion.div
              key={line.id}
              className={line.dim ? "text-zinc-600" : "text-zinc-400"}
              initial={{ opacity: 0, x: -10 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ duration: 0.25 }}
            >
              {line.text}
            </motion.div>
          ))}
        </AnimatePresence>
      </div>

      <div className="mx-2 mb-2 min-h-9 shrink-0 overflow-hidden rounded-[12px] border border-white/[0.08] bg-[#111113] px-2.5 py-2 text-[10px] text-zinc-400">
        <span className="block truncate whitespace-nowrap">
          {prompt}
          <span className="text-[#ff6b2b]">▍</span>
        </span>
      </div>

      <div className="mt-auto shrink-0 border-t border-white/[0.08] bg-[#111113] px-3 py-2 font-mono text-[9px] text-zinc-500">
        <div className="mb-1.5 h-0.5 overflow-hidden rounded-full bg-[#18181b]">
          <motion.div
            className="h-full bg-[#ff6b2b]"
            animate={{ width: `${progress}%` }}
            transition={{ duration: 0.5, ease: [0.22, 1, 0.36, 1] }}
          />
        </div>
        <span className="block truncate">{status}</span>
      </div>
    </aside>
  );
}

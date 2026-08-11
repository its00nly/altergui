import { AnimatePresence, motion } from "framer-motion";

const PARTS = ["floor", "spawn", "plat1", "plat2", "plat3", "pad"];

const PART_CLASS = {
  floor: "w-full h-6 bg-slate-800 bottom-[18%] left-0 rounded-none",
  spawn: "w-12 h-2 bg-emerald-600/90 bottom-[28%] left-[42%]",
  plat1: "w-16 h-3 bg-blue-600/80 bottom-[38%] left-[38%]",
  plat2: "w-14 h-2.5 bg-blue-400/80 bottom-[48%] left-[44%]",
  plat3: "w-[4.5rem] h-3.5 bg-violet-400/90 bottom-[58%] left-[36%]",
  pad: "w-10 h-1.5 bg-amber-500/90 bottom-[66%] left-[46%]",
};

export default function ShowcaseViewport({ visibleParts, className = "" }) {
  return (
    <div className={`relative overflow-hidden bg-[#141414] ${className}`}>
      <div
        className="absolute inset-0 opacity-60"
        style={{
          backgroundImage:
            "linear-gradient(rgba(255,255,255,0.04) 1px, transparent 1px), linear-gradient(90deg, rgba(255,255,255,0.04) 1px, transparent 1px)",
          backgroundSize: "32px 32px",
          transform: "perspective(400px) rotateX(55deg) scale(2.2)",
          transformOrigin: "center 80%",
        }}
      />
      <div className="absolute left-3 top-3 font-mono text-[10px] uppercase tracking-widest text-neutral-600">
        Viewport
      </div>
      <div className="absolute inset-0">
        <AnimatePresence>
          {visibleParts.map((idx) => (
            <motion.div
              key={PARTS[idx]}
              className={`absolute rounded-sm shadow-lg ${PART_CLASS[PARTS[idx]]}`}
              initial={{ opacity: 0, y: -40, scale: 0.5 }}
              animate={{ opacity: 1, y: 0, scale: 1 }}
              transition={{ type: "spring", stiffness: 320, damping: 20 }}
            />
          ))}
        </AnimatePresence>
      </div>
    </div>
  );
}

"use client";
import { motion } from "framer-motion";
import { cn } from "../../lib/utils";

export function WobbleCard({ children, className, containerClassName }) {
  return (
    <motion.div
      whileHover={{ scale: 1.02, rotate: 0.5 }}
      transition={{ type: "spring", stiffness: 260, damping: 18 }}
      className={cn(
        "relative overflow-hidden rounded-2xl border border-neutral-800 bg-neutral-950 p-6",
        containerClassName
      )}
    >
      <div className="pointer-events-none absolute -right-8 -top-8 h-32 w-32 rounded-full bg-violet-500/10 blur-2xl" />
      <div className="pointer-events-none absolute -bottom-8 -left-8 h-28 w-28 rounded-full bg-violet-600/10 blur-2xl" />
      <div className={cn("relative z-10", className)}>{children}</div>
    </motion.div>
  );
}

"use client";
import { motion } from "framer-motion";
import { cn } from "../../lib/utils";

export function LampContainer({ children, className }) {
  return (
    <div className={cn("relative flex min-h-[16rem] flex-col items-center justify-center overflow-hidden bg-neutral-950 w-full z-0 py-8", className)}>
      <div className="relative flex w-full flex-1 scale-y-125 items-center justify-center isolate z-0">
        <motion.div
          initial={{ opacity: 0.5, width: "15rem" }}
          whileInView={{ opacity: 1, width: "30rem" }}
          transition={{ delay: 0.3, duration: 0.8, ease: "easeInOut" }}
          style={{
            backgroundImage: "conic-gradient(var(--conic-position), var(--tw-gradient-stops))",
          }}
          className="absolute inset-auto right-1/2 h-56 overflow-visible w-[30rem] bg-gradient-conic from-violet-500 via-transparent to-transparent text-white [--conic-position:from_70deg_at_center_top]"
        >
          <div className="absolute w-[100%] left-0 bg-neutral-950 h-40 bottom-0 z-20 [mask-image:linear-gradient(to_top,white,transparent)]" />
          <div className="absolute w-40 h-[100%] left-0 bg-neutral-950 bottom-0 z-20 [mask-image:linear-gradient(to_right,white,transparent)]" />
        </motion.div>
        <motion.div
          initial={{ opacity: 0.5, width: "15rem" }}
          whileInView={{ opacity: 1, width: "30rem" }}
          transition={{ delay: 0.3, duration: 0.8, ease: "easeInOut" }}
          style={{
            backgroundImage: "conic-gradient(var(--conic-position), var(--tw-gradient-stops))",
          }}
          className="absolute inset-auto left-1/2 h-56 w-[30rem] bg-gradient-conic from-transparent via-transparent to-violet-500 text-white [--conic-position:from_290deg_at_center_top]"
        >
          <div className="absolute w-40 h-[100%] right-0 bg-neutral-950 bottom-0 z-20 [mask-image:linear-gradient(to_left,white,transparent)]" />
          <div className="absolute w-[100%] right-0 bg-neutral-950 h-40 bottom-0 z-20 [mask-image:linear-gradient(to_top,white,transparent)]" />
        </motion.div>
        <div className="absolute top-1/2 h-48 w-full translate-y-12 scale-x-150 bg-neutral-950 blur-2xl" />
        <div className="absolute inset-auto z-50 h-36 w-[28rem] -translate-y-1/2 rounded-full bg-violet-500 opacity-40 blur-3xl" />
        <div className="absolute inset-auto z-50 h-0.5 w-[30rem] -translate-y-[7rem] bg-violet-400" />
      </div>
      <div className="relative z-50 flex -translate-y-24 flex-col items-center px-5">{children}</div>
    </div>
  );
}

export function SectionHeading({ label, title, subtitle, className }) {
  return (
    <div className={cn("text-center max-w-3xl mx-auto", className)}>
      {label && (
        <p className="text-xs font-mono uppercase tracking-widest text-violet-400 mb-3">{label}</p>
      )}
      {title && (
        <h2 className="text-3xl md:text-4xl font-bold tracking-tight text-neutral-100">{title}</h2>
      )}
      {subtitle && (
        <p className="mt-4 text-neutral-400 text-sm md:text-base leading-relaxed">{subtitle}</p>
      )}
    </div>
  );
}

"use client";
import { cn } from "../../lib/utils";

/** Radial glow that follows pointer — Aceternity-style card spotlight */
export function GlowingEffect({ className, children, disabled = false }) {
  return (
    <div
      className={cn(
        "group relative rounded-2xl border border-neutral-800 bg-neutral-950 p-px",
        className
      )}
    >
      {!disabled && (
        <div
          className="pointer-events-none absolute -inset-px rounded-[inherit] opacity-0 transition duration-500 group-hover:opacity-100"
          style={{
            background:
              "radial-gradient(600px circle at var(--mouse-x, 50%) var(--mouse-y, 50%), rgba(124, 58, 237, 0.15), transparent 40%)",
          }}
        />
      )}
      <div
        className="relative rounded-[inherit] bg-neutral-950"
        onMouseMove={(e) => {
          const rect = e.currentTarget.getBoundingClientRect();
          e.currentTarget.parentElement?.style.setProperty("--mouse-x", `${e.clientX - rect.left}px`);
          e.currentTarget.parentElement?.style.setProperty("--mouse-y", `${e.clientY - rect.top}px`);
        }}
      >
        {children}
      </div>
    </div>
  );
}

/** Soft animated mesh gradient backdrop for section dividers */
export function BackgroundGradientAnimation({ className }) {
  return (
    <div
      className={cn(
        "pointer-events-none absolute inset-0 overflow-hidden opacity-30",
        className
      )}
      aria-hidden="true"
    >
      <div className="absolute -left-1/4 top-0 h-[420px] w-[420px] rounded-full bg-violet-600/20 blur-[100px] animate-pulse" />
      <div
        className="absolute -right-1/4 bottom-0 h-[380px] w-[380px] rounded-full bg-violet-900/25 blur-[90px] animate-pulse"
        style={{ animationDelay: "1.2s" }}
      />
    </div>
  );
}

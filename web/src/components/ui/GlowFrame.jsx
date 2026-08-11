import { cn } from "../../lib/utils";

/** Accent glow frame for product previews */
export default function GlowFrame({ children, className }) {
  return (
    <div className={cn("relative", className)}>
      <div
        className="magic-glow pointer-events-none absolute -inset-1 rounded-[1.4rem] bg-gradient-to-br from-accent/50 via-accent/10 to-transparent opacity-50 blur-md dark:opacity-70 sm:opacity-70 sm:dark:opacity-90"
        aria-hidden="true"
      />
      <div className="relative rounded-2xl border border-border/80 bg-surface/95 p-1.5 shadow-2xl sm:p-2">
        {children}
      </div>
    </div>
  );
}

import { cn } from "../lib/utils";

export default function Logo({ size = 28, className, showRing = true }) {
  return (
    <span className={cn("relative inline-flex shrink-0", className)}>
      {showRing && (
        <span
          className="absolute -inset-0.5 rounded-lg bg-violet-500/20 blur-sm"
          aria-hidden="true"
        />
      )}
      <img
        src="/icon.png"
        alt=""
        width={size}
        height={size}
        className="relative rounded-lg"
      />
    </span>
  );
}

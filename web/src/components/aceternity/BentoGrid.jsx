"use client";
import { cn } from "../../lib/utils";

export function BentoGrid({ className, children }) {
  return (
    <div className={cn("grid md:auto-rows-[18rem] grid-cols-1 md:grid-cols-3 gap-4 max-w-7xl mx-auto", className)}>
      {children}
    </div>
  );
}

export function BentoGridItem({
  className,
  title,
  description,
  header,
  icon,
  span = "",
}) {
  return (
    <div
      className={cn(
        "group/bento row-span-1 rounded-xl border border-neutral-800 bg-neutral-950 p-4",
        "transition duration-200 hover:border-violet-500/40 hover:shadow-[0_0_24px_rgba(124,58,237,0.08)]",
        "justify-between flex flex-col space-y-4",
        span,
        className
      )}
    >
      {header}
      <div className="transition duration-200 group-hover/bento:translate-x-1">
        {icon}
        <div className="mt-2 mb-2 font-sans font-bold text-neutral-200">{title}</div>
        <div className="font-sans text-sm font-normal text-neutral-400">{description}</div>
      </div>
    </div>
  );
}

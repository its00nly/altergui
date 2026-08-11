import { cn } from "../lib/utils";

/** Roblox Studio chrome — always dark, independent of site light/dark theme */
export function StudioWindow({ children, className }) {
  return (
    <div className={cn("studio-window overflow-hidden rounded-2xl", className)}>{children}</div>
  );
}

export function StudioTitleBar({ title = "Roblox Studio — Place1" }) {
  return (
    <div className="studio-titlebar flex items-center gap-2 px-3 py-2.5 sm:px-4">
      <span className="h-2.5 w-2.5 shrink-0 rounded-full bg-[#ff5f57]" />
      <span className="h-2.5 w-2.5 shrink-0 rounded-full bg-[#febc2e]" />
      <span className="h-2.5 w-2.5 shrink-0 rounded-full bg-[#28c840]" />
      <span className="ml-1 truncate font-mono text-[10px] text-neutral-500 sm:ml-2 sm:text-[11px]">
        {title}
      </span>
    </div>
  );
}

export function StudioTerminal({ label, children, className }) {
  return (
    <div className={cn("studio-terminal overflow-hidden rounded-2xl", className)}>
      {label && (
        <div className="border-b border-white/10 px-4 py-2.5 font-mono text-[10px] text-neutral-500">
          {label}
        </div>
      )}
      <div className="p-4 text-sm leading-relaxed text-neutral-300 sm:p-5">{children}</div>
    </div>
  );
}

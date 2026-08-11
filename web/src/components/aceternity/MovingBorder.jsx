import { cn } from "../../lib/utils";

export function MovingBorder({ children, className, containerClassName, as: Component = "a", ...props }) {
  return (
    <Component
      className={cn(
        "relative inline-flex overflow-hidden rounded-full p-[1px] focus:outline-none focus:ring-2 focus:ring-violet-400 focus:ring-offset-2 focus:ring-offset-neutral-950",
        containerClassName
      )}
      {...props}
    >
      <span className="absolute inset-[-1000%] animate-[spin_2.5s_linear_infinite] bg-[conic-gradient(from_90deg_at_50%_50%,#7c3aed_0%,#171717_50%,#7c3aed_100%)]" />
      <span
        className={cn(
          "inline-flex h-full w-full cursor-pointer items-center justify-center rounded-full bg-neutral-950 px-6 py-2.5 text-sm font-semibold text-white backdrop-blur-3xl gap-2",
          className
        )}
      >
        {children}
      </span>
    </Component>
  );
}

export function HoverBorderGradient({ children, containerClassName, className, as: Tag = "div", ...props }) {
  return (
    <Tag
      className={cn(
        "group relative flex rounded-2xl border border-neutral-800 bg-neutral-950 p-px transition duration-300 hover:border-neutral-700 overflow-hidden",
        containerClassName
      )}
      {...props}
    >
      <span className="absolute inset-0 opacity-0 transition duration-500 group-hover:opacity-100 bg-[radial-gradient(circle_at_50%_120%,rgba(124,58,237,0.12),transparent_55%)]" />
      <div className={cn("relative z-10 w-full rounded-[inherit] bg-neutral-950/95 p-6", className)}>{children}</div>
    </Tag>
  );
}

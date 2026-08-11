import { cn } from "../../lib/utils";

export default function SectionHeading({ label, title, subtitle, className, align = "center", large = false }) {
  return (
    <div className={cn("mx-auto max-w-3xl", align === "center" ? "text-center" : "text-left", className)}>
      {label && (
        <p className="mb-3 text-xs font-semibold uppercase tracking-[0.14em] text-accent">
          {label}
        </p>
      )}
      {title && (
        <h2
          className={cn(
            "display-title text-balance",
            large
              ? "text-[1.875rem] sm:text-4xl md:text-[2.875rem]"
              : "text-[1.75rem] sm:text-3xl md:text-[2.75rem] md:leading-[1.1] md:tracking-[-0.04em]"
          )}
        >
          {title}
        </h2>
      )}
      {subtitle && (
        <p className={cn("prose-muted mt-4 max-w-2xl", align === "center" && "mx-auto")}>{subtitle}</p>
      )}
    </div>
  );
}

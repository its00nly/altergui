import { cn } from "../../lib/utils";

export default function Card({ children, className, hover = false, featured = false }) {
  return (
    <article
      className={cn(
        "rounded-2xl border border-border bg-surface p-6 shadow-sm transition",
        hover && "hover:-translate-y-0.5 hover:border-border-strong hover:shadow-md dark:hover:border-accent/20 dark:hover:shadow-accent/5",
        featured && "relative border-accent/30 bg-gradient-to-b from-surface to-surface-2/80 shadow-lg ring-1 ring-accent/15",
        className
      )}
    >
      {children}
    </article>
  );
}

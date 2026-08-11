import { cn } from "../../lib/utils";

export function PrimaryButton({ href, children, className, onClick, download }) {
  const cls = cn(
    "inline-flex min-h-11 items-center justify-center rounded-xl bg-accent px-5 py-2.5 text-sm font-semibold text-accent-fg shadow-[0_1px_2px_var(--shadow),0_4px_16px_-4px_rgba(224,74,0,0.35)] transition hover:bg-accent-hover active:scale-[0.98] dark:shadow-[0_1px_2px_var(--shadow),0_4px_20px_-4px_rgba(255,107,43,0.25)]",
    className
  );
  if (href) {
    return (
      <a href={href} className={cls} onClick={onClick} download={download || undefined}>
        {children}
      </a>
    );
  }
  return (
    <button type="button" className={cls} onClick={onClick}>
      {children}
    </button>
  );
}

export function SecondaryButton({ href, children, className, onClick }) {
  const cls = cn(
    "inline-flex min-h-11 items-center justify-center rounded-xl border border-border-strong bg-surface/60 px-5 py-2.5 text-sm font-medium text-ink backdrop-blur-sm transition hover:border-accent/30 hover:bg-surface-2 active:scale-[0.98]",
    className
  );
  if (href) {
    return (
      <a href={href} className={cls} onClick={onClick}>
        {children}
      </a>
    );
  }
  return (
    <button type="button" className={cls} onClick={onClick}>
      {children}
    </button>
  );
}

export function TextLink({ href, children, className }) {
  return (
    <a
      href={href}
      className={cn("text-sm font-medium text-accent transition hover:underline underline-offset-4", className)}
    >
      {children}
    </a>
  );
}

import { cn } from "../lib/utils";

export default function CodeBlock({ lang, children, title }) {
  async function copy() {
    try {
      await navigator.clipboard.writeText(children);
    } catch { /* ignore */ }
  }

  return (
    <div className="docs-code group relative overflow-hidden rounded-xl border border-border bg-terminal shadow-lg">
      {(title || lang) && (
        <div className="flex items-center justify-between border-b border-white/10 px-4 py-2 font-mono text-[10px] text-terminal-muted">
          <span>{title || lang}</span>
          <button
            type="button"
            onClick={copy}
            className="rounded-md px-2 py-1 opacity-0 transition hover:bg-white/10 hover:text-terminal-fg group-hover:opacity-100"
          >
            Copy
          </button>
        </div>
      )}
      <pre className="overflow-x-auto p-4 font-mono text-xs leading-relaxed text-terminal-fg sm:text-sm">
        <code>{children}</code>
      </pre>
    </div>
  );
}

export function Callout({ variant = "info", title, children }) {
  const styles = {
    tip: "border-accent/30 bg-accent-soft/50",
    warn: "border-amber-500/30 bg-amber-500/10",
    info: "border-border bg-surface-2/80",
  };
  return (
    <aside className={cn("rounded-xl border p-4", styles[variant] ?? styles.info)}>
      {title && <p className="text-sm font-semibold text-ink">{title}</p>}
      <p className={cn("text-sm leading-relaxed text-muted-fg", title && "mt-1")}>{children}</p>
    </aside>
  );
}

export function DocRenderer({ sections }) {
  return (
    <div className="docs-prose space-y-6">
      {sections.map((block, i) => {
        switch (block.type) {
          case "lead":
            return (
              <p key={i} className="text-lg leading-relaxed text-muted-fg md:text-xl md:leading-relaxed">
                {block.text}
              </p>
            );
          case "h2":
            return (
              <h2 key={i} id={block.id} className="docs-h2 scroll-mt-24 pt-4 text-xl font-semibold tracking-tight text-ink md:text-2xl">
                {block.text}
              </h2>
            );
          case "p":
            return <p key={i} className="text-sm leading-relaxed text-muted-fg md:text-base md:leading-relaxed">{block.text}</p>;
          case "code":
            return <CodeBlock key={i} lang={block.lang} title={block.title}>{block.text}</CodeBlock>;
          case "callout":
            return <Callout key={i} variant={block.variant} title={block.title}>{block.text}</Callout>;
          case "list":
            return (
              <ul key={i} className="space-y-2 pl-5 text-sm text-muted-fg md:text-base">
                {block.items.map((item) => (
                  <li key={item} className="list-disc leading-relaxed">{item}</li>
                ))}
              </ul>
            );
          case "steps":
            return (
              <ol key={i} className="space-y-3">
                {block.items.map((step, j) => (
                  <li key={step.title} className="flex gap-4 rounded-xl border border-border bg-surface/60 p-4">
                    <span className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-accent-soft font-mono text-sm font-semibold text-accent">
                      {j + 1}
                    </span>
                    <div>
                      <p className="font-medium text-ink">{step.title}</p>
                      <p className="mt-1 text-sm leading-relaxed text-muted-fg">{step.body}</p>
                    </div>
                  </li>
                ))}
              </ol>
            );
          case "grid":
            return (
              <div key={i} className="grid gap-3 sm:grid-cols-2">
                {block.items.map((item) => (
                  <div key={item.title} className="rounded-xl border border-border bg-surface/80 p-4">
                    <p className="font-medium text-ink">{item.title}</p>
                    <p className="mt-1 text-sm leading-relaxed text-muted-fg">{item.body}</p>
                  </div>
                ))}
              </div>
            );
          case "table":
            return (
              <div key={i} className="overflow-x-auto rounded-xl border border-border">
                <table className="w-full min-w-[480px] text-sm">
                  <thead>
                    <tr className="border-b border-border bg-surface-2/80 text-left text-xs text-faint">
                      {block.headers.map((h) => (
                        <th key={h} className="p-3 font-medium">{h}</th>
                      ))}
                    </tr>
                  </thead>
                  <tbody>
                    {block.rows.map((row) => (
                      <tr key={row[0]} className="border-b border-border last:border-0">
                        {row.map((cell) => (
                          <td key={cell} className="p-3 text-muted-fg">{cell}</td>
                        ))}
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            );
          default:
            return null;
        }
      })}
    </div>
  );
}

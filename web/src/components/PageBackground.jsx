export default function PageBackground() {
  return (
    <div className="pointer-events-none fixed inset-0 -z-10 overflow-hidden" aria-hidden="true">
      <div className="absolute inset-0 bg-canvas" />
      <div className="absolute inset-0 bg-grid opacity-[0.35] dark:opacity-[0.12]" />
      <div className="absolute inset-0 bg-noise opacity-[0.022] dark:opacity-[0.035]" />
      <div className="absolute -left-[25%] top-[-15%] h-[560px] w-[560px] rounded-full bg-accent/[0.09] blur-[110px] dark:bg-accent/20" />
      <div className="absolute -right-[10%] top-[15%] h-[500px] w-[500px] rounded-full bg-ink/[0.03] blur-[120px] dark:bg-white/[0.03]" />
      <div className="absolute bottom-[-5%] left-[25%] h-[420px] w-[420px] rounded-full bg-accent/[0.05] blur-[100px] dark:bg-accent/10" />
      <div className="magic-orb absolute left-[8%] top-[35%] h-1 w-1 rounded-full bg-accent/60 blur-[1px]" />
      <div className="magic-orb absolute right-[12%] top-[55%] h-1.5 w-1.5 rounded-full bg-accent/40 blur-[1px]" style={{ animationDelay: "2s" }} />
      <div className="magic-orb absolute left-[45%] top-[18%] h-1 w-1 rounded-full bg-accent/30 blur-[1px]" style={{ animationDelay: "4s" }} />
    </div>
  );
}

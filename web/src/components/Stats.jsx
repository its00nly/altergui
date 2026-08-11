import { STATS } from "../siteConfig";

export default function Stats() {
  return (
    <section className="border-y border-[rgba(38,37,30,0.08)] px-4 py-8 sm:px-6 sm:py-10">
      <div className="mx-auto grid max-w-[1300px] grid-cols-2 gap-px overflow-hidden rounded-lg border border-[rgba(38,37,30,0.08)] bg-[rgba(38,37,30,0.08)] lg:grid-cols-4">
        {STATS.map((s) => (
          <div key={s.label} className="bg-[#f7f7f4] px-4 py-4 sm:px-6 sm:py-5">
            <div className="text-xl font-normal tabular-nums tracking-tight text-[#26251e] sm:text-2xl">{s.value}</div>
            <div className="mt-1 text-[11px] text-[rgba(38,37,30,0.45)] sm:text-xs">{s.label}</div>
          </div>
        ))}
      </div>
    </section>
  );
}

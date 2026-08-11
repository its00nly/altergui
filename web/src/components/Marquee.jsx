import { InfiniteMovingCards } from "./aceternity/InfiniteMovingCards";

const MOMENTS = [
  "Stages appear",
  "Scripts compile",
  "HUD lights up",
  "Checkpoints glow",
  "World takes shape",
  "Menus slide in",
  "Atmosphere settles",
  "Props land in place",
  "Teams spawn in",
  "Finish line gleams",
];

export default function Marquee() {
  return (
    <section className="section-alt py-4" aria-hidden="true">
      <InfiniteMovingCards items={MOMENTS.map((name) => ({ name }))} direction="left" speed="slow" />
    </section>
  );
}

import { useEffect, useState } from "react";
import { PrimaryButton } from "./ui/Button";
import { cn } from "../lib/utils";

export default function MobileStickyCTA() {
  const [visible, setVisible] = useState(false);

  useEffect(() => {
    const hero = document.getElementById("hero-cta-anchor");
    const install = document.getElementById("install");
    if (!hero && !install) return;

    const targets = [hero, install].filter(Boolean);
    const visibleMap = new Map(targets.map((el) => [el, false]));

    function update() {
      const installVisible = install ? visibleMap.get(install) : false;
      const heroVisible = hero ? visibleMap.get(hero) : false;
      setVisible(!installVisible && !heroVisible);
    }

    const observer = new IntersectionObserver(
      (entries) => {
        for (const entry of entries) {
          visibleMap.set(entry.target, entry.isIntersecting);
        }
        update();
      },
      { rootMargin: "0px 0px -72px 0px", threshold: 0.12 }
    );

    for (const el of targets) observer.observe(el);
    return () => observer.disconnect();
  }, []);

  return (
    <div
      className={cn(
        "fixed inset-x-0 bottom-0 z-40 border-t border-border bg-canvas/95 px-4 py-3 shadow-[0_-8px_32px_var(--shadow)] backdrop-blur-xl transition-[transform,opacity] duration-300 ease-out md:hidden supports-[padding:max(0px)]:pb-[max(0.75rem,env(safe-area-inset-bottom))]",
        visible ? "translate-y-0 opacity-100" : "pointer-events-none translate-y-full opacity-0"
      )}
      aria-hidden={!visible}
    >
      <PrimaryButton href="#install" className="w-full justify-center shadow-sm">
        Download for Studio
      </PrimaryButton>
    </div>
  );
}

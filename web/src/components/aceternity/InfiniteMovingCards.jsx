"use client";
import { useEffect, useRef, useState } from "react";
import { cn } from "../../lib/utils";

export function InfiniteMovingCards({ items, direction = "left", speed = "slow", pauseOnHover = true, className }) {
  const scrollerRef = useRef(null);
  const [start, setStart] = useState(false);

  useEffect(() => {
    if (!scrollerRef.current) return;
    const scroller = scrollerRef.current;
    const clone = scroller.innerHTML;
    scroller.innerHTML = scroller.innerHTML + clone;
    setStart(true);
  }, [items]);

  const speedMap = { fast: "20s", normal: "40s", slow: "70s" };

  return (
    <div
      className={cn(
        "scroller relative z-20 w-full overflow-hidden [mask-image:linear-gradient(to_right,transparent,white_12%,white_88%,transparent)]",
        className
      )}
    >
      <ul
        ref={scrollerRef}
        className={cn(
          "flex w-max min-w-full shrink-0 flex-nowrap gap-8 py-3 px-4",
          start && "animate-scroll",
          pauseOnHover && "hover:[animation-play-state:paused]",
          direction === "right" && "[animation-direction:reverse]"
        )}
        style={{ "--animation-duration": speedMap[speed] || speedMap.slow }}
      >
        {items.map((item, idx) => (
          <li
            key={`${item.name}-${idx}`}
            className="shrink-0 rounded-full border border-border bg-surface/80 px-3 py-1 text-xs text-muted-fg"
          >
            {item.name}
          </li>
        ))}
      </ul>
    </div>
  );
}

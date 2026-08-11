"use client";
import { createContext, useContext, useRef, useState } from "react";
import { cn } from "../../lib/utils";

const MouseEnterContext = createContext(undefined);

export function CardContainer({ className, children }) {
  const containerRef = useRef(null);
  const [entered, setEntered] = useState(false);

  const handleMouseMove = (e) => {
    if (!containerRef.current) return;
    const rect = containerRef.current.getBoundingClientRect();
    const x = e.clientX - rect.left;
    const y = e.clientY - rect.top;
    containerRef.current.style.setProperty("--mouse-x", `${x}px`);
    containerRef.current.style.setProperty("--mouse-y", `${y}px`);
  };

  return (
    <MouseEnterContext.Provider value={[entered, setEntered]}>
      <div
        ref={containerRef}
        onMouseEnter={() => setEntered(true)}
        onMouseLeave={() => setEntered(false)}
        onMouseMove={handleMouseMove}
        className={cn("relative group/card", className)}
        style={{ perspective: "1000px" }}
      >
        {children}
      </div>
    </MouseEnterContext.Provider>
  );
}

export function CardBody({ className, children }) {
  const [entered] = useContext(MouseEnterContext) || [false];

  return (
    <div
      className={cn(
        "h-full w-full rounded-xl border border-neutral-800 bg-neutral-950 p-6 transition duration-200",
        entered && "border-violet-500/30 shadow-[0_0_30px_rgba(124,58,237,0.12)]",
        className
      )}
      style={{
        transform: entered ? "rotateX(2deg) rotateY(-2deg)" : "rotateX(0deg) rotateY(0deg)",
        transition: "transform 0.15s ease-out",
      }}
    >
      {children}
    </div>
  );
}

export function CardItem({ as: Tag = "div", className, children, ...props }) {
  return (
    <Tag className={cn("", className)} {...props}>
      {children}
    </Tag>
  );
}

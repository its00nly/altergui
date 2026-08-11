"use client";
import { useEffect, useState } from "react";
import { cn } from "../../lib/utils";

export function SparklesCore({ id, className, background, minSize = 0.4, maxSize = 1, particleDensity = 800, particleColor = "#a78bfa" }) {
  const [particles, setParticles] = useState([]);

  useEffect(() => {
    const generated = Array.from({ length: particleDensity / 40 }, (_, i) => ({
      id: i,
      x: Math.random() * 100,
      y: Math.random() * 100,
      size: Math.random() * (maxSize - minSize) + minSize,
      duration: Math.random() * 2 + 2,
      delay: Math.random() * 2,
    }));
    setParticles(generated);
  }, [maxSize, minSize, particleDensity]);

  return (
    <div className={cn("absolute inset-0 overflow-hidden", className)} style={{ background }}>
      {particles.map((p) => (
        <span
          key={`${id}-${p.id}`}
          className="absolute rounded-full opacity-0 animate-sparkle"
          style={{
            left: `${p.x}%`,
            top: `${p.y}%`,
            width: p.size,
            height: p.size,
            background: particleColor,
            animationDuration: `${p.duration}s`,
            animationDelay: `${p.delay}s`,
          }}
        />
      ))}
    </div>
  );
}

export function Meteors({ number = 20, className }) {
  const meteors = Array.from({ length: number }, (_, i) => ({
    id: i,
    left: `${Math.floor(Math.random() * 800 - 400)}px`,
    delay: `${Math.random() * 0.6 + 0.2}s`,
    duration: `${Math.floor(Math.random() * 8 + 2)}s`,
  }));

  return (
    <div className={cn("absolute inset-0 overflow-hidden pointer-events-none", className)} aria-hidden="true">
      {meteors.map((m) => (
        <span
          key={m.id}
          className="animate-meteor absolute top-1/2 h-0.5 w-0.5 rotate-[215deg] rounded-[9999px] bg-slate-500 shadow-[0_0_0_1px_#ffffff10]"
          style={{
            top: 0,
            left: m.left,
            animationDelay: m.delay,
            animationDuration: m.duration,
          }}
        >
          <span className="pointer-events-none absolute top-1/2 -z-10 h-px w-[50px] -translate-y-1/2 bg-gradient-to-r from-violet-500 to-transparent" />
        </span>
      ))}
    </div>
  );
}

export function BackgroundBeams({ className }) {
  const paths = [
    "M-380 -189C-380 -189 -312 216 152 343C616 470 684 875 684 875",
    "M-373 -197C-373 -197 -305 208 159 335C623 462 691 867 691 867",
    "M-390 -181C-390 -181 -322 224 142 351C606 478 674 883 674 883",
  ];

  return (
    <div className={cn("absolute inset-0 flex items-center justify-center [mask-image:radial-gradient(ellipse_at_center,transparent_20%,black)]", className)}>
      <svg className="pointer-events-none absolute h-full w-full" width="100%" height="100%" viewBox="0 0 696 316" fill="none" xmlns="http://www.w3.org/2000/svg">
        {paths.map((path, i) => (
          <path
            key={i}
            d={path}
            stroke={`url(#beam-gradient-${i})`}
            strokeOpacity="0.25"
            className="animate-beam"
            style={{ animationDelay: `${i * 0.5}s` }}
          />
        ))}
        <defs>
          {paths.map((_, i) => (
            <linearGradient key={i} id={`beam-gradient-${i}`} x1="0%" y1="0%" x2="100%" y2="0%">
              <stop stopColor="#7c3aed" stopOpacity="0" />
              <stop stopColor="#7c3aed" />
              <stop offset="100%" stopColor="#a78bfa" stopOpacity="0" />
            </linearGradient>
          ))}
        </defs>
      </svg>
    </div>
  );
}

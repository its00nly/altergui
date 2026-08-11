const CANVAS = 48;

const node = (x, y, r) => ({ x, y, r });

const GLYPHS = [
  // Speck: tiny diamond + mirrored C-curves
  {
    paths: [
      "M24 17 L28 24 L24 31 L20 24 Z",
      "M10 21 Q6 24 10 27",
      "M38 21 Q42 24 38 27",
    ],
    nodes: [node(10, 21, 2), node(10, 27, 2), node(38, 21, 2), node(38, 27, 2)],
  },
  // Micro: single flowing S
  {
    paths: ["M12 15 C30 11 18 33 36 29"],
    nodes: [node(12, 15, 2.5), node(36, 29, 2.5)],
  },
  // Small: soft triangle
  {
    paths: [
      "M24 12 Q32 22 38 36",
      "M38 36 Q24 32 10 36",
      "M10 36 Q16 22 24 12",
    ],
    nodes: [node(24, 12, 2), node(38, 36, 2), node(10, 36, 2)],
  },
  // Medium: rounded pill frame
  {
    paths: [
      "M12 24 Q12 14 24 14 Q36 14 36 24",
      "M36 24 Q36 34 24 34 Q12 34 12 24",
    ],
    nodes: [node(24, 14, 2), node(36, 24, 2), node(24, 34, 2), node(12, 24, 2)],
  },
  // Heavy: pill + inner swoosh
  {
    paths: [
      "M12 24 Q12 14 24 14 Q36 14 36 24",
      "M36 24 Q36 34 24 34 Q12 34 12 24",
      "M12 24 C18 20 30 28 36 24",
    ],
    nodes: [node(24, 14, 2), node(36, 24, 2), node(24, 34, 2), node(12, 24, 2)],
  },
  // Large: smooth serpentine
  {
    paths: ["M10 13 C22 13 22 25 34 25 C34 37 18 37 38 37"],
    nodes: [node(10, 13, 2.5), node(34, 25, 2), node(18, 37, 2), node(38, 37, 2.5)],
  },
  // Vast: serpentine + small branch
  {
    paths: [
      "M10 12 C22 12 22 24 34 24 C34 36 16 36 38 36",
      "M22 24 Q16 20 14 24",
    ],
    nodes: [node(10, 12, 2), node(34, 24, 2), node(16, 36, 2), node(38, 36, 2), node(14, 24, 2)],
  },
];

export function getTierGlyph(complexity) {
  const index = Math.max(1, Math.min(complexity, GLYPHS.length)) - 1;
  return GLYPHS[index];
}

export default function TierGridIcon({ complexity, color, active, className }) {
  const glyph = getTierGlyph(complexity);
  const opacity = active ? 1 : 0.55;

  return (
    <svg
      className={className}
      width={CANVAS}
      height={CANVAS}
      viewBox={`0 0 ${CANVAS} ${CANVAS}`}
      fill="none"
      aria-hidden
      style={{ display: "block", opacity }}
    >
      {glyph.paths.map((d, i) => (
        <path
          key={`p-${i}`}
          d={d}
          stroke={color}
          strokeWidth={1.5}
          strokeLinecap="round"
          strokeLinejoin="round"
        />
      ))}
      {glyph.nodes.map((n, i) => (
        <circle key={`n-${i}`} cx={n.x} cy={n.y} r={n.r} fill={color} />
      ))}
    </svg>
  );
}

export { CANVAS as TIER_GRID_CANVAS };

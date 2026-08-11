import { createContext, useContext, useRef } from "react";
import {
  useScroll,
  useSpring,
  useTransform,
  motion,
  MotionConfig,
} from "framer-motion";
import { useMediaQuery } from "../hooks/useMediaQuery";

const ScrollCtx = createContext(null);

/** Shared spring — scroll-linked motion eases in/out instead of stepping */
const SCROLL_SPRING = { stiffness: 90, damping: 28, mass: 0.6, restDelta: 0.0008 };

export function usePageScroll() {
  const ctx = useContext(ScrollCtx);
  if (!ctx) throw new Error("usePageScroll outside ScrollProvider");
  return ctx;
}

export function useSmoothScrollProgress(target, offset) {
  const { scrollYProgress } = useScroll({ target, offset });
  return useSpring(scrollYProgress, SCROLL_SPRING);
}

function ScrollEngine({ children }) {
  const { scrollY, scrollYProgress } = useScroll();
  const smoothY = useSpring(scrollY, SCROLL_SPRING);
  const smoothProgress = useSpring(scrollYProgress, SCROLL_SPRING);

  return (
    <ScrollCtx.Provider
      value={{
        scrollY: smoothY,
        scrollYProgress: smoothProgress,
        rawScrollYProgress: scrollYProgress,
      }}
    >
      {children}
    </ScrollCtx.Provider>
  );
}

export default function ScrollProvider({ children }) {
  return (
    <MotionConfig transition={{ type: "spring", stiffness: 300, damping: 32 }}>
      <ScrollEngine>{children}</ScrollEngine>
    </MotionConfig>
  );
}

/** Light opacity fade — disabled on mobile for smoother scrolling */
export function FadeIn({ children, className = "" }) {
  const isMobile = useMediaQuery("(max-width: 767px)");
  const ref = useRef(null);
  const progress = useSmoothScrollProgress(ref, ["start 0.92", "start 0.55"]);
  const opacity = useTransform(progress, [0, 1], [0, 1]);

  if (isMobile) {
    return <div className={className}>{children}</div>;
  }

  return (
    <motion.div ref={ref} className={className} style={{ opacity }}>
      {children}
    </motion.div>
  );
}

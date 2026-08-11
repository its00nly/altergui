"use client";
import { useEffect, useId, useState } from "react";
import { motion, stagger, useAnimate } from "framer-motion";
import { cn } from "../../lib/utils";

export function TextGenerateEffect({ words, className, filter = true, duration = 0.45 }) {
  const [scope, animate] = useAnimate();
  const wordsArray = words.split(" ");

  useEffect(() => {
    animate(
      "span",
      { opacity: 1, filter: filter ? "blur(0px)" : "none" },
      { duration, delay: stagger(0.12) }
    );
  }, [animate, duration, filter, words]);

  return (
    <div className={cn("font-bold tracking-tight", className)}>
      <motion.div ref={scope}>
        {wordsArray.map((word, idx) => (
          <motion.span
            key={`${word}-${idx}`}
            className="opacity-0"
            style={{ filter: filter ? "blur(8px)" : "none" }}
          >
            {word}{" "}
          </motion.span>
        ))}
      </motion.div>
    </div>
  );
}

export function TypewriterEffect({ words, className, cursorClassName }) {
  const id = useId();
  const [index, setIndex] = useState(0);
  const [subIndex, setSubIndex] = useState(0);
  const [blink, setBlink] = useState(true);
  const [reverse, setReverse] = useState(false);

  useEffect(() => {
    if (index >= words.length) return undefined;
    if (subIndex === words[index].length + 1 && !reverse) {
      const timeout = setTimeout(() => setReverse(true), 1400);
      return () => clearTimeout(timeout);
    }
    if (subIndex === 0 && reverse) {
      setReverse(false);
      setIndex((i) => (i + 1) % words.length);
      return undefined;
    }
    const timeout = setTimeout(
      () => setSubIndex((s) => s + (reverse ? -1 : 1)),
      reverse ? 40 : subIndex === words[index].length ? 120 : 70
    );
    return () => clearTimeout(timeout);
  }, [index, reverse, subIndex, words]);

  useEffect(() => {
    const blinkInterval = setInterval(() => setBlink((b) => !b), 500);
    return () => clearInterval(blinkInterval);
  }, []);

  return (
    <div className={cn("text-base font-normal", className)}>
      <span>{`${words[index % words.length].substring(0, subIndex)}`}</span>
      <span
        className={cn(
          "inline-block rounded-sm bg-violet-500 w-[2px] h-5 ml-1 align-middle",
          blink ? "opacity-100" : "opacity-0",
          cursorClassName
        )}
      />
    </div>
  );
}

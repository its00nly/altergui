import { forwardRef } from "react";
import { cn } from "../../lib/utils";

/** Consistent section shell — same padding, width, scroll offset everywhere */
const Section = forwardRef(function Section(
  { id, children, className, alt = false, innerClassName },
  ref
) {
  return (
    <section
      id={id}
      ref={ref}
      className={cn(
        "scroll-mt-16 section-pad",
        alt && "section-alt",
        className
      )}
    >
      <div className={cn("mx-auto max-w-[1300px]", innerClassName)}>{children}</div>
    </section>
  );
});

export default Section;

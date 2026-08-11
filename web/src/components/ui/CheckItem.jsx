export default function CheckItem({ children }) {
  return (
    <li className="flex gap-2.5 text-sm text-muted-fg">
      <svg
        className="mt-0.5 h-4 w-4 shrink-0 text-accent"
        viewBox="0 0 16 16"
        fill="none"
        aria-hidden="true"
      >
        <path
          d="M3.5 8.5L6.5 11.5L12.5 4.5"
          stroke="currentColor"
          strokeWidth="1.5"
          strokeLinecap="round"
          strokeLinejoin="round"
        />
      </svg>
      <span>{children}</span>
    </li>
  );
}

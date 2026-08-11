export default function Backdrop() {
  return (
    <div className="cursor-backdrop" aria-hidden="true">
      <div className="cursor-orb cursor-orb-a" />
      <div className="cursor-orb cursor-orb-b" />
      <div className="cursor-grid" />
    </div>
  );
}

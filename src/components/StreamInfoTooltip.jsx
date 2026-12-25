import { useEffect, useId, useRef, useState } from 'react';
import './StreamInfoTooltip.css';

export const STREAM_TERMINOLOGY_DISCLAIMER =
  'PCM and PCB here are simplified labels for Physics-Chemistry-Maths and Physics-Chemistry-Biology combinations. Exact subject groupings and names (e.g., PCMB, PCMC) vary by school board and state — confirm the exact combination your school offers.';

export default function StreamInfoTooltip({
  text = STREAM_TERMINOLOGY_DISCLAIMER,
  label = 'About PCM and PCB labels',
  compact = false,
  align = 'center',
}) {
  const [open, setOpen] = useState(false);
  const rootRef = useRef(null);
  const tooltipId = useId();

  useEffect(() => {
    if (!open) return;
    function onDocClick(e) {
      if (rootRef.current && !rootRef.current.contains(e.target)) {
        setOpen(false);
      }
    }
    function onKeyDown(e) {
      if (e.key === 'Escape') setOpen(false);
    }
    document.addEventListener('mousedown', onDocClick);
    document.addEventListener('keydown', onKeyDown);
    return () => {
      document.removeEventListener('mousedown', onDocClick);
      document.removeEventListener('keydown', onKeyDown);
    };
  }, [open]);

  return (
    <span
      className={`sit-root ${compact ? 'is-compact' : ''} is-align-${align}`}
      ref={rootRef}
    >
      <button
        type="button"
        className="sit-btn"
        aria-label={label}
        aria-expanded={open}
        aria-describedby={open ? tooltipId : undefined}
        onClick={(e) => {
          e.stopPropagation();
          setOpen((prev) => !prev);
        }}
      >
        <svg
          width={compact ? 11 : 12}
          height={compact ? 11 : 12}
          viewBox="0 0 24 24"
          fill="none"
          stroke="currentColor"
          strokeWidth="2.3"
          strokeLinecap="round"
          strokeLinejoin="round"
          aria-hidden="true"
        >
          <circle cx="12" cy="12" r="10" />
          <line x1="12" y1="16" x2="12" y2="12" />
          <line x1="12" y1="8" x2="12.01" y2="8" />
        </svg>
      </button>

      {open && (
        <span
          id={tooltipId}
          role="tooltip"
          className="sit-popover"
          onClick={(e) => e.stopPropagation()}
        >
          {text}
        </span>
      )}
    </span>
  );
}

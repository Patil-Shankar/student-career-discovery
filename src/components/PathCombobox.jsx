import { useEffect, useId, useMemo, useRef, useState } from 'react';
import './PathCombobox.css';

function getStreamPill(streamTags) {
  const tags = Array.isArray(streamTags) ? streamTags : [];
  const hasPCM = tags.includes('PCM');
  const hasPCB = tags.includes('PCB');

  if (hasPCM && hasPCB) return { label: 'PCM & PCB', variant: 'both' };
  if (hasPCM) return { label: 'PCM', variant: 'pcm' };
  if (hasPCB) return { label: 'PCB', variant: 'pcb' };
  return null;
}

export default function PathCombobox({
  paths = [],
  value,
  loading = false,
  error = null,
  onChange,
}) {
  const [open, setOpen] = useState(false);
  const [query, setQuery] = useState('');
  const [activeIndex, setActiveIndex] = useState(0);

  const rootRef = useRef(null);
  const inputRef = useRef(null);
  const listRef = useRef(null);
  const listboxId = useId();

  const sortedPaths = useMemo(
    () => paths.slice().sort((a, b) => a.name.localeCompare(b.name)),
    [paths]
  );

  const filteredPaths = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return sortedPaths;
    return sortedPaths.filter((p) => {
      const name = (p.name || '').toLowerCase();
      const cat = (p.category || '').toLowerCase();
      const streams = Array.isArray(p.stream_tags)
        ? p.stream_tags.join(' ').toLowerCase()
        : '';
      return name.includes(q) || cat.includes(q) || streams.includes(q);
    });
  }, [sortedPaths, query]);

  const selectedPath = useMemo(
    () => sortedPaths.find((p) => p.id === value) ?? null,
    [sortedPaths, value]
  );

  // Close on click outside
  useEffect(() => {
    if (!open) return;
    function onDocMouseDown(e) {
      if (rootRef.current && !rootRef.current.contains(e.target)) {
        setOpen(false);
      }
    }
    document.addEventListener('mousedown', onDocMouseDown);
    return () => document.removeEventListener('mousedown', onDocMouseDown);
  }, [open]);

  // Focus search input when popover opens
  useEffect(() => {
    if (open) {
      setQuery('');
      const idx = sortedPaths.findIndex((p) => p.id === value);
      setActiveIndex(idx >= 0 ? idx : 0);
      const timer = setTimeout(() => inputRef.current?.focus(), 20);
      return () => clearTimeout(timer);
    }
  }, [open, sortedPaths, value]);

  // Keep activeIndex in bounds when filtering
  useEffect(() => {
    if (activeIndex >= filteredPaths.length) {
      setActiveIndex(Math.max(0, filteredPaths.length - 1));
    }
  }, [filteredPaths.length, activeIndex]);

  // Scroll highlighted option into view
  useEffect(() => {
    if (!open || !listRef.current) return;
    const el = listRef.current.querySelector(`[data-idx="${activeIndex}"]`);
    el?.scrollIntoView({ block: 'nearest' });
  }, [open, activeIndex]);

  function handleSelect(pathId) {
    onChange(pathId);
    setOpen(false);
    setQuery('');
  }

  function handleKeyDown(e) {
    if (!open) {
      if (e.key === 'ArrowDown' || e.key === 'Enter' || e.key === ' ') {
        e.preventDefault();
        setOpen(true);
      }
      return;
    }

    if (e.key === 'Escape') {
      e.preventDefault();
      setOpen(false);
      return;
    }
    if (e.key === 'ArrowDown') {
      e.preventDefault();
      setActiveIndex((prev) =>
        filteredPaths.length === 0 ? 0 : (prev + 1) % filteredPaths.length
      );
      return;
    }
    if (e.key === 'ArrowUp') {
      e.preventDefault();
      setActiveIndex((prev) =>
        filteredPaths.length === 0
          ? 0
          : (prev - 1 + filteredPaths.length) % filteredPaths.length
      );
      return;
    }
    if (e.key === 'Enter') {
      e.preventDefault();
      const target = filteredPaths[activeIndex];
      if (target) handleSelect(target.id);
    }
  }

  const triggerText = selectedPath
    ? selectedPath.name
    : error
      ? 'Unable to load paths'
      : loading || paths.length === 0
        ? 'Loading paths...'
        : 'Choose a study path';

  return (
    <div
      className={`pc-root ${open ? 'is-open' : ''}`}
      ref={rootRef}
      onKeyDown={handleKeyDown}
    >
      <button
        type="button"
        className="pc-trigger"
        disabled={paths.length === 0}
        aria-haspopup="listbox"
        aria-expanded={open}
        aria-controls={open ? listboxId : undefined}
        onClick={() => setOpen((prev) => !prev)}
        title="Switch to another study path"
      >
        <svg
          className="pc-trigger-icon"
          width="15"
          height="15"
          viewBox="0 0 24 24"
          fill="none"
          stroke="currentColor"
          strokeWidth="2"
          strokeLinecap="round"
          strokeLinejoin="round"
          aria-hidden="true"
        >
          <circle cx="11" cy="11" r="7" />
          <line x1="21" y1="21" x2="16.65" y2="16.65" />
        </svg>

        <span className="pc-trigger-copy">
          <span className="pc-trigger-label">Browse all paths</span>
          <span className="pc-trigger-value">{triggerText}</span>
        </span>

        <svg
          className={`pc-chevron ${open ? 'is-rotated' : ''}`}
          width="15"
          height="15"
          viewBox="0 0 24 24"
          fill="none"
          stroke="currentColor"
          strokeWidth="2.1"
          strokeLinecap="round"
          strokeLinejoin="round"
          aria-hidden="true"
        >
          <polyline points="6 9 12 15 18 9" />
        </svg>
      </button>

      {open && (
        <div className="pc-popover">
          <div className="pc-search-wrap">
            <svg
              className="pc-search-icon"
              width="14"
              height="14"
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              strokeLinecap="round"
              strokeLinejoin="round"
              aria-hidden="true"
            >
              <circle cx="11" cy="11" r="7" />
              <line x1="21" y1="21" x2="16.65" y2="16.65" />
            </svg>
            <input
              ref={inputRef}
              type="text"
              role="combobox"
              aria-expanded={open}
              aria-controls={listboxId}
              aria-autocomplete="list"
              aria-activedescendant={
                filteredPaths[activeIndex]
                  ? `${listboxId}-opt-${filteredPaths[activeIndex].id}`
                  : undefined
              }
              className="pc-search-input"
              placeholder="Search by path name, field, or PCM/PCB..."
              value={query}
              onChange={(e) => {
                setQuery(e.target.value);
                setActiveIndex(0);
              }}
            />
            {query && (
              <button
                type="button"
                className="pc-clear-btn"
                aria-label="Clear search"
                onClick={() => {
                  setQuery('');
                  inputRef.current?.focus();
                }}
              >
                ×
              </button>
            )}
          </div>

          <ul
            ref={listRef}
            id={listboxId}
            role="listbox"
            className="pc-list"
            aria-label="Study paths"
          >
            {filteredPaths.length === 0 ? (
              <li className="pc-empty">
                <span>No paths match &ldquo;{query}&rdquo;</span>
                <button
                  type="button"
                  className="pc-empty-clear"
                  onClick={() => {
                    setQuery('');
                    inputRef.current?.focus();
                  }}
                >
                  Clear search
                </button>
              </li>
            ) : (
              filteredPaths.map((path, idx) => {
                const isSelected = path.id === value;
                const isHighlighted = idx === activeIndex;
                const pill = getStreamPill(path.stream_tags);

                return (
                  <li
                    key={path.id}
                    id={`${listboxId}-opt-${path.id}`}
                    data-idx={idx}
                    role="option"
                    aria-selected={isSelected}
                    className={`pc-option ${isSelected ? 'is-selected' : ''} ${
                      isHighlighted ? 'is-highlighted' : ''
                    }`}
                    onMouseEnter={() => setActiveIndex(idx)}
                    onClick={() => handleSelect(path.id)}
                  >
                    <div className="pc-option-main">
                      <span className="pc-option-name">{path.name}</span>
                      <div className="pc-option-meta">
                        {path.category && (
                          <span className="pc-option-cat">{path.category}</span>
                        )}
                        {pill && (
                          <span className={`pc-stream-pill is-${pill.variant}`}>
                            {pill.label}
                          </span>
                        )}
                      </div>
                    </div>

                    {isSelected && (
                      <span className="pc-check" aria-hidden="true">
                        <svg
                          width="14"
                          height="14"
                          viewBox="0 0 24 24"
                          fill="none"
                          stroke="currentColor"
                          strokeWidth="2.6"
                          strokeLinecap="round"
                          strokeLinejoin="round"
                        >
                          <polyline points="20 6 9 17 4 12" />
                        </svg>
                      </span>
                    )}
                  </li>
                );
              })
            )}
          </ul>

          <div className="pc-footer">
            <span>
              {filteredPaths.length} of {sortedPaths.length} paths
            </span>
            <span className="pc-kbd-hint">↑↓ navigate · Enter select · Esc close</span>
          </div>
        </div>
      )}
    </div>
  );
}

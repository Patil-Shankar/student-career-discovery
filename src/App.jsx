import { useEffect, useMemo, useState } from 'react';
import { getAllPaths } from '../lib/pathData.js';
import PathTree from './components/PathTree.jsx';
import './App.css';

const DEFAULT_PATH_ID = 'engineering-btech';

function CompassMark() {
  return (
    <svg
      width="20"
      height="20"
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.9"
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden="true"
    >
      <circle cx="12" cy="12" r="9.5" opacity="0.88" />
      <polygon
        points="15.8 8.2 13.8 13.8 8.2 15.8 10.2 10.2 15.8 8.2"
        fill="currentColor"
        fillOpacity="0.22"
      />
      <circle cx="12" cy="12" r="1.1" fill="currentColor" />
    </svg>
  );
}

export default function App() {
  const [paths, setPaths] = useState([]);
  const [selectedPathId, setSelectedPathId] = useState(DEFAULT_PATH_ID);
  const [loadError, setLoadError] = useState(null);

  useEffect(() => {
    let cancelled = false;

    getAllPaths()
      .then((rows) => {
        if (cancelled) return;
        const list = Array.isArray(rows) ? rows : [];
        setPaths(list);
        if (
          list.length > 0 &&
          !list.some((item) => item.id === DEFAULT_PATH_ID)
        ) {
          setSelectedPathId(list[0].id);
        }
      })
      .catch((err) => {
        if (cancelled) return;
        setLoadError(err?.message || 'Could not load study paths list.');
      });

    return () => {
      cancelled = true;
    };
  }, []);

  const groupedPaths = useMemo(() => {
    const groups = new Map();
    for (const p of paths) {
      const cat = p.category || 'Other';
      if (!groups.has(cat)) groups.set(cat, []);
      groups.get(cat).push(p);
    }

    return Array.from(groups.entries())
      .sort(([a], [b]) => a.localeCompare(b))
      .map(([category, items]) => ({
        category,
        items: items.slice().sort((a, b) => a.name.localeCompare(b.name)),
      }));
  }, [paths]);

  return (
    <div className="app-shell">
      <header className="app-header">
        <div className="app-header-inner">
          <div className="app-brand">
            <span className="app-logo-mark" aria-hidden="true">
              <CompassMark />
            </span>
            <div className="app-brand-copy">
              <h1 className="app-brand-name">Student Career Discovery</h1>
              <span className="app-brand-tagline">
                Your compass after Class 10
              </span>
            </div>
          </div>

          <div className="app-header-right">
            <nav className="app-nav" aria-label="Primary">
              <span className="app-nav-pill" aria-current="page">
                <span className="app-nav-dot" aria-hidden="true" />
                Path Explorer
              </span>
            </nav>

            <label className="app-path-picker" title="Switch study path">
              <span className="app-picker-label">Exploring</span>
              <select
                className="app-picker-select"
                value={selectedPathId}
                onChange={(e) => setSelectedPathId(e.target.value)}
                disabled={paths.length === 0}
                aria-label="Choose a study path to explore"
              >
                {paths.length === 0 && (
                  <option value={DEFAULT_PATH_ID}>
                    {loadError ? 'Unable to load paths' : 'Loading paths...'}
                  </option>
                )}
                {groupedPaths.map(({ category, items }) => (
                  <optgroup key={category} label={category}>
                    {items.map((item) => (
                      <option key={item.id} value={item.id}>
                        {item.name}
                      </option>
                    ))}
                  </optgroup>
                ))}
              </select>
              <span className="app-picker-chevron" aria-hidden="true">
                <svg
                  width="14"
                  height="14"
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  strokeWidth="2.2"
                  strokeLinecap="round"
                  strokeLinejoin="round"
                >
                  <polyline points="6 9 12 15 18 9" />
                </svg>
              </span>
            </label>
          </div>
        </div>
      </header>

      <main className="app-main">
        <PathTree pathId={selectedPathId} />
      </main>
    </div>
  );
}

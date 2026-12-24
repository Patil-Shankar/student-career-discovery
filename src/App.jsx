import { useEffect, useMemo, useState } from 'react';
import { getAllPaths } from '../lib/pathData.js';
import PathTree from './components/PathTree.jsx';

const DEFAULT_PATH_ID = 'engineering-btech';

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
    <main
      style={{
        minHeight: '100vh',
        padding: '16px',
        boxSizing: 'border-box',
        fontFamily:
          "'Plus Jakarta Sans', 'Inter', ui-sans-serif, system-ui, -apple-system, sans-serif",
      }}
    >
      <div
        style={{
          maxWidth: '1120px',
          margin: '0 auto',
          display: 'flex',
          flexDirection: 'column',
          gap: '12px',
        }}
      >
        <div
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
            flexWrap: 'wrap',
            gap: '10px',
            background: '#ffffff',
            border: '1px solid #e2e8f0',
            borderRadius: '14px',
            padding: '10px 14px',
          }}
        >
          <span
            style={{
              fontSize: '0.88rem',
              fontWeight: 750,
              color: '#0f172a',
            }}
          >
            Student Career Discovery
          </span>

          <label
            style={{
              display: 'flex',
              alignItems: 'center',
              gap: '8px',
              fontSize: '0.8rem',
              fontWeight: 600,
              color: '#475569',
              maxWidth: '100%',
            }}
          >
            <span>Path:</span>
            <select
              value={selectedPathId}
              onChange={(e) => setSelectedPathId(e.target.value)}
              disabled={paths.length === 0}
              style={{
                fontFamily: 'inherit',
                fontSize: '0.82rem',
                fontWeight: 600,
                color: '#0f172a',
                background: '#f8fafc',
                border: '1px solid #cbd5e1',
                borderRadius: '8px',
                padding: '6px 10px',
                maxWidth: '280px',
                cursor: 'pointer',
              }}
            >
              {paths.length === 0 && (
                <option value={DEFAULT_PATH_ID}>
                  {loadError ? 'Failed to load paths' : 'Loading paths...'}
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
          </label>
        </div>

        <PathTree pathId={selectedPathId} />
      </div>
    </main>
  );
}

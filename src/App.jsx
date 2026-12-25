import { useEffect, useState } from 'react';
import { getAllPaths, matchPaths } from '../lib/pathData.js';
import { RESULTS_STREAM_FILTERS } from './data/quizTags.js';
import InterestQuiz from './components/InterestQuiz.jsx';
import MatchResults from './components/MatchResults.jsx';
import PathCombobox from './components/PathCombobox.jsx';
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
  // 'quiz' | 'results' | 'tree'
  const [view, setView] = useState('quiz');

  // Interest-first quiz state (no stream gate beforehand)
  const [interestTags, setInterestTags] = useState([]);
  const [streamFilter, setStreamFilter] = useState('both');
  const [matches, setMatches] = useState([]);
  const [matching, setMatching] = useState(false);
  const [matchError, setMatchError] = useState(null);

  // Tree view + secondary "Browse all paths" combobox
  const [selectedPathId, setSelectedPathId] = useState(DEFAULT_PATH_ID);
  const [allPaths, setAllPaths] = useState([]);
  const [pathsLoading, setPathsLoading] = useState(false);
  const [pathsLoadError, setPathsLoadError] = useState(null);

  useEffect(() => {
    if (view !== 'tree' || allPaths.length > 0) return;

    let cancelled = false;
    setPathsLoading(true);
    setPathsLoadError(null);
    getAllPaths()
      .then((rows) => {
        if (cancelled) return;
        setAllPaths(Array.isArray(rows) ? rows : []);
      })
      .catch((err) => {
        if (cancelled) return;
        setPathsLoadError(err?.message || 'Could not load study paths list.');
      })
      .finally(() => {
        if (!cancelled) setPathsLoading(false);
      });

    return () => {
      cancelled = true;
    };
  }, [view, allPaths.length]);

  async function runMatchQuery(filterId, tags, navigateToResults = false) {
    const filterObj =
      RESULTS_STREAM_FILTERS.find((f) => f.id === filterId) ??
      RESULTS_STREAM_FILTERS[0];

    setMatching(true);
    setMatchError(null);

    try {
      const result = await matchPaths(filterObj.streamTags, tags);
      setMatches(Array.isArray(result) ? result : []);
      if (navigateToResults) {
        setView('results');
        window.scrollTo({ top: 0, behavior: 'smooth' });
      }
    } catch (err) {
      setMatchError(
        err?.message ||
          'Could not fetch matching paths right now. Please try again.'
      );
    } finally {
      setMatching(false);
    }
  }

  function handleQuizSubmit(tags) {
    setInterestTags(tags);
    setStreamFilter('both');
    runMatchQuery('both', tags, true);
  }

  function handleStreamFilterChange(nextFilterId) {
    if (nextFilterId === streamFilter || matching) return;
    setStreamFilter(nextFilterId);
    // Re-query matchPaths so the top 5 are freshly ranked for that stream (fixes .slice(0, 5) bug)
    runMatchQuery(nextFilterId, interestTags, false);
  }

  function handleSelectPath(pathId) {
    setSelectedPathId(pathId);
    setView('tree');
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }

  function handleEditInterests() {
    setView('quiz');
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }

  function handleRetakeQuiz() {
    setInterestTags([]);
    setStreamFilter('both');
    setMatches([]);
    setMatchError(null);
    setView('quiz');
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }

  function handleBrowseAll() {
    setView('tree');
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }

  return (
    <div className="app-shell">
      <header className="app-header">
        <div className="app-header-inner">
          <button
            type="button"
            className="app-brand"
            onClick={() => setView('quiz')}
            aria-label="Go to Student Career Discovery quiz home"
          >
            <span className="app-logo-mark" aria-hidden="true">
              <CompassMark />
            </span>
            <span className="app-brand-copy">
              <span className="app-brand-name">Student Career Discovery</span>
              <span className="app-brand-tagline">
                Your compass after Class 10
              </span>
            </span>
          </button>

          <nav className="app-nav" aria-label="Primary">
            <button
              type="button"
              className={`app-nav-pill ${view === 'quiz' ? 'is-active' : ''}`}
              aria-current={view === 'quiz' ? 'page' : undefined}
              onClick={() => setView('quiz')}
            >
              {view === 'quiz' && <span className="app-nav-dot" aria-hidden="true" />}
              Interest Quiz
            </button>

            {interestTags.length > 0 && (
              <button
                type="button"
                className={`app-nav-pill ${view === 'results' ? 'is-active' : ''}`}
                aria-current={view === 'results' ? 'page' : undefined}
                onClick={() => setView('results')}
              >
                {view === 'results' && <span className="app-nav-dot" aria-hidden="true" />}
                Matches{matches.length > 0 ? ` (${matches.length})` : ''}
              </button>
            )}

            <button
              type="button"
              className={`app-nav-pill ${view === 'tree' ? 'is-active' : ''}`}
              aria-current={view === 'tree' ? 'page' : undefined}
              onClick={handleBrowseAll}
            >
              {view === 'tree' && <span className="app-nav-dot" aria-hidden="true" />}
              Path Explorer
            </button>
          </nav>
        </div>
      </header>

      <main className="app-main">
        {view === 'quiz' && (
          <InterestQuiz
            key={interestTags.length === 0 ? 'fresh' : 'edit'}
            initialInterests={interestTags}
            submitting={matching}
            error={matchError}
            onSubmit={handleQuizSubmit}
            onBrowseAll={handleBrowseAll}
          />
        )}

        {view === 'results' && (
          <MatchResults
            matches={matches}
            interestTags={interestTags}
            streamFilter={streamFilter}
            loading={matching}
            error={matchError}
            onStreamFilterChange={handleStreamFilterChange}
            onSelectPath={handleSelectPath}
            onEditInterests={handleEditInterests}
            onRetakeQuiz={handleRetakeQuiz}
          />
        )}

        {view === 'tree' && (
          <div className="app-tree-view">
            <div className="app-tree-bar">
              <div className="app-tree-nav">
                {matches.length > 0 && (
                  <button
                    type="button"
                    className="app-back-btn"
                    onClick={() => setView('results')}
                  >
                    ← Back to matches
                  </button>
                )}
                <button
                  type="button"
                  className="app-back-btn"
                  onClick={handleRetakeQuiz}
                >
                  Retake quiz
                </button>
              </div>

              <PathCombobox
                paths={allPaths}
                value={selectedPathId}
                loading={pathsLoading}
                error={pathsLoadError}
                onChange={setSelectedPathId}
              />
            </div>

            <PathTree pathId={selectedPathId} />
          </div>
        )}
      </main>
    </div>
  );
}

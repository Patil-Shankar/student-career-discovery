import { formatTagLabel, RESULTS_STREAM_FILTERS } from '../data/quizTags.js';
import StreamInfoTooltip from './StreamInfoTooltip.jsx';
import './MatchResults.css';

// Renders stream eligibility directly from study_paths.stream_tags ('PCM', 'PCB') — zero translation.
function getStreamBadge(streamTags) {
  const tags = Array.isArray(streamTags) ? streamTags : [];
  const hasPCM = tags.includes('PCM');
  const hasPCB = tags.includes('PCB');

  if (hasPCM && hasPCB) {
    return { text: 'Open to PCM or PCB', variant: 'both' };
  }
  if (hasPCM) {
    return { text: 'Requires: PCM', variant: 'pcm' };
  }
  if (hasPCB) {
    return { text: 'Requires: PCB', variant: 'pcb' };
  }
  return null;
}

export default function MatchResults({
  matches = [],
  interestTags = [],
  streamFilter = 'both',
  loading = false,
  error = null,
  onStreamFilterChange,
  onSelectPath,
  onEditInterests,
  onRetakeQuiz,
}) {
  const interestSet = new Set(interestTags);
  const activeFilter =
    RESULTS_STREAM_FILTERS.find((f) => f.id === streamFilter) ??
    RESULTS_STREAM_FILTERS[0];

  return (
    <section className="mr-root mr-enter" aria-label="Matched study paths">
      <header className="mr-header">
        <div className="mr-header-copy">
          <span className="mr-eyebrow">
            Ranked by your interests across {activeFilter.id === 'both' ? 'all 24 paths' : `${activeFilter.label} paths`}
          </span>
          <h2 className="mr-title">Your top study path matches</h2>
          <p className="mr-subtitle">
            Each card shows which science stream it requires after you&apos;ve
            seen what fits your interests. Click any match to explore its full
            interactive tree.
          </p>

          <div className="mr-query-pills" aria-label="Selected interests">
            {interestTags.map((tag) => (
              <span key={tag} className="mr-query-pill">
                {formatTagLabel(tag)}
              </span>
            ))}
          </div>
        </div>

        <div className="mr-actions">
          <button
            type="button"
            className="mr-btn-ghost"
            onClick={onEditInterests}
          >
            Edit interests
          </button>
          <button
            type="button"
            className="mr-btn-ghost"
            onClick={onRetakeQuiz}
          >
            Start over
          </button>
        </div>
      </header>

      {/* Optional secondary stream filter — applied after viewing broad interest matches */}
      <div className="mr-filter-bar">
        <span className="mr-filter-label">
          Filter by stream (optional)
          <StreamInfoTooltip
            label="About PCM and PCB filter labels"
            align="left"
          />
          :
        </span>
        <div
          className="mr-segmented"
          role="group"
          aria-label="Filter results by science stream"
        >
          {RESULTS_STREAM_FILTERS.map((opt) => {
            const active = streamFilter === opt.id;
            return (
              <button
                key={opt.id}
                type="button"
                className={`mr-seg-btn ${active ? 'is-active' : ''}`}
                aria-pressed={active}
                disabled={loading}
                onClick={() => onStreamFilterChange(opt.id)}
              >
                {opt.label}
              </button>
            );
          })}
        </div>
        {loading && (
          <span className="mr-filter-loading" aria-live="polite">
            <span className="mr-spinner" aria-hidden="true" />
            Updating...
          </span>
        )}
      </div>

      {error && (
        <div className="mr-error" role="alert">
          {error}
        </div>
      )}

      {matches.length === 0 && !loading ? (
        <div className="mr-empty">
          <h3 className="mr-empty-title">No matching paths found</h3>
          <p className="mr-empty-text">
            Try switching back to <strong>Both (All paths)</strong> or editing
            your selected interests.
          </p>
          <button
            type="button"
            className="mr-btn-primary"
            onClick={onEditInterests}
          >
            Adjust my interests
          </button>
        </div>
      ) : (
        <div className={`mr-grid ${loading ? 'is-loading' : ''}`}>
          {matches.map((path, index) => {
            const isTop = index === 0 && (path.matchedTagCount ?? 0) > 0;
            const pathInterests = Array.isArray(path.interest_tags)
              ? path.interest_tags
              : [];
            const matchedTags = pathInterests.filter((t) => interestSet.has(t));
            const otherTags = pathInterests.filter((t) => !interestSet.has(t));
            const streamBadge = getStreamBadge(path.stream_tags);

            return (
              <article
                key={path.id}
                className={`mr-card ${isTop ? 'is-top' : ''}`}
              >
                <div className="mr-card-top">
                  <span className={`mr-rank ${isTop ? 'is-top' : ''}`}>
                    {isTop ? 'Top match' : `#${index + 1}`}
                  </span>
                  {streamBadge && (
                    <span
                      className={`mr-stream-badge is-${streamBadge.variant}`}
                    >
                      {streamBadge.text}
                      <StreamInfoTooltip
                        compact
                        align="right"
                        label="About PCM and PCB stream labels"
                      />
                    </span>
                  )}
                </div>

                {path.category && (
                  <span className="mr-category">{path.category}</span>
                )}

                <h3 className="mr-card-title">{path.name}</h3>

                <div className="mr-meta-row">
                  {path.duration && (
                    <span className="mr-meta-pill">{path.duration}</span>
                  )}
                  {path.degree && !path.duration && (
                    <span className="mr-meta-pill">{path.degree}</span>
                  )}
                  <span className="mr-match-count">
                    {path.matchedTagCount ?? matchedTags.length} tag
                    {(path.matchedTagCount ?? matchedTags.length) === 1
                      ? ''
                      : 's'}{' '}
                    matched
                  </span>
                </div>

                {path.earning_estimate && (
                  <div className="mr-earning">
                    <span className="mr-earning-label">Earning estimate</span>
                    <span className="mr-earning-val">
                      {path.earning_estimate}
                    </span>
                  </div>
                )}

                <div className="mr-why">
                  <span className="mr-why-label">Why it matched</span>
                  <div className="mr-tag-row">
                    {matchedTags.map((tag) => (
                      <span key={tag} className="mr-tag is-hit">
                        ✓ {formatTagLabel(tag)}
                      </span>
                    ))}
                    {otherTags.map((tag) => (
                      <span key={tag} className="mr-tag">
                        {formatTagLabel(tag)}
                      </span>
                    ))}
                    {matchedTags.length === 0 && (
                      <span className="mr-no-overlap">
                        Not matched to your current interests, but a broad option worth a look — try adding more interests to see if it fits better.
                      </span>
                    )}
                  </div>
                </div>

                <button
                  type="button"
                  className="mr-explore-btn"
                  onClick={() => onSelectPath(path.id)}
                >
                  <span>Explore pathway</span>
                  <span className="mr-arrow" aria-hidden="true">
                    →
                  </span>
                </button>
              </article>
            );
          })}
        </div>
      )}
    </section>
  );
}

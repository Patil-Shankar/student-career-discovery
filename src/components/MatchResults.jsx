import { useState } from 'react';
import { formatTagLabel } from '../data/quizTags.js';
import {
  formatStreamName,
  formatStreamRequirement,
  normalizeSourceLinks,
} from '../utils/pathFormatters.js';
import StreamInfoTooltip from './StreamInfoTooltip.jsx';
import './MatchResults.css';

const STRONG_MATCH_RATIO = 0.5;
const STRONG_MATCH_MIN_TAGS = 2;

function checkStrongMatch(path) {
  if (typeof path?.isStrongMatch === 'boolean') {
    return path.isStrongMatch;
  }
  const count = path?.matchedTagCount ?? 0;
  const ratio = path?.matchRatio ?? 0;
  return ratio >= STRONG_MATCH_RATIO && count >= STRONG_MATCH_MIN_TAGS;
}

export default function MatchResults({
  matches = [],
  interestTags = [],
  availableStreams = [],
  streamFilter = 'ALL',
  loading = false,
  error = null,
  onStreamFilterChange,
  onSelectPath,
  onEditInterests,
  onRetakeQuiz,
}) {
  const [expandedSourcesId, setExpandedSourcesId] = useState(null);
  const interestSet = new Set(
    interestTags
      .map((t) => (typeof t === 'string' ? t.trim().toLowerCase() : ''))
      .filter(Boolean)
  );

  // Genuine matches require matchRatio >= 50% AND >= 2 overlapping tags.
  // Disclaimer fires only when zero paths meet that bar.
  const strongMatchCount = matches.filter(checkStrongMatch).length;
  const showWeakMatchDisclaimer =
    !loading && matches.length > 0 && strongMatchCount === 0;

  const filterOptions = [
    { id: 'ALL', label: 'All streams' },
    ...availableStreams.map((stream) => ({
      id: stream,
      label: formatStreamName(stream),
    })),
  ];

  const activeFilterLabel =
    streamFilter === 'ALL'
      ? 'all available paths'
      : `${formatStreamName(streamFilter)} paths`;

  return (
    <section className="mr-root mr-enter" aria-label="Matched study paths">
      <header className="mr-header">
        <div className="mr-header-copy">
          <span className="mr-eyebrow">
            Ranked by your interests across {activeFilterLabel}
          </span>
          <h2 className="mr-title">Your top study path matches</h2>
          <p className="mr-subtitle">
            Each card shows which stream it requires after you&apos;ve seen what
            fits your interests. Click any match to explore its full interactive
            tree.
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

      {/* Data-driven stream filter derived from getAvailableStreams() */}
      <div className="mr-filter-bar">
        <span className="mr-filter-label">
          Filter by stream (optional)
          <StreamInfoTooltip label="About stream labels" align="left" />:
        </span>
        <div
          className="mr-segmented"
          role="group"
          aria-label="Filter results by stream"
        >
          {filterOptions.map((opt) => {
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

      {/* Honest disclaimer when fewer than 3 paths reach >= 2 overlapping tags */}
      {showWeakMatchDisclaimer && (
        <div className="mr-weak-banner" role="note">
          Your selected interests span different fields, so no path matched
          strongly — these are the closest related options. Try selecting a few
          more related interests for a better match.
        </div>
      )}

      {matches.length === 0 && !loading ? (
        <div className="mr-empty">
          <h3 className="mr-empty-title">No matching paths found</h3>
          <p className="mr-empty-text">
            Try switching back to <strong>All streams</strong> or editing your
            selected interests.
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
            const matchCount = path.matchedTagCount ?? 0;
            const isGenuineMatch = checkStrongMatch(path);
            const isTop = index === 0 && isGenuineMatch;
            const seenPathTagKeys = new Set();
            const pathInterests = (
              Array.isArray(path.interest_tags) ? path.interest_tags : []
            ).filter((t) => {
              const key = typeof t === 'string' ? t.trim().toLowerCase() : '';
              if (!key || seenPathTagKeys.has(key)) return false;
              seenPathTagKeys.add(key);
              return true;
            });
            const matchedTags = pathInterests.filter((t) =>
              interestSet.has(t.trim().toLowerCase())
            );
            const otherTags = pathInterests.filter(
              (t) => !interestSet.has(t.trim().toLowerCase())
            );
            const streamBadge = formatStreamRequirement(path.stream_tags);
            const sources = normalizeSourceLinks(path.source_links);
            const singleLinkedSource =
              sources.length === 1 && sources[0].href ? sources[0] : null;
            const sourcesOpen = expandedSourcesId === path.id;

            return (
              <article
                key={path.id}
                className={`mr-card ${isTop ? 'is-top' : ''} ${
                  !isGenuineMatch ? 'is-weak' : ''
                }`}
              >
                <div className="mr-card-top">
                  <span
                    className={`mr-rank ${isTop ? 'is-top' : ''} ${
                      !isGenuineMatch ? 'is-weak' : ''
                    }`}
                  >
                    {isTop
                      ? 'Top match'
                      : isGenuineMatch
                        ? `#${index + 1}`
                        : `Related #${index + 1}`}
                  </span>
                  {streamBadge && (
                    <span
                      className={`mr-stream-badge is-${streamBadge.variant}`}
                    >
                      {streamBadge.text}
                      <StreamInfoTooltip
                        compact
                        align="right"
                        label="About stream labels"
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
                  <span
                    className={`mr-match-count ${
                      !isGenuineMatch ? 'is-weak' : ''
                    }`}
                  >
                    {matchCount} tag{matchCount === 1 ? '' : 's'} matched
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
                        Not matched to your current interests, but a broad
                        option worth a look — try adding more interests to see
                        if it fits better.
                      </span>
                    )}
                  </div>
                </div>

                {/* Clickable View sources affordance */}
                {sources.length > 0 && (
                  <div className="mr-sources">
                    {singleLinkedSource ? (
                      <a
                        className="mr-sources-link"
                        href={singleLinkedSource.href}
                        target="_blank"
                        rel="noopener noreferrer"
                      >
                        View sources
                        <span aria-hidden="true">↗</span>
                      </a>
                    ) : (
                      <>
                        <button
                          type="button"
                          className="mr-sources-link"
                          aria-expanded={sourcesOpen}
                          onClick={() =>
                            setExpandedSourcesId(sourcesOpen ? null : path.id)
                          }
                        >
                          {sourcesOpen ? 'Hide sources' : 'View sources'}
                          <span aria-hidden="true">
                            {sourcesOpen ? '▴' : '▾'}
                          </span>
                        </button>
                        {sourcesOpen && (
                          <ul className="mr-sources-list">
                            {sources.map((src) => (
                              <li key={src.label}>
                                {src.href ? (
                                  <a
                                    href={src.href}
                                    target="_blank"
                                    rel="noopener noreferrer"
                                  >
                                    {src.label} ↗
                                  </a>
                                ) : (
                                  <span>{src.label}</span>
                                )}
                              </li>
                            ))}
                          </ul>
                        )}
                      </>
                    )}
                  </div>
                )}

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

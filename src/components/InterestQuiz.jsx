import { useState } from 'react';
import {
  formatTagLabel,
  INTEREST_CATEGORIES,
  INTEREST_TAG_TOOLTIPS,
} from '../data/quizTags.js';
import StreamInfoTooltip from './StreamInfoTooltip.jsx';
import './InterestQuiz.css';

export default function InterestQuiz({
  initialInterests = [],
  submitting = false,
  error = null,
  onSubmit,
  onBrowseAll,
}) {
  const [selectedTags, setSelectedTags] = useState(initialInterests);

  function handleToggleTag(tag) {
    setSelectedTags((prev) =>
      prev.includes(tag) ? prev.filter((item) => item !== tag) : [...prev, tag]
    );
  }

  function handleClearAll() {
    setSelectedTags([]);
  }

  function handleSubmit() {
    if (selectedTags.length === 0 || submitting) return;
    onSubmit(selectedTags);
  }

  const count = selectedTags.length;
  const canSubmit = count > 0 && !submitting;

  let guidanceText = 'Pick 3–6 for the most useful results';
  if (count >= 3 && count <= 6) {
    guidanceText = 'Sweet spot — ready to match across all 24 paths';
  } else if (count > 6) {
    guidanceText = 'Tip: 3–6 usually gives sharper matches, or keep going!';
  }

  return (
    <section className="iq-root iq-enter" aria-label="Career interest intake quiz">
      <div className="iq-hero iq-hero-compact">
        <span className="iq-eyebrow">Interest-first · No stream needed yet</span>
        <h2 className="iq-title">What sparks your curiosity?</h2>
        <p className="iq-subtitle">
          Pick the topics that sound genuinely interesting —{' '}
          <strong>3–6 gives the most useful results</strong>. We&apos;ll show
          the best-fitting science paths first and tell you which stream
          (PCM/PCB)
          <StreamInfoTooltip label="About PCM and PCB labels" /> each one
          requires.
        </p>

        {onBrowseAll && (
          <button
            type="button"
            className="iq-link-subtle iq-skip-top"
            onClick={onBrowseAll}
          >
            Or skip ahead and browse all 24 paths →
          </button>
        )}
      </div>

      <div className="iq-categories">
        {INTEREST_CATEGORIES.map((category) => (
          <section
            key={category.id}
            className={`iq-cat-card iq-tone-${category.tone}`}
            aria-label={category.title}
          >
            <div className="iq-cat-head">
              <span className="iq-cat-dot" aria-hidden="true" />
              <h3 className="iq-cat-title">{category.title}</h3>
              <span className="iq-cat-count">{category.tags.length}</span>
            </div>

            <div className="iq-tag-grid">
              {category.tags.map((tag) => {
                const selected = selectedTags.includes(tag);
                const tooltip = INTEREST_TAG_TOOLTIPS[tag];

                if (tooltip) {
                  return (
                    <span
                      key={tag}
                      className={`iq-tag-wrap ${selected ? 'is-selected' : ''}`}
                    >
                      <button
                        type="button"
                        aria-pressed={selected}
                        className={`iq-tag-chip iq-tag-chip-inner ${
                          selected ? 'is-selected' : ''
                        }`}
                        onClick={() => handleToggleTag(tag)}
                      >
                        <span>{formatTagLabel(tag)}</span>
                        {selected && (
                          <span className="iq-tag-check" aria-hidden="true">
                            ✓
                          </span>
                        )}
                      </button>
                      <StreamInfoTooltip
                        compact
                        text={tooltip}
                        label={`What ${formatTagLabel(tag)} means`}
                      />
                    </span>
                  );
                }

                return (
                  <button
                    key={tag}
                    type="button"
                    aria-pressed={selected}
                    className={`iq-tag-chip ${selected ? 'is-selected' : ''}`}
                    onClick={() => handleToggleTag(tag)}
                  >
                    <span>{formatTagLabel(tag)}</span>
                    {selected && (
                      <span className="iq-tag-check" aria-hidden="true">
                        ✓
                      </span>
                    )}
                  </button>
                );
              })}
            </div>
          </section>
        ))}
      </div>

      {error && (
        <div className="iq-error-bar" role="alert">
          {error}
        </div>
      )}

      {/* Sticky bottom action dock */}
      <div className="iq-action-dock">
        <div className="iq-dock-left">
          <div className="iq-selection-info">
            <span className="iq-counter">{count} selected</span>
            <span className="iq-limit-hint">{guidanceText}</span>

            {count > 0 && (
              <div className="iq-picked-pills">
                {selectedTags.map((tag) => (
                  <button
                    key={tag}
                    type="button"
                    className="iq-picked-pill"
                    onClick={() => handleToggleTag(tag)}
                    title={`Remove ${formatTagLabel(tag)}`}
                  >
                    {formatTagLabel(tag)}
                    <span aria-hidden="true">×</span>
                  </button>
                ))}
                {count >= 2 && (
                  <button
                    type="button"
                    className="iq-clear-link"
                    onClick={handleClearAll}
                  >
                    Clear all
                  </button>
                )}
              </div>
            )}
          </div>
        </div>

        <button
          type="button"
          className="iq-btn-primary"
          disabled={!canSubmit}
          onClick={handleSubmit}
        >
          {submitting ? (
            <>
              <span className="iq-btn-spinner" aria-hidden="true" />
              Finding matches...
            </>
          ) : (
            <>
              See matching paths
              <span aria-hidden="true">→</span>
            </>
          )}
        </button>
      </div>
    </section>
  );
}

import { Handle, Position } from '@xyflow/react';

function NodeIcon({ name, size = 15, strokeWidth = 2 }) {
  const props = {
    className: 'rf-node-icon',
    viewBox: '0 0 24 24',
    width: size,
    height: size,
    fill: 'none',
    stroke: 'currentColor',
    strokeWidth,
    strokeLinecap: 'round',
    strokeLinejoin: 'round',
    'aria-hidden': 'true',
  };

  switch (name) {
    case 'flag':
      return (
        <svg {...props}>
          <path d="M4 15s1-1 4-1 5 2 8 2 4-1 4-1V3s-1 1-4 1-5-2-8-2-4 1-4 1z" />
          <line x1="4" y1="22" x2="4" y2="15" />
        </svg>
      );
    case 'branch':
      return (
        <svg {...props}>
          <line x1="6" y1="3" x2="6" y2="15" />
          <circle cx="18" cy="6" r="3" />
          <circle cx="6" cy="18" r="3" />
          <path d="M18 9a9 9 0 0 1-9 9" />
        </svg>
      );
    case 'book':
      return (
        <svg {...props}>
          <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z" />
          <path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z" />
        </svg>
      );
    case 'ticket':
      return (
        <svg {...props}>
          <path d="M2 9a3 3 0 0 1 0 6v2a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2v-2a3 3 0 0 1 0-6V7a2 2 0 0 0-2-2H4a2 2 0 0 0-2 2Z" />
          <path d="M13 5v2" />
          <path d="M13 17v2" />
          <path d="M13 11v2" />
        </svg>
      );
    case 'cap':
      return (
        <svg {...props}>
          <path d="M22 10 12 5 2 10l10 5 10-5z" />
          <path d="M6 12v5c0 1.7 2.7 3 6 3s6-1.3 6-3v-5" />
        </svg>
      );
    case 'award':
      return (
        <svg {...props}>
          <circle cx="12" cy="8" r="6" />
          <path d="M15.477 12.89 17 22l-5-3-5 3 1.523-9.11" />
        </svg>
      );
    case 'briefcase':
      return (
        <svg {...props}>
          <rect x="2" y="7" width="20" height="14" rx="2" ry="2" />
          <path d="M16 21V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v16" />
        </svg>
      );
    case 'compass':
      return (
        <svg {...props}>
          <circle cx="12" cy="12" r="10" />
          <polygon points="16.24 7.76 14.12 14.12 7.76 16.24 9.88 9.88 16.24 7.76" />
        </svg>
      );
    case 'sparkles':
      return (
        <svg {...props}>
          <path d="m12 3-1.9 5.8a2 2 0 0 1-1.3 1.3L3 12l5.8 1.9a2 2 0 0 1 1.3 1.3L12 21l1.9-5.8a2 2 0 0 1 1.3-1.3L21 12l-5.8-1.9a2 2 0 0 1-1.3-1.3Z" />
        </svg>
      );
    case 'route':
      return (
        <svg {...props}>
          <circle cx="6" cy="19" r="3" />
          <path d="M9 19h8.5a3.5 3.5 0 0 0 0-7h-11a3.5 3.5 0 0 1 0-7H15" />
          <circle cx="18" cy="5" r="3" />
        </svg>
      );
    case 'info':
      return (
        <svg {...props}>
          <circle cx="12" cy="12" r="10" />
          <line x1="12" y1="16" x2="12" y2="12" />
          <line x1="12" y1="8" x2="12.01" y2="8" />
        </svg>
      );
    case 'check':
      return (
        <svg {...props} strokeWidth={2.6} width={11} height={11}>
          <polyline points="20 6 9 17 4 12" />
        </svg>
      );
    case 'plus':
      return (
        <svg {...props} strokeWidth={2.4} width={11} height={11}>
          <line x1="12" y1="5" x2="12" y2="19" />
          <line x1="5" y1="12" x2="19" y2="12" />
        </svg>
      );
    case 'arrow-down':
      return (
        <svg {...props} width={12} height={12}>
          <line x1="12" y1="5" x2="12" y2="19" />
          <polyline points="19 12 12 19 5 12" />
        </svg>
      );
    default:
      return null;
  }
}

export { NodeIcon };

function formatConditionValue(value) {
  if (typeof value !== 'string') return String(value);
  return value.replace(/_/g, ' ');
}

function StatusChip({ expandable, expanded, childCount }) {
  if (!expandable) return null;
  if (expanded) {
    return (
      <span className="rf-status rf-status-open">
        <NodeIcon name="check" size={11} strokeWidth={2.8} />
        Open
      </span>
    );
  }
  return (
    <span className="rf-status rf-status-closed">
      <NodeIcon name="plus" size={11} strokeWidth={2.6} />
      {childCount > 1 ? `Explore (${childCount})` : 'Explore'}
    </span>
  );
}

function InfoButton({ label, onInspect }) {
  if (!onInspect) return null;
  return (
    <button
      type="button"
      className="rf-info-btn nodrag nopan"
      title={`View details for ${label}`}
      aria-label={`View details for ${label}`}
      onClick={(e) => {
        e.stopPropagation();
        onInspect();
      }}
    >
      <NodeIcon name="info" size={14} strokeWidth={2} />
    </button>
  );
}

export function StageGuideNode({ data }) {
  const { step, label, sublabel, tone = 'slate', active = false, direction = 'TB' } = data;
  return (
    <div
      className={`rf-stage-guide pt-tone-${tone} ${
        active ? 'is-active' : ''
      } is-dir-${direction.toLowerCase()}`}
      aria-hidden="true"
    >
      <span className="rf-stage-step">{step}</span>
      <span className="rf-stage-copy">
        <span className="rf-stage-label">{label}</span>
        {sublabel && <span className="rf-stage-sub">{sublabel}</span>}
      </span>
    </div>
  );
}

export function PathwayNode({ data }) {
  const {
    node,
    kind = 'milestone',
    tone = 'ink',
    kicker = 'Step',
    icon = 'flag',
    hasTarget = false,
    hasSource = false,
    direction = 'TB',
    expandable = false,
    expanded = false,
    collapsed = false,
    focused = false,
    inspected = false,
    childCount = 0,
    isPulse = false,
    // Context extras for scannable single-pill previews
    studyPath = null,
    duration = null,
    milestoneLabel = null,
    eligibility = null,
    examConditions = null,
    onInspect = null,
  } = data;

  const targetPos = direction === 'LR' ? Position.Left : Position.Top;
  const sourcePos = direction === 'LR' ? Position.Right : Position.Bottom;

  const handleInspect = onInspect ? () => onInspect(node.id) : null;

  // Compact collapsed sibling card
  if (collapsed) {
    return (
      <div
        className={`rf-card rf-card-collapsed pt-tone-${tone} rf-shape-${kind}`}
        title={`Tap to switch to ${node.label}`}
      >
        {hasTarget && (
          <Handle
            type="target"
            position={targetPos}
            className="rf-handle rf-handle-muted"
            isConnectable={false}
          />
        )}
        <div className="rf-collapsed-row">
          <span className="rf-collapsed-icon" aria-hidden="true">
            <NodeIcon name={icon} size={12} strokeWidth={2.2} />
          </span>
          <span className="rf-collapsed-label">{node.label}</span>
          <span className="rf-collapsed-plus" aria-hidden="true">
            <NodeIcon name="plus" size={11} strokeWidth={2.5} />
          </span>
        </div>
      </div>
    );
  }

  // Shape-specific compact preview pill (keeps canvas super clean & scannable)
  const durationText =
    studyPath?.duration || node?.metadata?.duration || duration || null;
  const earningEstimate = studyPath?.earning_estimate || null;
  const degreeText =
    studyPath?.degree || node?.metadata?.degree_text || null;
  const collegeCount = Array.isArray(studyPath?.example_colleges)
    ? studyPath.example_colleges.filter(Boolean).length
    : 0;
  const sourceCount = Array.isArray(studyPath?.source_links)
    ? studyPath.source_links.filter((s) => typeof s === 'string' && s.trim()).length
    : 0;
  const mandatoryStatus = examConditions?.mandatory_status ?? null;
  const subjectCount = eligibility?.subjects?.length ?? 0;

  const classes = [
    'rf-card',
    `pt-tone-${tone}`,
    `rf-shape-${kind}`,
    expandable ? 'is-expandable' : '',
    expanded ? 'is-expanded' : '',
    focused ? 'is-focused' : '',
    inspected ? 'is-inspected' : '',
    isPulse && !expanded ? 'is-pulse' : '',
  ]
    .filter(Boolean)
    .join(' ');

  return (
    <div className={classes}>
      {hasTarget && (
        <Handle
          type="target"
          position={targetPos}
          className="rf-handle"
          isConnectable={false}
        />
      )}

      {/* Special Start Milestone silhouette (dark pill) */}
      {kind === 'milestone' && (
        <div className="rf-start-layout">
          <span className="rf-start-icon-wrap" aria-hidden="true">
            <NodeIcon name={icon} size={16} strokeWidth={2.2} />
          </span>
          <div className="rf-start-copy">
            <span className="rf-start-kicker">Start here</span>
            <div className="rf-start-title">{node.label}</div>
          </div>
          <div className="rf-start-actions">
            <InfoButton label={node.label} onInspect={handleInspect} />
          </div>
          <div className="rf-start-footer">
            <StatusChip
              expandable={expandable}
              expanded={expanded}
              childCount={childCount}
            />
          </div>
        </div>
      )}

      {/* Hero Course Card silhouette (elevated Cobalt destination) */}
      {kind === 'course' && (
        <div className="rf-course-layout">
          <div className="rf-course-head">
            <span className="rf-icon-tile">
              <NodeIcon name={icon} size={15} strokeWidth={2.2} />
            </span>
            <span className="rf-kicker">{kicker}</span>
            <InfoButton label={node.label} onInspect={handleInspect} />
          </div>

          <div className="rf-card-title rf-course-title">{node.label}</div>

          <div className="rf-course-pills">
            {durationText && <span className="rf-pill">{durationText}</span>}
            {degreeText && !durationText && (
              <span className="rf-pill">{degreeText}</span>
            )}
            {collegeCount > 0 && (
              <span className="rf-pill rf-pill-soft">
                {collegeCount} example college{collegeCount === 1 ? '' : 's'}
              </span>
            )}
          </div>

          {earningEstimate && (
            <div className="rf-earning-pill">
              <span className="rf-earning-tag">Est. pay</span>
              <span className="rf-earning-amt">{earningEstimate}</span>
            </div>
          )}

          <div className="rf-card-foot">
            {sourceCount > 0 && handleInspect ? (
              <button
                type="button"
                className="rf-sources-trigger nodrag nopan"
                onClick={(e) => {
                  e.stopPropagation();
                  handleInspect();
                }}
              >
                Sources ({sourceCount})
              </button>
            ) : (
              <span className="rf-foot-hint">
                Colleges, eligibility &amp; sources
              </span>
            )}
            <StatusChip
              expandable={expandable}
              expanded={expanded}
              childCount={childCount}
            />
          </div>
        </div>
      )}

      {/* Stream, Stage, Exam (ticket), Qualification (certificate), Next step */}
      {kind !== 'milestone' && kind !== 'course' && (
        <>
          <div className="rf-card-top">
            <span className="rf-icon-kicker">
              <span className="rf-icon-tile" aria-hidden="true">
                <NodeIcon name={icon} size={13} strokeWidth={2.2} />
              </span>
              <span className="rf-kicker">{kicker}</span>
            </span>
            <InfoButton label={node.label} onInspect={handleInspect} />
          </div>

          <div className="rf-card-title">{node.label}</div>

          {/* One concise scannable preview row per node type */}
          {kind === 'stage' && subjectCount > 0 && (
            <div className="rf-meta-pills">
              {eligibility.subjects.slice(0, 3).map((subj) => (
                <span key={subj} className="rf-pill rf-pill-soft">
                  {subj}
                </span>
              ))}
            </div>
          )}

          {kind === 'exam' && mandatoryStatus && (
            <div className="rf-meta-pills">
              <span className="rf-pill">
                {mandatoryStatus === 'not_established'
                  ? 'Optional / varies'
                  : formatConditionValue(mandatoryStatus)}
              </span>
            </div>
          )}

          {kind === 'qualification' && (durationText || milestoneLabel) && (
            <div className="rf-meta-pills">
              {durationText && <span className="rf-pill">{durationText}</span>}
              {milestoneLabel && (
                <span className="rf-pill rf-pill-soft">{milestoneLabel}</span>
              )}
            </div>
          )}

          <div className="rf-card-foot">
            {kind === 'next' ? (
              <span className="rf-foot-hint">
                {focused ? 'Viewing details' : 'Tap for details'}
              </span>
            ) : (
              <StatusChip
                expandable={expandable}
                expanded={expanded}
                childCount={childCount}
              />
            )}
          </div>
        </>
      )}

      {hasSource && (
        <Handle
          type="source"
          position={sourcePos}
          className="rf-handle"
          isConnectable={false}
        />
      )}
    </div>
  );
}

export const pathTreeNodeTypes = {
  pathwayNode: PathwayNode,
  stageGuide: StageGuideNode,
};

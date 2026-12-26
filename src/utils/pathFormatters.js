// Data-driven display helpers for stream tags and study_paths.source_links.
// Zero hardcoded stream names — works automatically for any stream added in Supabase.

export function formatStreamName(stream) {
  if (!stream || typeof stream !== 'string') return '';
  const trimmed = stream.trim();
  // Keep short abbreviations/acronyms (e.g. PCM, PCB) uppercase; title-case longer words (COMMERCE -> Commerce).
  if (trimmed.length <= 3) return trimmed.toUpperCase();
  return trimmed
    .toLowerCase()
    .split(/[\s_-]+/)
    .map((word) => (word ? word.charAt(0).toUpperCase() + word.slice(1) : ''))
    .join(' ');
}

export function getStreamBadgeVariant(streamTags) {
  const tags = Array.isArray(streamTags)
    ? streamTags.filter((t) => typeof t === 'string' && t.trim())
    : [];
  if (tags.length === 0) return 'default';
  if (tags.length > 1) return 'multi';
  return tags[0].trim().toLowerCase().replace(/[^a-z0-9]+/g, '-');
}

export function formatStreamRequirement(streamTags) {
  const tags = Array.isArray(streamTags)
    ? Array.from(
        new Set(streamTags.filter((t) => typeof t === 'string' && t.trim()))
      )
    : [];

  if (tags.length === 0) return null;

  const formatted = tags.map(formatStreamName);
  if (formatted.length === 1) {
    return {
      text: `Requires: ${formatted[0]}`,
      variant: getStreamBadgeVariant(tags),
    };
  }

  const head = formatted.slice(0, -1).join(', ');
  const tail = formatted[formatted.length - 1];
  return {
    text: `Open to ${head} or ${tail}`,
    variant: 'multi',
  };
}

export function formatStreamPill(streamTags) {
  const tags = Array.isArray(streamTags)
    ? Array.from(
        new Set(streamTags.filter((t) => typeof t === 'string' && t.trim()))
      )
    : [];

  if (tags.length === 0) return null;

  const formatted = tags.map(formatStreamName);
  const label =
    formatted.length === 1
      ? formatted[0]
      : `${formatted.slice(0, -1).join(', ')} & ${formatted[formatted.length - 1]}`;

  return {
    label,
    variant: getStreamBadgeVariant(tags),
  };
}

/**
 * Normalizes a `study_paths.source_links` entry into `{ label, href }`.
 * - Full URLs (`https://...` / `http://...`) stay as-is.
 * - Bare domains (`jeemain.nta.nic.in`, `coa.gov.in`) become `https://<domain>`.
 * - Plain directory labels (`AISHE directory`, `AICTE`) get `href: null` so they render cleanly as text.
 */
export function normalizeSourceLinks(sourceLinks) {
  if (!Array.isArray(sourceLinks)) return [];
  const seen = new Set();
  const result = [];

  for (const raw of sourceLinks) {
    if (typeof raw !== 'string') continue;
    const trimmed = raw.trim();
    if (!trimmed || seen.has(trimmed)) continue;
    seen.add(trimmed);

    if (/^https?:\/\//i.test(trimmed)) {
      result.push({ label: trimmed.replace(/^https?:\/\//i, ''), href: trimmed });
    } else if (/^[a-z0-9-]+(\.[a-z0-9-]+)+(\/.*)?$/i.test(trimmed)) {
      result.push({ label: trimmed, href: `https://${trimmed}` });
    } else {
      result.push({ label: trimmed, href: null });
    }
  }

  return result;
}

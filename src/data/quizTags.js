// Exact live values pulled from Supabase `public.study_paths` (24 rows, 69 unique interest_tags).
// Keep every tag string verbatim so `matchPaths(streamTags, interestTags)` matches accurately.

// Optional post-results filter options using plain study_paths.stream_tags values ('PCM', 'PCB').
// 'both' means no restriction (all 24 paths ranked purely by interest overlap).
export const RESULTS_STREAM_FILTERS = [
  { id: 'both', label: 'Both (All paths)', streamTags: ['PCM', 'PCB'] },
  { id: 'pcm', label: 'PCM', streamTags: ['PCM'] },
  { id: 'pcb', label: 'PCB', streamTags: ['PCB'] },
];

// 69 unique live interest_tags grouped across 6 scannable categories (zero duplicates).
export const INTEREST_CATEGORIES = [
  {
    id: 'tech-math',
    title: 'Building, Tech & Math',
    tone: 'cobalt',
    tags: [
      'building systems',
      'math-heavy',
      'problem solving',
      'probability',
      'math rigor',
      'forecasting',
      'risk math',
      'insurance',
      'statistics',
      'theory',
      'proofs',
      'lab fundamentals',
    ],
  },
  {
    id: 'health-life',
    title: 'Health, Medicine & Life Sciences',
    tone: 'sage',
    tags: [
      'clinical care',
      'human biology',
      'long horizon',
      'precision craft',
      'oral health',
      'traditional medicine',
      'holistic care',
      'practice',
      'patient care',
      'hospitals',
      'high demand',
      'medicines',
      'formulation',
      'regulation',
      'diagnostics',
      'rehab',
      'animals',
      'field work',
      'crops',
      'soil/climate',
      'agribusiness',
      'microbiology',
      'genetics',
      'wet lab',
    ],
  },
  {
    id: 'design-space',
    title: 'Design, Space & Architecture',
    tone: 'plum',
    tags: [
      'spatial design',
      'buildings',
      'drafting',
      'visual thinking',
      'UX',
      'prototyping',
      'textile ops',
      'supply chain',
      'fashion tech',
    ],
  },
  {
    id: 'aviation-defence',
    title: 'Aviation, Maritime & Defence',
    tone: 'ochre',
    tags: [
      'discipline',
      'service',
      'leadership',
      'flight',
      'systems',
      'high responsibility',
      'ships',
      'travel',
      'marine systems',
    ],
  },
  {
    id: 'hands-on',
    title: 'Hands-On & Applied Trades',
    tone: 'sienna',
    tags: [
      'hands-on',
      'early entry',
      'shop floor',
      'trades',
      'applied skills',
      'fast ROI',
    ],
  },
  {
    id: 'people-law',
    title: 'People, Law & Investigation',
    tone: 'berry',
    tags: [
      'investigation',
      'lab analysis',
      'evidence',
      'human mind',
      'counseling',
      'research',
      'policy',
      'patent/IP law',
      'argumentation',
    ],
  },
];

export function formatTagLabel(tag) {
  if (!tag || typeof tag !== 'string') return '';
  return tag.charAt(0).toUpperCase() + tag.slice(1);
}

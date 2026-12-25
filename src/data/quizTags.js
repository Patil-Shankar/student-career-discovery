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

export const INTEREST_TAG_TOOLTIPS = {
  agribusiness:
    'the business side of farming — buying, selling, and managing agricultural products and supply chains',
  'applied skills':
    'practical, hands-on skills used directly on the job, rather than mostly theory',
  'clinical care':
    'direct, hands-on care given to patients, like in a hospital or clinic',
  'early entry':
    'you can start working in this field soon after your course, without years of extra training first',
  'fast ROI':
    'you start earning relatively soon after finishing, compared to longer degree paths',
  formulation:
    'designing the exact mix or recipe of a product, like a medicine or chemical',
  'holistic care':
    'treating the whole person — body, mind, and lifestyle — not just one illness',
  'lab fundamentals':
    'basic hands-on laboratory skills — using equipment, running experiments, handling samples',
  'long horizon':
    'this path takes many years of study and training before you start actually working in it',
  'math rigor':
    'careful, precise, step-by-step mathematical thinking — proofs and exact logic, not just calculation',
  'math-heavy':
    'this field relies heavily on mathematics as a core, everyday skill',
  'patent/IP law':
    'legal work protecting inventions, designs, and creative work',
  practice:
    'hands-on, real-world application of your training, as opposed to classroom study',
  'precision craft':
    'careful, exact, detail-focused hands-on work where small mistakes matter',
  prototyping:
    'building early test versions of a product or design before the final version',
  regulation:
    'following official rules and standards set by government or industry bodies',
  rehab:
    'helping people recover physical or mental abilities after illness or injury',
  'risk math':
    'using mathematics to measure and predict risk, often used in insurance and finance',
  'shop floor':
    'hands-on work done directly in a factory or workshop, not in an office',
  'soil/climate':
    'working directly with land, weather, and environmental conditions, as in farming or environmental science',
  'textile ops':
    'the practical, operational side of producing fabric and clothing',
  UX: "short for 'user experience' — designing how easy and pleasant a product or app is to use",
  'wet lab':
    'a lab where you work physically with chemicals, samples, or living matter, not just computers/data',
};

export function formatTagLabel(tag) {
  if (!tag || typeof tag !== 'string') return '';
  return tag.charAt(0).toUpperCase() + tag.slice(1);
}

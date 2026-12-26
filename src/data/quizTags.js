// Exact live values pulled from Supabase `public.study_paths` (24 rows, 69 unique interest_tags).
// Keep every tag string verbatim so `matchPaths(streamTags, interestTags)` matches accurately.
// Stream filter options are fetched dynamically via `getAvailableStreams()` in `lib/pathData.js`.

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
  {
    id: 'modern-emerging',
    title: 'Modern & emerging interests',
    tone: 'pine',
    tags: [
      'coding & programming',
      'AI & machine learning',
      'robotics & electronics',
      'cybersecurity',
      'space & astronomy',
      'environmental sustainability',
      'gaming & interactive media',
      'product design & drawing',
      'public speaking & debate',
      'writing & storytelling',
      'entrepreneurship',
      'crime & mystery solving',
      'sports & fitness science',
      'animals & wildlife',
      'mental health & well-being',
      'medicine & surgery',
      'finance & investing',
      'food, farming & nature',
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
  'building systems':
    'the structural and mechanical parts of a building (framing, wiring, plumbing) and how they fit together',
  'problem solving':
    'figuring out practical solutions to tricky, real-world problems',
  probability: 'the math of how likely something is to happen',
  forecasting: 'using data and trends to predict what will happen next',
  insurance: 'how financial risk from accidents or losses gets shared and managed',
  statistics:
    'collecting and analyzing data to find patterns and draw conclusions',
  theory: 'understanding the underlying principles behind how something works',
  proofs:
    'step-by-step logical arguments that show something is mathematically true',
  'human biology': 'how the human body works, its systems and functions',
  'oral health': 'care and treatment of teeth, gums, and the mouth',
  'traditional medicine':
    'healing systems passed down through generations, like Ayurveda or homeopathy, distinct from modern Western medicine',
  'patient care': "directly looking after and supporting patients' needs",
  hospitals: 'working within hospital settings and systems',
  'high demand':
    'a field where there are more job openings than qualified people to fill them',
  medicines: 'the study or development of drugs and treatments',
  diagnostics:
    "figuring out what's medically wrong through tests and examination",
  animals: 'working with or caring for animals',
  'field work':
    'hands-on work done outdoors or on-site, rather than in an office or lab',
  crops: 'growing and managing plants for food or other uses',
  microbiology: 'the study of tiny living things like bacteria and viruses',
  genetics: 'the study of genes, heredity, and how traits are passed down',
  'spatial design': 'planning how physical spaces look and function',
  buildings: 'the design, construction, and structure of physical buildings',
  drafting: 'creating precise technical drawings and plans',
  'visual thinking':
    'solving problems and communicating ideas through images, sketches, and diagrams',
  'supply chain': 'the process of moving goods from production to the end customer',
  'fashion tech': 'combining fashion design with technology and manufacturing',
  discipline: 'following strict routines, rules, and structured training',
  service: 'directly helping or serving others as your main role',
  leadership: 'guiding, managing, and taking responsibility for a team',
  flight: 'operating or working with aircraft',
  systems: 'understanding how complex, interconnected processes work together',
  'high responsibility':
    "a role where your decisions have serious consequences for others' safety or wellbeing",
  ships: 'working with or operating maritime vessels',
  travel: 'a job or path that involves regularly moving between different places',
  'marine systems':
    'the technical and mechanical systems used on ships and in maritime settings',
  'hands-on': 'learning and working by doing, not just studying theory',
  trades: 'skilled manual work, like electrical, plumbing, or mechanical work',
  investigation: 'gathering facts and evidence to figure out what happened',
  'lab analysis': 'examining samples and data in a laboratory setting',
  evidence: 'facts and proof used to support a conclusion',
  'human mind': 'how people think, feel, and behave',
  counseling:
    'helping people work through personal or emotional challenges through guided conversation',
  research: 'systematically studying a topic to discover new knowledge',
  policy:
    'the rules and plans governments or organizations use to guide decisions',
  argumentation: 'building and presenting a logical, persuasive case',
  'coding & programming':
    'writing instructions that tell computers what to do',
  'AI & machine learning':
    'building systems that learn from data to make predictions or decisions',
  'robotics & electronics':
    'designing and building machines and electronic systems that can sense and act',
  cybersecurity:
    'protecting computer systems and data from attacks or unauthorized access',
  'space & astronomy': 'studying planets, stars, and the universe beyond Earth',
  'environmental sustainability':
    'finding ways to protect the environment and use resources responsibly',
  'gaming & interactive media':
    'designing video games and other interactive digital experiences',
  'product design & drawing':
    "sketching and designing physical products before they're made",
  'public speaking & debate':
    'confidently presenting ideas and arguing points of view in front of others',
  'writing & storytelling':
    'creating written content and narratives that engage an audience',
  entrepreneurship: 'starting and running your own business or venture',
  'crime & mystery solving':
    'investigating crimes and piecing together clues to find the truth',
  'sports & fitness science':
    'studying how the body performs and recovers during physical activity',
  'animals & wildlife':
    'working with or studying animals in their natural habitats',
  'mental health & well-being':
    "supporting people's emotional and psychological health",
  'medicine & surgery':
    'diagnosing and treating illness, including operating on patients',
  'finance & investing': 'managing money, risk, and growing wealth over time',
  'food, farming & nature':
    'growing food and working closely with the natural world',
};

export function formatTagLabel(tag) {
  if (!tag || typeof tag !== 'string') return '';
  return tag.charAt(0).toUpperCase() + tag.slice(1);
}

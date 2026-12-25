// Static glossary lookup — exact user-approved entries only.
// Used strictly to display expansions alongside existing descriptions inside the info drawer.
export const GLOSSARY = {
  MITID: 'MIT Institute of Design',
  ACET: 'Actuarial Common Entrance Test',
  IFoA: 'Institute and Faculty of Actuaries (UK)',
  COC: 'Certificate of Competency (merchant navy)',
  NCVT: 'National Council for Vocational Training',
  NSQF: 'National Skills Qualification Framework',
  NFAT: 'National Forensic Admission Test',
  SLAT: 'Symbiosis Law Admission Test',
  'ICAR AIEEA': 'Indian Council of Agricultural Research entrance exam',
  JAM: 'Joint Admission Test for Masters',
  GPAT: 'Graduate Pharmacy Aptitude Test',
  'NEET-PG / INI-CET': 'postgraduate medical entrance exams, after MBBS',
  'IMU-CET': 'Indian Maritime University Common Entrance Test',
  'NDA & NA': 'National Defence Academy & Naval Academy',
  DGCA: 'Directorate General of Civil Aviation',
  'BAMS/BHMS/BUMS/BSMS': 'Ayurvedic/Homeopathic/Unani/Siddha medicine degrees',
  BPT: 'Bachelor of Physiotherapy',
  BMLT: 'Bachelor of Medical Lab Technology',
  'B.V.Sc & AH': 'Veterinary Science and Animal Husbandry',
  CPL: 'Commercial Pilot License',
  MPT: 'Master of Physiotherapy',
  'QA/RA': 'Quality Assurance / Regulatory Affairs',
  FSL: 'Forensic Science Laboratory',
  RCI: 'Rehabilitation Council of India',
  NABARD: 'National Bank for Agriculture and Rural Development',
  GATE: 'Graduate Aptitude Test in Engineering',
  PSU: 'Public Sector Undertaking',
  COA: 'Council of Architecture',
  LLM: 'Master of Laws',
  ITI: 'Industrial Training Institute',
  'B.Voc': 'Bachelor of Vocation',
  IAI: 'Institute of Actuaries of India',
  BT: 'Biotechnology',
  'MHT-CET': 'Maharashtra Common Entrance Test',
  'CUET-UG': 'Common University Entrance Test (Undergraduate)',
  AILET: 'All India Law Entrance Test',
  CMI: 'Chennai Mathematical Institute',
  ISI: 'Indian Statistical Institute',
  UCEED: 'Undergraduate Common Entrance Exam for Design',
  VCI: 'Veterinary Council of India',
  MDS: 'Master of Dental Surgery',
  'Apparel Prod': 'Apparel Production',
  'Org Psych': 'Organizational Psychology',
  Homeo: 'Homeopathy',
};

function escapeRegExp(str) {
  return str.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
}

// Precompile safe boundary matchers (allowing optional spaces around "/" and "&").
const GLOSSARY_MATCHERS = Object.entries(GLOSSARY).map(([term, definition]) => {
  const flexiblePattern = escapeRegExp(term)
    .replace(/\\\//g, '\\s*/\\s*')
    .replace(/\s*\/\s*/g, '\\s*/\\s*')
    .replace(/\s*&\s*/g, '\\s*&\\s*')
    .replace(/\\ /g, '\\s+');

  // Use non-alphanumeric boundaries so short acronyms (e.g. COC, JAM, PSU, LLM)
  // match cleanly around slashes/parens/punctuation without matching inside words.
  const regex = new RegExp(`(^|[^A-Za-z0-9])${flexiblePattern}(?=$|[^A-Za-z0-9])`, 'i');

  return { term, definition, regex };
});

/**
 * Finds all glossary terms appearing in the provided text (e.g. a node label or exam name).
 * Returns an array of `{ term, definition }` objects.
 */
export function findGlossaryEntries(text) {
  if (!text || typeof text !== 'string') return [];
  return GLOSSARY_MATCHERS.filter(({ regex }) => regex.test(text)).map(
    ({ term, definition }) => ({ term, definition })
  );
}

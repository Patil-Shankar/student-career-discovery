// Explicit exam scope classification for all 47 live `pathway_nodes` where node_type = 'exam'.
// Zero guessing — every key matches the exact live `pathway_nodes.label` verbatim.

const NATIONAL_LABEL = 'National — conducted across India';
const VARIES_LABEL =
  "Varies by state/institute — check your state's exam body or the specific college for the exact test.";

export const EXAM_SCOPE = {
  // National (27)
  'ACET (IAI)': { label: NATIONAL_LABEL, variant: 'national' },
  AILET: { label: NATIONAL_LABEL, variant: 'national' },
  BITSAT: { label: NATIONAL_LABEL, variant: 'national' },
  'BITSAT Pharm': { label: NATIONAL_LABEL, variant: 'national' },
  CLAT: { label: NATIONAL_LABEL, variant: 'national' },
  'CMI Entrance': { label: NATIONAL_LABEL, variant: 'national' },
  'CUET-UG': { label: NATIONAL_LABEL, variant: 'national' },
  'DGCA exams': { label: NATIONAL_LABEL, variant: 'national' },
  'GPAT/M.Pharm': { label: NATIONAL_LABEL, variant: 'national' },
  'ICAR AIEEA': { label: NATIONAL_LABEL, variant: 'national' },
  'IFoA papers': { label: NATIONAL_LABEL, variant: 'national' },
  'IIT JAM BT': { label: NATIONAL_LABEL, variant: 'national' },
  'IMU-CET': { label: NATIONAL_LABEL, variant: 'national' },
  'ISI Admission Test': { label: NATIONAL_LABEL, variant: 'national' },
  'JAM/GATE': { label: NATIONAL_LABEL, variant: 'national' },
  'JEE Advanced': { label: NATIONAL_LABEL, variant: 'national' },
  'JEE Main': { label: NATIONAL_LABEL, variant: 'national' },
  'JEE Main Paper 2': { label: NATIONAL_LABEL, variant: 'national' },
  NATA: { label: NATIONAL_LABEL, variant: 'national' },
  'NEET-PG/INI-CET': { label: NATIONAL_LABEL, variant: 'national' },
  'NEET-UG': { label: NATIONAL_LABEL, variant: 'national' },
  'NFAT / CUET-UG': { label: NATIONAL_LABEL, variant: 'national' },
  'NID DAT': { label: NATIONAL_LABEL, variant: 'national' },
  'NIFT Entrance Exam': { label: NATIONAL_LABEL, variant: 'national' },
  UCEED: { label: NATIONAL_LABEL, variant: 'national' },
  'UPSC NDA & NA': { label: NATIONAL_LABEL, variant: 'national' },
  VITEEE: { label: NATIONAL_LABEL, variant: 'national' },

  // Mixed (2)
  'NEET-UG / AIIMS Nursing / State exams': {
    label:
      'Mixed — NEET-UG is national, but AIIMS Nursing and other listed routes vary by institute/state',
    variant: 'mixed',
  },
  'NEET-UG / VCI / State vet exams': {
    label:
      'Mixed — NEET-UG is national, but VCI-regulated and state veterinary exams vary by state',
    variant: 'mixed',
  },

  // Varies by state / institute (18)
  'Airline cadet tests': { label: VARIES_LABEL, variant: 'varies' },
  'B.Sc Aviation tests': { label: VARIES_LABEL, variant: 'varies' },
  'Christ/University tests': { label: VARIES_LABEL, variant: 'varies' },
  'COC exams': { label: VARIES_LABEL, variant: 'varies' },
  'Company sponsorship tests': { label: VARIES_LABEL, variant: 'varies' },
  'Fellowship papers': { label: VARIES_LABEL, variant: 'varies' },
  'Institute tests': { label: VARIES_LABEL, variant: 'varies' },
  'Merit/University tests': { label: VARIES_LABEL, variant: 'varies' },
  'MITID/Institute tests': { label: VARIES_LABEL, variant: 'varies' },
  'NCVT/State ITI': { label: VARIES_LABEL, variant: 'varies' },
  'SLAT/MHT-CET Law': { label: VARIES_LABEL, variant: 'varies' },
  'State Agri CETs': { label: VARIES_LABEL, variant: 'varies' },
  'State AYUSH counseling': { label: VARIES_LABEL, variant: 'varies' },
  'State CETs': { label: VARIES_LABEL, variant: 'varies' },
  'State merit': { label: VARIES_LABEL, variant: 'varies' },
  'State Polytechnic CETs': { label: VARIES_LABEL, variant: 'varies' },
  'University tests': { label: VARIES_LABEL, variant: 'varies' },
  'University/NSQF entry': { label: VARIES_LABEL, variant: 'varies' },
};

export function getExamScope(label) {
  if (!label || typeof label !== 'string') return null;
  return EXAM_SCOPE[label] ?? null;
}

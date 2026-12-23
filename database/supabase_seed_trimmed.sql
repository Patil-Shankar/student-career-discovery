-- Trimmed v2 seed: 24 agreed science-stream branches only (PCM + PCB + 4 added distinct branches).
-- Regenerated from the reviewed v2 dataset; run after supabase_schema.sql on a clean project.
-- Idempotent: safe to re-run (ON CONFLICT (id) DO NOTHING).

-- study_paths
insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('engineering-btech', 'Engineering (B.Tech/B.E.)', 'Engineering', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"JEE Main","JEE Advanced","State CETs","BITSAT","VITEEE"}', '12th with PCM (PCMC/PCMB), typically 45-75% depending on institute',
 'B.Tech/B.E., 4 years', '4 years', '{"IITs","NITs","RVCE/BMSCE","State engineering colleges"}',
 '{"M.Tech","MBA","Software/Core job","Gate/PSU","Entrepreneurship"}', '₹4-12 LPA starting (estimate, varies by college/branch)', '{"building systems","math-heavy","problem solving"}',
 '{"jeemain.nta.nic.in","AISHE directory"}', '2026-12-22', 'needs_review',
 '{"id": "engineering-btech", "name": "Engineering (B.Tech/B.E.)", "stream": "PCMC/PCMB", "category": "Engineering", "entrance_exams": ["JEE Main", "JEE Advanced", "State CETs", "BITSAT", "VITEEE"], "eligibility": "12th with PCM (PCMC/PCMB), typically 45-75% depending on institute", "degree": "B.Tech/B.E., 4 years", "example_colleges": ["IITs", "NITs", "RVCE/BMSCE", "State engineering colleges"], "next_steps": ["M.Tech", "MBA", "Software/Core job", "Gate/PSU", "Entrepreneurship"], "earning_estimate": "₹4-12 LPA starting (estimate, varies by college/branch)", "interest_tags": ["building systems", "math-heavy", "problem solving"], "source_links": ["jeemain.nta.nic.in", "AISHE directory"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('pure-sciences-bsc', 'Pure Sciences (Physics/Chem/Math/Stat B.Sc)', 'Core Sciences', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"CUET-UG","State merit","University tests"}', '12th with PCM',
 'B.Sc / B.Sc (Hons), 3-4 years', '3-4 years', '{"DU (St. Stephen''s/Hindu)","Christ","State degree colleges"}',
 '{"M.Sc","JAM/GATE","PhD","Teaching/Analytics"}', '₹3-7 LPA starting (estimate)', '{"theory","proofs","lab fundamentals"}',
 '{"cuet.nta.nic.in","AISHE directory"}', '2026-12-22', 'needs_review',
 '{"id": "pure-sciences-bsc", "name": "Pure Sciences (Physics/Chem/Math/Stat B.Sc)", "stream": "PCMC/PCMB", "category": "Core Sciences", "entrance_exams": ["CUET-UG", "State merit", "University tests"], "eligibility": "12th with PCM", "degree": "B.Sc / B.Sc (Hons), 3-4 years", "example_colleges": ["DU (St. Stephen''s/Hindu)", "Christ", "State degree colleges"], "next_steps": ["M.Sc", "JAM/GATE", "PhD", "Teaching/Analytics"], "earning_estimate": "₹3-7 LPA starting (estimate)", "interest_tags": ["theory", "proofs", "lab fundamentals"], "source_links": ["cuet.nta.nic.in", "AISHE directory"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('data-science-statistics-bstat', 'Data Science & Statistics (B.Stat/B.Math/B.Sc)', 'Quantitative', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"ISI Admission Test","CMI Entrance","CUET-UG"}', '12th with Mathematics',
 'B.Stat / B.Math / B.Sc, 3-4 years', '3-4 years', '{"ISI Kolkata/Bengaluru","CMI","DU"}',
 '{"M.Stat","Quant/DS roles","Actuarial/Risk"}', '₹7-20 LPA starting (estimate)', '{"probability","math rigor","forecasting"}',
 '{"isical.ac.in","cmi.ac.in"}', '2026-12-22', 'needs_review',
 '{"id": "data-science-statistics-bstat", "name": "Data Science & Statistics (B.Stat/B.Math/B.Sc)", "stream": "PCMC/PCMB", "category": "Quantitative", "entrance_exams": ["ISI Admission Test", "CMI Entrance", "CUET-UG"], "eligibility": "12th with Mathematics", "degree": "B.Stat / B.Math / B.Sc, 3-4 years", "example_colleges": ["ISI Kolkata/Bengaluru", "CMI", "DU"], "next_steps": ["M.Stat", "Quant/DS roles", "Actuarial/Risk"], "earning_estimate": "₹7-20 LPA starting (estimate)", "interest_tags": ["probability", "math rigor", "forecasting"], "source_links": ["isical.ac.in", "cmi.ac.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('architecture-barch', 'Architecture (B.Arch)', 'Built Environment', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"NATA","JEE Main Paper 2"}', '12th with PCM, 50% aggregate',
 'B.Arch, 5 years', '5 years', '{"SPA Delhi/Bhopal","IIT Roorkee/Kharagpur","NIT Calicut"}',
 '{"M.Arch","Urban design","COA registration/Studio"}', '₹3.5-7 LPA starting (estimate)', '{"spatial design","buildings","drafting"}',
 '{"coa.gov.in","jeemain.nta.nic.in"}', '2026-12-22', 'needs_review',
 '{"id": "architecture-barch", "name": "Architecture (B.Arch)", "stream": "PCMC/PCMB", "category": "Built Environment", "entrance_exams": ["NATA", "JEE Main Paper 2"], "eligibility": "12th with PCM, 50% aggregate", "degree": "B.Arch, 5 years", "example_colleges": ["SPA Delhi/Bhopal", "IIT Roorkee/Kharagpur", "NIT Calicut"], "next_steps": ["M.Arch", "Urban design", "COA registration/Studio"], "earning_estimate": "₹3.5-7 LPA starting (estimate)", "interest_tags": ["spatial design", "buildings", "drafting"], "source_links": ["coa.gov.in", "jeemain.nta.nic.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('defence-nda', 'Defence Officer Entry (NDA)', 'Defence', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"UPSC NDA & NA"}', '12th with PCM (Air Force/Navy), any/PCM (Army)',
 'B.Sc / B.Tech + Military Training', NULL, '{"NDA Khadakwasla","INA Ezhimala"}',
 '{"Commissioned service","Technical corps","Command roles"}', 'Pay matrix + allowances (estimate)', '{"discipline","service","leadership"}',
 '{"upsc.gov.in"}', '2026-12-22', 'needs_review',
 '{"id": "defence-nda", "name": "Defence Officer Entry (NDA)", "stream": "PCMC/PCMB", "category": "Defence", "entrance_exams": ["UPSC NDA & NA"], "eligibility": "12th with PCM (Air Force/Navy), any/PCM (Army)", "degree": "B.Sc / B.Tech + Military Training", "example_colleges": ["NDA Khadakwasla", "INA Ezhimala"], "next_steps": ["Commissioned service", "Technical corps", "Command roles"], "earning_estimate": "Pay matrix + allowances (estimate)", "interest_tags": ["discipline", "service", "leadership"], "source_links": ["upsc.gov.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('aviation-pilot-training', 'Aviation & Commercial Pilot Training (CPL)', 'Aviation', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"DGCA exams","Airline cadet tests","B.Sc Aviation tests"}', '12th with Physics & Maths + Class 1 medical',
 'CPL / B.Sc Aviation', NULL, '{"IGRUA","DGCA-approved FTOs"}',
 '{"Type rating","First Officer","Captain/Ops"}', '₹12-30+ LPA after ratings (estimate)', '{"flight","systems","high responsibility"}',
 '{"dgca.gov.in"}', '2026-12-22', 'needs_review',
 '{"id": "aviation-pilot-training", "name": "Aviation & Commercial Pilot Training (CPL)", "stream": "PCMC/PCMB", "category": "Aviation", "entrance_exams": ["DGCA exams", "Airline cadet tests", "B.Sc Aviation tests"], "eligibility": "12th with Physics & Maths + Class 1 medical", "degree": "CPL / B.Sc Aviation", "example_colleges": ["IGRUA", "DGCA-approved FTOs"], "next_steps": ["Type rating", "First Officer", "Captain/Ops"], "earning_estimate": "₹12-30+ LPA after ratings (estimate)", "interest_tags": ["flight", "systems", "high responsibility"], "source_links": ["dgca.gov.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('merchant-navy-marine', 'Merchant Navy & Marine Engineering', 'Maritime', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"IMU-CET","Company sponsorship tests"}', '12th with PCM + medical fitness',
 'B.Tech Marine Engg / B.Sc Nautical Sci, 3-4 years', '3-4 years', '{"IMU campuses","AMET","Tolani Maritime"}',
 '{"COC exams","Marine engineer/Officer","Port/Fleet mgmt"}', '₹8-25+ LPA equivalent on sailing (estimate)', '{"ships","travel","marine systems"}',
 '{"imu.edu.in"}', '2026-12-22', 'needs_review',
 '{"id": "merchant-navy-marine", "name": "Merchant Navy & Marine Engineering", "stream": "PCMC/PCMB", "category": "Maritime", "entrance_exams": ["IMU-CET", "Company sponsorship tests"], "eligibility": "12th with PCM + medical fitness", "degree": "B.Tech Marine Engg / B.Sc Nautical Sci, 3-4 years", "example_colleges": ["IMU campuses", "AMET", "Tolani Maritime"], "next_steps": ["COC exams", "Marine engineer/Officer", "Port/Fleet mgmt"], "earning_estimate": "₹8-25+ LPA equivalent on sailing (estimate)", "interest_tags": ["ships", "travel", "marine systems"], "source_links": ["imu.edu.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('actuarial-science', 'Actuarial Science', 'Quantitative Finance', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"ACET (IAI)","IFoA papers"}', '12th with strong Maths',
 'Professional exams + UG degree', NULL, '{"IAI-accredited institutes","Select univs"}',
 '{"Fellowship papers","Insurance/Pension risk","Consulting"}', '₹6-16 LPA starting (estimate)', '{"risk math","insurance","statistics"}',
 '{"actuariesindia.org"}', '2026-12-22', 'needs_review',
 '{"id": "actuarial-science", "name": "Actuarial Science", "stream": "PCMC/PCMB", "category": "Quantitative Finance", "entrance_exams": ["ACET (IAI)", "IFoA papers"], "eligibility": "12th with strong Maths", "degree": "Professional exams + UG degree", "example_colleges": ["IAI-accredited institutes", "Select univs"], "next_steps": ["Fellowship papers", "Insurance/Pension risk", "Consulting"], "earning_estimate": "₹6-16 LPA starting (estimate)", "interest_tags": ["risk math", "insurance", "statistics"], "source_links": ["actuariesindia.org"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('polytechnic-diploma', 'Polytechnic Diploma Route', 'Vocational/Technical', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"State Polytechnic CETs"}', '10th/12th science',
 'Diploma in Engineering, 2-3 years', '2-3 years', '{"Govt Polytechnics"}',
 '{"Lateral B.Tech (2nd year)","Junior engineer/Technician"}', '₹2-4.5 LPA starting (estimate)', '{"hands-on","early entry","shop floor"}',
 '{"AICTE"}', '2026-12-22', 'needs_review',
 '{"id": "polytechnic-diploma", "name": "Polytechnic Diploma Route", "stream": "PCMC/PCMB", "category": "Vocational/Technical", "entrance_exams": ["State Polytechnic CETs"], "eligibility": "10th/12th science", "degree": "Diploma in Engineering, 2-3 years", "example_colleges": ["Govt Polytechnics"], "next_steps": ["Lateral B.Tech (2nd year)", "Junior engineer/Technician"], "earning_estimate": "₹2-4.5 LPA starting (estimate)", "interest_tags": ["hands-on", "early entry", "shop floor"], "source_links": ["AICTE"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('iti-bvoc-route', 'ITI & B.Voc Applied Tracks', 'Vocational/Technical', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"NCVT/State ITI","University/NSQF entry"}', '10th/12th',
 'ITI / B.Voc, 1-3 years', '1-3 years', '{"ITIs","NSQF-approved colleges"}',
 '{"Apprenticeship","Skill entrepreneurship","Supervisor roles"}', '₹1.8-4 LPA starting (estimate)', '{"trades","applied skills","fast ROI"}',
 '{"dgt.gov.in"}', '2026-12-22', 'needs_review',
 '{"id": "iti-bvoc-route", "name": "ITI & B.Voc Applied Tracks", "stream": "PCMC/PCMB", "category": "Vocational/Technical", "entrance_exams": ["NCVT/State ITI", "University/NSQF entry"], "eligibility": "10th/12th", "degree": "ITI / B.Voc, 1-3 years", "example_colleges": ["ITIs", "NSQF-approved colleges"], "next_steps": ["Apprenticeship", "Skill entrepreneurship", "Supervisor roles"], "earning_estimate": "₹1.8-4 LPA starting (estimate)", "interest_tags": ["trades", "applied skills", "fast ROI"], "source_links": ["dgt.gov.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('medicine-mbbs', 'Medicine (MBBS)', 'Medical', 'PCMB',
 '{"PCMB"}', '{"NEET-UG"}', '12th with PCB (PCMB eligible), 50% gen / 40% reserved',
 'MBBS, 5.5 years incl. internship', '5.5 years', '{"AIIMS","JIPMER","BMC/Govt medical colleges"}',
 '{"NEET-PG/INI-CET","MD/MS","Clinical practice"}', '₹6-10 LPA starting residency (estimate)', '{"clinical care","human biology","long horizon"}',
 '{"neet.nta.nic.in"}', '2026-12-22', 'needs_review',
 '{"id": "medicine-mbbs", "name": "Medicine (MBBS)", "stream": "PCMB", "category": "Medical", "entrance_exams": ["NEET-UG"], "eligibility": "12th with PCB (PCMB eligible), 50% gen / 40% reserved", "degree": "MBBS, 5.5 years incl. internship", "example_colleges": ["AIIMS", "JIPMER", "BMC/Govt medical colleges"], "next_steps": ["NEET-PG/INI-CET", "MD/MS", "Clinical practice"], "earning_estimate": "₹6-10 LPA starting residency (estimate)", "interest_tags": ["clinical care", "human biology", "long horizon"], "source_links": ["neet.nta.nic.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('dentistry-bds', 'Dentistry (BDS)', 'Medical', 'PCMB',
 '{"PCMB"}', '{"NEET-UG"}', '12th with PCB/PCMB',
 'BDS, 5 years incl. internship', '5 years', '{"MAIDS","Govt dental colleges"}',
 '{"MDS","Clinic practice","Hospital dentistry"}', '₹3-7 LPA starting (estimate)', '{"precision craft","oral health","clinical"}',
 '{"neet.nta.nic.in"}', '2026-12-22', 'needs_review',
 '{"id": "dentistry-bds", "name": "Dentistry (BDS)", "stream": "PCMB", "category": "Medical", "entrance_exams": ["NEET-UG"], "eligibility": "12th with PCB/PCMB", "degree": "BDS, 5 years incl. internship", "example_colleges": ["MAIDS", "Govt dental colleges"], "next_steps": ["MDS", "Clinic practice", "Hospital dentistry"], "earning_estimate": "₹3-7 LPA starting (estimate)", "interest_tags": ["precision craft", "oral health", "clinical"], "source_links": ["neet.nta.nic.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('ayush-bams-bhms-bums', 'AYUSH (BAMS / BHMS / BUMS / BSMS)', 'Medical', 'PCMB',
 '{"PCMB"}', '{"NEET-UG","State AYUSH counseling"}', '12th with PCB/PCMB',
 'BAMS/BHMS/BUMS/BSMS, 5.5 years', '5.5 years', '{"NIA Jaipur","State AYUSH colleges"}',
 '{"MD/MS Ayurveda/Homeo","Practice","Wellness/Integrative care"}', '₹3-7 LPA starting (estimate)', '{"traditional medicine","holistic care","practice"}',
 '{"ayush.gov.in"}', '2026-12-22', 'needs_review',
 '{"id": "ayush-bams-bhms-bums", "name": "AYUSH (BAMS / BHMS / BUMS / BSMS)", "stream": "PCMB", "category": "Medical", "entrance_exams": ["NEET-UG", "State AYUSH counseling"], "eligibility": "12th with PCB/PCMB", "degree": "BAMS/BHMS/BUMS/BSMS, 5.5 years", "example_colleges": ["NIA Jaipur", "State AYUSH colleges"], "next_steps": ["MD/MS Ayurveda/Homeo", "Practice", "Wellness/Integrative care"], "earning_estimate": "₹3-7 LPA starting (estimate)", "interest_tags": ["traditional medicine", "holistic care", "practice"], "source_links": ["ayush.gov.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('nursing-bsc', 'Nursing (B.Sc Nursing)', 'Healthcare', 'PCMB',
 '{"PCMB"}', '{"NEET-UG / AIIMS Nursing / State exams"}', '12th with PCB/PCMB',
 'B.Sc Nursing, 4 years', '4 years', '{"AIIMS","CMC Vellore","Govt nursing colleges"}',
 '{"M.Sc Nursing","ICU/Critical care","Global nursing"}', '₹3.5-8 LPA starting (estimate)', '{"patient care","hospitals","high demand"}',
 '{"indiannursingcouncil.org"}', '2026-12-22', 'needs_review',
 '{"id": "nursing-bsc", "name": "Nursing (B.Sc Nursing)", "stream": "PCMB", "category": "Healthcare", "entrance_exams": ["NEET-UG / AIIMS Nursing / State exams"], "eligibility": "12th with PCB/PCMB", "degree": "B.Sc Nursing, 4 years", "example_colleges": ["AIIMS", "CMC Vellore", "Govt nursing colleges"], "next_steps": ["M.Sc Nursing", "ICU/Critical care", "Global nursing"], "earning_estimate": "₹3.5-8 LPA starting (estimate)", "interest_tags": ["patient care", "hospitals", "high demand"], "source_links": ["indiannursingcouncil.org"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('pharmacy-bpharm', 'Pharmacy (B.Pharm)', 'Healthcare', 'PCMB',
 '{"PCMB"}', '{"State CETs","CUET-UG","BITSAT Pharm"}', '12th with PCM/PCB/PCMB',
 'B.Pharm, 4 years', '4 years', '{"NIPER/ICT (PG)","ICT Mumbai","Manipal"}',
 '{"GPAT/M.Pharm","Pharma QA/RA","Clinical trials"}', '₹3-6.5 LPA starting (estimate)', '{"medicines","formulation","regulation"}',
 '{"pci.nic.in"}', '2026-12-22', 'needs_review',
 '{"id": "pharmacy-bpharm", "name": "Pharmacy (B.Pharm)", "stream": "PCMB", "category": "Healthcare", "entrance_exams": ["State CETs", "CUET-UG", "BITSAT Pharm"], "eligibility": "12th with PCM/PCB/PCMB", "degree": "B.Pharm, 4 years", "example_colleges": ["NIPER/ICT (PG)", "ICT Mumbai", "Manipal"], "next_steps": ["GPAT/M.Pharm", "Pharma QA/RA", "Clinical trials"], "earning_estimate": "₹3-6.5 LPA starting (estimate)", "interest_tags": ["medicines", "formulation", "regulation"], "source_links": ["pci.nic.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('allied-health-sciences', 'Allied Health Sciences (BPT / BMLT / Imaging)', 'Healthcare', 'PCMB',
 '{"PCMB"}', '{"State CETs","CUET-UG","Institute tests"}', '12th with PCB/PCMB',
 'BPT / B.Sc Allied Health, 3-4.5 years', '4.5 years', '{"CMC Vellore","AIIMS","State medical univs"}',
 '{"MPT/M.Sc","Diagnostics","Rehab clinics"}', '₹3-6.5 LPA starting (estimate)', '{"diagnostics","rehab","clinical support"}',
 '{"AISHE directory"}', '2026-12-22', 'needs_review',
 '{"id": "allied-health-sciences", "name": "Allied Health Sciences (BPT / BMLT / Imaging)", "stream": "PCMB", "category": "Healthcare", "entrance_exams": ["State CETs", "CUET-UG", "Institute tests"], "eligibility": "12th with PCB/PCMB", "degree": "BPT / B.Sc Allied Health, 3-4.5 years", "example_colleges": ["CMC Vellore", "AIIMS", "State medical univs"], "next_steps": ["MPT/M.Sc", "Diagnostics", "Rehab clinics"], "earning_estimate": "₹3-6.5 LPA starting (estimate)", "interest_tags": ["diagnostics", "rehab", "clinical support"], "source_links": ["AISHE directory"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('veterinary-science-bvsc', 'Veterinary Science (B.V.Sc & AH)', 'Life Sciences', 'PCMB',
 '{"PCMB"}', '{"NEET-UG / VCI / State vet exams"}', '12th with PCB/PCMB',
 'B.V.Sc & AH, 5.5 years', '5.5 years', '{"TANUVAS","IVRI","State vet univs"}',
 '{"M.V.Sc","Animal hospitals","Livestock/Dairy govt"}', '₹4-8 LPA starting (estimate)', '{"animals","clinical medicine","field work"}',
 '{"dahd.nic.in"}', '2026-12-22', 'needs_review',
 '{"id": "veterinary-science-bvsc", "name": "Veterinary Science (B.V.Sc & AH)", "stream": "PCMB", "category": "Life Sciences", "entrance_exams": ["NEET-UG / VCI / State vet exams"], "eligibility": "12th with PCB/PCMB", "degree": "B.V.Sc & AH, 5.5 years", "example_colleges": ["TANUVAS", "IVRI", "State vet univs"], "next_steps": ["M.V.Sc", "Animal hospitals", "Livestock/Dairy govt"], "earning_estimate": "₹4-8 LPA starting (estimate)", "interest_tags": ["animals", "clinical medicine", "field work"], "source_links": ["dahd.nic.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('agriculture-bsc', 'Agriculture (B.Sc Agriculture)', 'Life Sciences', 'PCMB',
 '{"PCMB"}', '{"ICAR AIEEA","State Agri CETs"}', '12th with PCB/PCMB/PCM',
 'B.Sc (Hons) Agriculture, 4 years', '4 years', '{"IARI","UAS Bengaluru","PAU Ludhiana"}',
 '{"M.Sc Agri","Agri-banking/NABARD","Agri-tech"}', '₹3.5-7.5 LPA starting (estimate)', '{"crops","soil/climate","agribusiness"}',
 '{"icar.org.in"}', '2026-12-22', 'needs_review',
 '{"id": "agriculture-bsc", "name": "Agriculture (B.Sc Agriculture)", "stream": "PCMB", "category": "Life Sciences", "entrance_exams": ["ICAR AIEEA", "State Agri CETs"], "eligibility": "12th with PCB/PCMB/PCM", "degree": "B.Sc (Hons) Agriculture, 4 years", "example_colleges": ["IARI", "UAS Bengaluru", "PAU Ludhiana"], "next_steps": ["M.Sc Agri", "Agri-banking/NABARD", "Agri-tech"], "earning_estimate": "₹3.5-7.5 LPA starting (estimate)", "interest_tags": ["crops", "soil/climate", "agribusiness"], "source_links": ["icar.org.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('biotech-life-sciences-umbrella', 'B.Sc Life Sciences & Specializations (Umbrella)', 'Life Sciences', 'PCMB',
 '{"PCMB"}', '{"CUET-UG","Merit/University tests"}', '12th with PCB/PCMB',
 'B.Sc / B.Sc (Hons), 3-4 years', '3-4 years', '{"DU","Christ","State science colleges"}',
 '{"M.Sc Biotech/Micro/Genetics","IIT JAM BT","Lab/QA"}', '₹2.8-6 LPA starting (estimate)', '{"microbiology","genetics","wet lab"}',
 '{"cuet.nta.nic.in"}', '2026-12-22', 'needs_review',
 '{"id": "biotech-life-sciences-umbrella", "name": "B.Sc Life Sciences & Specializations (Umbrella)", "stream": "PCMB", "category": "Life Sciences", "entrance_exams": ["CUET-UG", "Merit/University tests"], "eligibility": "12th with PCB/PCMB", "degree": "B.Sc / B.Sc (Hons), 3-4 years", "example_colleges": ["DU", "Christ", "State science colleges"], "next_steps": ["M.Sc Biotech/Micro/Genetics", "IIT JAM BT", "Lab/QA"], "earning_estimate": "₹2.8-6 LPA starting (estimate)", "interest_tags": ["microbiology", "genetics", "wet lab"], "source_links": ["cuet.nta.nic.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('forensic-science-bsc', 'Forensic Science (B.Sc)', 'Applied Sciences', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"NFAT / CUET-UG","University tests"}', '12th with PCM/PCB/PCMB',
 'B.Sc Forensic Science, 3-4 years', '3-4 years', '{"NFSU","State/Private forensic univs"}',
 '{"M.Sc Forensics","FSL/Cyber-forensics","Law enforcement support"}', '₹3-7 LPA starting (estimate)', '{"investigation","lab analysis","evidence"}',
 '{"nfsu.ac.in"}', '2026-12-22', 'needs_review',
 '{"id": "forensic-science-bsc", "name": "Forensic Science (B.Sc)", "stream": "PCMC/PCMB", "category": "Applied Sciences", "entrance_exams": ["NFAT / CUET-UG", "University tests"], "eligibility": "12th with PCM/PCB/PCMB", "degree": "B.Sc Forensic Science, 3-4 years", "example_colleges": ["NFSU", "State/Private forensic univs"], "next_steps": ["M.Sc Forensics", "FSL/Cyber-forensics", "Law enforcement support"], "earning_estimate": "₹3-7 LPA starting (estimate)", "interest_tags": ["investigation", "lab analysis", "evidence"], "source_links": ["nfsu.ac.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('psychology-bsc-ba', 'Psychology (B.Sc / B.A)', 'Behavioral Sciences', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"CUET-UG","Christ/University tests"}', '12th any stream (PCMB/PCMC eligible)',
 'B.Sc/B.A Psychology, 3-4 years', '3-4 years', '{"DU","Christ","State univs"}',
 '{"M.Sc Clinical/Org Psych","RCI licensing","UX/HR research"}', '₹3-6.5 LPA starting (estimate)', '{"human mind","counseling","research"}',
 '{"cuet.nta.nic.in"}', '2026-12-22', 'needs_review',
 '{"id": "psychology-bsc-ba", "name": "Psychology (B.Sc / B.A)", "stream": "PCMC/PCMB", "category": "Behavioral Sciences", "entrance_exams": ["CUET-UG", "Christ/University tests"], "eligibility": "12th any stream (PCMB/PCMC eligible)", "degree": "B.Sc/B.A Psychology, 3-4 years", "example_colleges": ["DU", "Christ", "State univs"], "next_steps": ["M.Sc Clinical/Org Psych", "RCI licensing", "UX/HR research"], "earning_estimate": "₹3-6.5 LPA starting (estimate)", "interest_tags": ["human mind", "counseling", "research"], "source_links": ["cuet.nta.nic.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('integrated-law-llb', 'Integrated Law (BA/BBA/B.Sc LLB)', 'Law', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"CLAT","AILET","SLAT/MHT-CET Law"}', '12th any stream (45% typ.)',
 'Integrated LLB, 5 years', '5 years', '{"NLSIU Bengaluru","NALSAR","NLU Delhi"}',
 '{"Litigation","Corporate/IP/Tech law","Judiciary/LLM"}', '₹5-16 LPA starting at top NLUs (estimate)', '{"policy","patent/IP law","argumentation"}',
 '{"consortiumofnlus.ac.in"}', '2026-12-22', 'needs_review',
 '{"id": "integrated-law-llb", "name": "Integrated Law (BA/BBA/B.Sc LLB)", "stream": "PCMC/PCMB", "category": "Law", "entrance_exams": ["CLAT", "AILET", "SLAT/MHT-CET Law"], "eligibility": "12th any stream (45% typ.)", "degree": "Integrated LLB, 5 years", "example_colleges": ["NLSIU Bengaluru", "NALSAR", "NLU Delhi"], "next_steps": ["Litigation", "Corporate/IP/Tech law", "Judiciary/LLM"], "earning_estimate": "₹5-16 LPA starting at top NLUs (estimate)", "interest_tags": ["policy", "patent/IP law", "argumentation"], "source_links": ["consortiumofnlus.ac.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('design-bdes', 'Design (B.Des — Product, UX, Interaction)', 'Design', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"UCEED","NID DAT","MITID/Institute tests"}', '12th any stream',
 'B.Des, 4 years', '4 years', '{"IIT Bombay/Guwahati (UCEED)","NID Ahmedabad"}',
 '{"M.Des","Product/UX design","Industrial design"}', '₹5-14 LPA starting (estimate)', '{"visual thinking","UX","prototyping"}',
 '{"uceed.iitb.ac.in","admissions.nid.edu"}', '2026-12-22', 'needs_review',
 '{"id": "design-bdes", "name": "Design (B.Des — Product, UX, Interaction)", "stream": "PCMC/PCMB", "category": "Design", "entrance_exams": ["UCEED", "NID DAT", "MITID/Institute tests"], "eligibility": "12th any stream", "degree": "B.Des, 4 years", "example_colleges": ["IIT Bombay/Guwahati (UCEED)", "NID Ahmedabad"], "next_steps": ["M.Des", "Product/UX design", "Industrial design"], "earning_estimate": "₹5-14 LPA starting (estimate)", "interest_tags": ["visual thinking", "UX", "prototyping"], "source_links": ["uceed.iitb.ac.in", "admissions.nid.edu"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('fashion-technology-bftech', 'Fashion Technology (B.FTech / Apparel Prod)', 'Design & Tech', 'PCMC/PCMB',
 '{"PCMC","PCMB"}', '{"NIFT Entrance Exam"}', '12th any stream (PCM/CS helps in tech tracks)',
 'B.FTech, 4 years', '4 years', '{"NIFT campuses"}',
 '{"M.FTech","Supply chain/Merchandising","Apparel tech"}', '₹4-8.5 LPA starting (estimate)', '{"textile ops","supply chain","fashion tech"}',
 '{"nift.ac.in"}', '2026-12-22', 'needs_review',
 '{"id": "fashion-technology-bftech", "name": "Fashion Technology (B.FTech / Apparel Prod)", "stream": "PCMC/PCMB", "category": "Design & Tech", "entrance_exams": ["NIFT Entrance Exam"], "eligibility": "12th any stream (PCM/CS helps in tech tracks)", "degree": "B.FTech, 4 years", "example_colleges": ["NIFT campuses"], "next_steps": ["M.FTech", "Supply chain/Merchandising", "Apparel tech"], "earning_estimate": "₹4-8.5 LPA starting (estimate)", "interest_tags": ["textile ops", "supply chain", "fashion tech"], "source_links": ["nift.ac.in"], "collected_date": "2026-12-22"}'::jsonb, false)
on conflict (id) do nothing;

-- pathway_nodes
insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stage:class-10', 'Class 10', 'milestone', 'Student starting point. The available routes depend on the student''s subjects and local admission rules.',
 NULL, NULL, '{}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('decision:choose-stream', 'Choose a stream / subject combination', 'decision', 'Student selects the subject combination they study or plan to study.',
 NULL, NULL, '{}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stream:pcmc', 'PCMC', 'stream', 'Science stream with Physics, Chemistry, Mathematics and Computer Science.',
 NULL, NULL, '{"stream_code": "PCMC"}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stage:class-11-12-pcmc', 'Class 11–12 (PCMC)', 'milestone', 'Senior-secondary stage with the selected subject combination.',
 NULL, NULL, '{"stream_code": "PCMC"}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stream:pcmb', 'PCMB', 'stream', 'Science stream with Physics, Chemistry, Mathematics and Biology.',
 NULL, NULL, '{"stream_code": "PCMB"}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stage:class-11-12-pcmb', 'Class 11–12 (PCMB)', 'milestone', 'Senior-secondary stage with the selected subject combination.',
 NULL, NULL, '{"stream_code": "PCMB"}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stream:pcb', 'PCB', 'stream', 'Science stream with Physics, Chemistry and Biology.',
 NULL, NULL, '{"stream_code": "PCB"}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stage:class-11-12-pcb', 'Class 11–12 (PCB)', 'milestone', 'Senior-secondary stage with the selected subject combination.',
 NULL, NULL, '{"stream_code": "PCB"}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stream:pcm', 'PCM', 'stream', 'Science stream with Physics, Chemistry and Mathematics.',
 NULL, NULL, '{"stream_code": "PCM"}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stage:class-11-12-pcm', 'Class 11–12 (PCM)', 'milestone', 'Senior-secondary stage with the selected subject combination.',
 NULL, NULL, '{"stream_code": "PCM"}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stream:other', 'Other stream (e.g. Arts / Commerce)', 'stream', 'Other subject combinations. Broad eligibility is determined by the course rule, not this label.',
 NULL, NULL, '{"stream_code": "OTHER"}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stage:class-11-12-other', 'Class 11–12 (Other stream (e.g. Arts / Commerce))', 'milestone', 'Senior-secondary stage with the selected subject combination.',
 NULL, NULL, '{"stream_code": "OTHER"}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stage:undergraduate-degree', 'Bachelor’s degree completed / in progress', 'milestone', 'Entry stage for postgraduate or professional routes that explicitly require a bachelor’s degree.',
 NULL, NULL, '{}'::jsonb,
 NULL, 'source_supported', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:engineering-btech', 'Engineering (B.Tech/B.E.)', 'course', '12th with PCM (PCMC/PCMB), typically 45-75% depending on institute',
 'engineering-btech', 'Engineering', '{"degree_text": "B.Tech/B.E., 4 years", "duration": "4 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["building systems", "math-heavy", "problem solving"], "source_path_ids": ["engineering-btech"]}'::jsonb,
 'engineering-btech', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:pure-sciences-bsc', 'Pure Sciences (Physics/Chem/Math/Stat B.Sc)', 'course', '12th with PCM',
 'pure-sciences-bsc', 'Core Sciences', '{"degree_text": "B.Sc / B.Sc (Hons), 3-4 years", "duration": "3-4 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["theory", "proofs", "lab fundamentals"], "source_path_ids": ["pure-sciences-bsc"]}'::jsonb,
 'pure-sciences-bsc', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:data-science-statistics-bstat', 'Data Science & Statistics (B.Stat/B.Math/B.Sc)', 'course', '12th with Mathematics',
 'data-science-statistics-bstat', 'Quantitative', '{"degree_text": "B.Stat / B.Math / B.Sc, 3-4 years", "duration": "3-4 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["probability", "math rigor", "forecasting"], "source_path_ids": ["data-science-statistics-bstat"]}'::jsonb,
 'data-science-statistics-bstat', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:architecture-barch', 'Architecture (B.Arch)', 'course', '12th with PCM, 50% aggregate',
 'architecture-barch', 'Built Environment', '{"degree_text": "B.Arch, 5 years", "duration": "5 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["spatial design", "buildings", "drafting"], "source_path_ids": ["architecture-barch"]}'::jsonb,
 'architecture-barch', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:defence-nda', 'Defence Officer Entry (NDA)', 'course', '12th with PCM (Air Force/Navy), any/PCM (Army)',
 'defence-nda', 'Defence', '{"degree_text": "B.Sc / B.Tech + Military Training", "duration": null, "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["discipline", "service", "leadership"], "source_path_ids": ["defence-nda"]}'::jsonb,
 'defence-nda', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:aviation-pilot-training', 'Aviation & Commercial Pilot Training (CPL)', 'course', '12th with Physics & Maths + Class 1 medical',
 'aviation-pilot-training', 'Aviation', '{"degree_text": "CPL / B.Sc Aviation", "duration": null, "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["flight", "systems", "high responsibility"], "source_path_ids": ["aviation-pilot-training"]}'::jsonb,
 'aviation-pilot-training', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:merchant-navy-marine', 'Merchant Navy & Marine Engineering', 'course', '12th with PCM + medical fitness',
 'merchant-navy-marine', 'Maritime', '{"degree_text": "B.Tech Marine Engg / B.Sc Nautical Sci, 3-4 years", "duration": "3-4 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["ships", "travel", "marine systems"], "source_path_ids": ["merchant-navy-marine"]}'::jsonb,
 'merchant-navy-marine', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:actuarial-science', 'Actuarial Science', 'course', '12th with strong Maths',
 'actuarial-science', 'Quantitative Finance', '{"degree_text": "Professional exams + UG degree", "duration": null, "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["risk math", "insurance", "statistics"], "source_path_ids": ["actuarial-science"]}'::jsonb,
 'actuarial-science', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:polytechnic-diploma', 'Polytechnic Diploma Route', 'course', '10th/12th science',
 'polytechnic-diploma', 'Vocational/Technical', '{"degree_text": "Diploma in Engineering, 2-3 years", "duration": "2-3 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["hands-on", "early entry", "shop floor"], "source_path_ids": ["polytechnic-diploma"]}'::jsonb,
 'polytechnic-diploma', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:iti-bvoc-route', 'ITI & B.Voc Applied Tracks', 'course', '10th/12th',
 'iti-bvoc-route', 'Vocational/Technical', '{"degree_text": "ITI / B.Voc, 1-3 years", "duration": "1-3 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["trades", "applied skills", "fast ROI"], "source_path_ids": ["iti-bvoc-route"]}'::jsonb,
 'iti-bvoc-route', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:medicine-mbbs', 'Medicine (MBBS)', 'course', '12th with PCB (PCMB eligible), 50% gen / 40% reserved',
 'medicine-mbbs', 'Medical', '{"degree_text": "MBBS, 5.5 years incl. internship", "duration": "5.5 years", "source_stream": "PCMB", "stream_tags": ["PCMB"], "interest_tags": ["clinical care", "human biology", "long horizon"], "source_path_ids": ["medicine-mbbs"]}'::jsonb,
 'medicine-mbbs', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:dentistry-bds', 'Dentistry (BDS)', 'course', '12th with PCB/PCMB',
 'dentistry-bds', 'Medical', '{"degree_text": "BDS, 5 years incl. internship", "duration": "5 years", "source_stream": "PCMB", "stream_tags": ["PCMB"], "interest_tags": ["precision craft", "oral health", "clinical"], "source_path_ids": ["dentistry-bds"]}'::jsonb,
 'dentistry-bds', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:ayush-bams-bhms-bums', 'AYUSH (BAMS / BHMS / BUMS / BSMS)', 'course', '12th with PCB/PCMB',
 'ayush-bams-bhms-bums', 'Medical', '{"degree_text": "BAMS/BHMS/BUMS/BSMS, 5.5 years", "duration": "5.5 years", "source_stream": "PCMB", "stream_tags": ["PCMB"], "interest_tags": ["traditional medicine", "holistic care", "practice"], "source_path_ids": ["ayush-bams-bhms-bums"]}'::jsonb,
 'ayush-bams-bhms-bums', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:nursing-bsc', 'Nursing (B.Sc Nursing)', 'course', '12th with PCB/PCMB',
 'nursing-bsc', 'Healthcare', '{"degree_text": "B.Sc Nursing, 4 years", "duration": "4 years", "source_stream": "PCMB", "stream_tags": ["PCMB"], "interest_tags": ["patient care", "hospitals", "high demand"], "source_path_ids": ["nursing-bsc"]}'::jsonb,
 'nursing-bsc', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:pharmacy-bpharm', 'Pharmacy (B.Pharm)', 'course', '12th with PCM/PCB/PCMB',
 'pharmacy-bpharm', 'Healthcare', '{"degree_text": "B.Pharm, 4 years", "duration": "4 years", "source_stream": "PCMB", "stream_tags": ["PCMB"], "interest_tags": ["medicines", "formulation", "regulation"], "source_path_ids": ["pharmacy-bpharm"]}'::jsonb,
 'pharmacy-bpharm', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:allied-health-sciences', 'Allied Health Sciences (BPT / BMLT / Imaging)', 'course', '12th with PCB/PCMB',
 'allied-health-sciences', 'Healthcare', '{"degree_text": "BPT / B.Sc Allied Health, 3-4.5 years", "duration": "4.5 years", "source_stream": "PCMB", "stream_tags": ["PCMB"], "interest_tags": ["diagnostics", "rehab", "clinical support"], "source_path_ids": ["allied-health-sciences"]}'::jsonb,
 'allied-health-sciences', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:veterinary-science-bvsc', 'Veterinary Science (B.V.Sc & AH)', 'course', '12th with PCB/PCMB',
 'veterinary-science-bvsc', 'Life Sciences', '{"degree_text": "B.V.Sc & AH, 5.5 years", "duration": "5.5 years", "source_stream": "PCMB", "stream_tags": ["PCMB"], "interest_tags": ["animals", "clinical medicine", "field work"], "source_path_ids": ["veterinary-science-bvsc"]}'::jsonb,
 'veterinary-science-bvsc', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:agriculture-bsc', 'Agriculture (B.Sc Agriculture)', 'course', '12th with PCB/PCMB/PCM',
 'agriculture-bsc', 'Life Sciences', '{"degree_text": "B.Sc (Hons) Agriculture, 4 years", "duration": "4 years", "source_stream": "PCMB", "stream_tags": ["PCMB"], "interest_tags": ["crops", "soil/climate", "agribusiness"], "source_path_ids": ["agriculture-bsc"]}'::jsonb,
 'agriculture-bsc', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:biotech-life-sciences-umbrella', 'B.Sc Life Sciences & Specializations (Umbrella)', 'course', '12th with PCB/PCMB',
 'biotech-life-sciences-umbrella', 'Life Sciences', '{"degree_text": "B.Sc / B.Sc (Hons), 3-4 years", "duration": "3-4 years", "source_stream": "PCMB", "stream_tags": ["PCMB"], "interest_tags": ["microbiology", "genetics", "wet lab"], "source_path_ids": ["biotech-life-sciences-umbrella"]}'::jsonb,
 'biotech-life-sciences-umbrella', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:forensic-science-bsc', 'Forensic Science (B.Sc)', 'course', '12th with PCM/PCB/PCMB',
 'forensic-science-bsc', 'Applied Sciences', '{"degree_text": "B.Sc Forensic Science, 3-4 years", "duration": "3-4 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["investigation", "lab analysis", "evidence"], "source_path_ids": ["forensic-science-bsc"]}'::jsonb,
 'forensic-science-bsc', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:psychology-bsc-ba', 'Psychology (B.Sc / B.A)', 'course', '12th any stream (PCMB/PCMC eligible)',
 'psychology-bsc-ba', 'Behavioral Sciences', '{"degree_text": "B.Sc/B.A Psychology, 3-4 years", "duration": "3-4 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["human mind", "counseling", "research"], "source_path_ids": ["psychology-bsc-ba"]}'::jsonb,
 'psychology-bsc-ba', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:integrated-law-llb', 'Integrated Law (BA/BBA/B.Sc LLB)', 'course', '12th any stream (45% typ.)',
 'integrated-law-llb', 'Law', '{"degree_text": "Integrated LLB, 5 years", "duration": "5 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["policy", "patent/IP law", "argumentation"], "source_path_ids": ["integrated-law-llb"]}'::jsonb,
 'integrated-law-llb', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:design-bdes', 'Design (B.Des — Product, UX, Interaction)', 'course', '12th any stream',
 'design-bdes', 'Design', '{"degree_text": "B.Des, 4 years", "duration": "4 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["visual thinking", "UX", "prototyping"], "source_path_ids": ["design-bdes"]}'::jsonb,
 'design-bdes', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:fashion-technology-bftech', 'Fashion Technology (B.FTech / Apparel Prod)', 'course', '12th any stream (PCM/CS helps in tech tracks)',
 'fashion-technology-bftech', 'Design & Tech', '{"degree_text": "B.FTech, 4 years", "duration": "4 years", "source_stream": "PCMC/PCMB", "stream_tags": ["PCMC", "PCMB"], "interest_tags": ["textile ops", "supply chain", "fashion tech"], "source_path_ids": ["fashion-technology-bftech"]}'::jsonb,
 'fashion-technology-bftech', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:engineering-btech:b-tech-b-e', 'B.Tech/B.E.', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Engineering', '{"source_path_ids": ["engineering-btech"], "original_degree_texts": ["B.Tech/B.E., 4 years"], "course_specific_award": true}'::jsonb,
 'engineering-btech', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:pure-sciences-bsc:b-sc-b-sc-hons', 'B.Sc / B.Sc (Hons)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Core Sciences', '{"source_path_ids": ["pure-sciences-bsc"], "original_degree_texts": ["B.Sc / B.Sc (Hons), 3-4 years"], "course_specific_award": true}'::jsonb,
 'pure-sciences-bsc', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:data-science-statistics-bstat:b-stat-b-math-b-sc', 'B.Stat / B.Math / B.Sc', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Quantitative', '{"source_path_ids": ["data-science-statistics-bstat"], "original_degree_texts": ["B.Stat / B.Math / B.Sc, 3-4 years"], "course_specific_award": true}'::jsonb,
 'data-science-statistics-bstat', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:architecture-barch:b-arch', 'B.Arch', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Built Environment', '{"source_path_ids": ["architecture-barch"], "original_degree_texts": ["B.Arch, 5 years"], "course_specific_award": true}'::jsonb,
 'architecture-barch', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:defence-nda:b-sc-b-tech-plus-military-training', 'B.Sc / B.Tech + Military Training', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Defence', '{"source_path_ids": ["defence-nda"], "original_degree_texts": ["B.Sc / B.Tech + Military Training"], "course_specific_award": true}'::jsonb,
 'defence-nda', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:aviation-pilot-training:cpl-b-sc-aviation', 'CPL / B.Sc Aviation', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Aviation', '{"source_path_ids": ["aviation-pilot-training"], "original_degree_texts": ["CPL / B.Sc Aviation"], "course_specific_award": true}'::jsonb,
 'aviation-pilot-training', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:merchant-navy-marine:b-tech-marine-engg-b-sc-nautical-sci', 'B.Tech Marine Engg / B.Sc Nautical Sci', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Maritime', '{"source_path_ids": ["merchant-navy-marine"], "original_degree_texts": ["B.Tech Marine Engg / B.Sc Nautical Sci, 3-4 years"], "course_specific_award": true}'::jsonb,
 'merchant-navy-marine', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:actuarial-science:professional-exams-plus-ug-degree', 'Professional exams + UG degree', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Quantitative Finance', '{"source_path_ids": ["actuarial-science"], "original_degree_texts": ["Professional exams + UG degree"], "course_specific_award": true}'::jsonb,
 'actuarial-science', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:polytechnic-diploma:diploma-in-engineering', 'Diploma in Engineering', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Vocational/Technical', '{"source_path_ids": ["polytechnic-diploma"], "original_degree_texts": ["Diploma in Engineering, 2-3 years"], "course_specific_award": true}'::jsonb,
 'polytechnic-diploma', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:iti-bvoc-route:iti-b-voc', 'ITI / B.Voc', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Vocational/Technical', '{"source_path_ids": ["iti-bvoc-route"], "original_degree_texts": ["ITI / B.Voc, 1-3 years"], "course_specific_award": true}'::jsonb,
 'iti-bvoc-route', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:medicine-mbbs:mbbs', 'MBBS', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Medical', '{"source_path_ids": ["medicine-mbbs"], "original_degree_texts": ["MBBS, 5.5 years incl. internship"], "course_specific_award": true}'::jsonb,
 'medicine-mbbs', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:dentistry-bds:bds', 'BDS', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Medical', '{"source_path_ids": ["dentistry-bds"], "original_degree_texts": ["BDS, 5 years incl. internship"], "course_specific_award": true}'::jsonb,
 'dentistry-bds', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:ayush-bams-bhms-bums:bams-bhms-bums-bsms', 'BAMS/BHMS/BUMS/BSMS', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Medical', '{"source_path_ids": ["ayush-bams-bhms-bums"], "original_degree_texts": ["BAMS/BHMS/BUMS/BSMS, 5.5 years"], "course_specific_award": true}'::jsonb,
 'ayush-bams-bhms-bums', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:nursing-bsc:b-sc-nursing', 'B.Sc Nursing', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Healthcare', '{"source_path_ids": ["nursing-bsc"], "original_degree_texts": ["B.Sc Nursing, 4 years"], "course_specific_award": true}'::jsonb,
 'nursing-bsc', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:pharmacy-bpharm:b-pharm', 'B.Pharm', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Healthcare', '{"source_path_ids": ["pharmacy-bpharm"], "original_degree_texts": ["B.Pharm, 4 years"], "course_specific_award": true}'::jsonb,
 'pharmacy-bpharm', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:allied-health-sciences:bpt-b-sc-allied-health-3-4-5-years', 'BPT / B.Sc Allied Health, 3-4.5 years', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Healthcare', '{"source_path_ids": ["allied-health-sciences"], "original_degree_texts": ["BPT / B.Sc Allied Health, 3-4.5 years"], "course_specific_award": true}'::jsonb,
 'allied-health-sciences', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:veterinary-science-bvsc:b-v-sc-and-ah', 'B.V.Sc & AH', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Life Sciences', '{"source_path_ids": ["veterinary-science-bvsc"], "original_degree_texts": ["B.V.Sc & AH, 5.5 years"], "course_specific_award": true}'::jsonb,
 'veterinary-science-bvsc', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:agriculture-bsc:b-sc-hons-agriculture', 'B.Sc (Hons) Agriculture', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Life Sciences', '{"source_path_ids": ["agriculture-bsc"], "original_degree_texts": ["B.Sc (Hons) Agriculture, 4 years"], "course_specific_award": true}'::jsonb,
 'agriculture-bsc', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:biotech-life-sciences-umbrella:b-sc-b-sc-hons', 'B.Sc / B.Sc (Hons)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Life Sciences', '{"source_path_ids": ["biotech-life-sciences-umbrella"], "original_degree_texts": ["B.Sc / B.Sc (Hons), 3-4 years"], "course_specific_award": true}'::jsonb,
 'biotech-life-sciences-umbrella', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:forensic-science-bsc:b-sc-forensic-science', 'B.Sc Forensic Science', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Applied Sciences', '{"source_path_ids": ["forensic-science-bsc"], "original_degree_texts": ["B.Sc Forensic Science, 3-4 years"], "course_specific_award": true}'::jsonb,
 'forensic-science-bsc', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:psychology-bsc-ba:b-sc-b-a-psychology', 'B.Sc/B.A Psychology', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Behavioral Sciences', '{"source_path_ids": ["psychology-bsc-ba"], "original_degree_texts": ["B.Sc/B.A Psychology, 3-4 years"], "course_specific_award": true}'::jsonb,
 'psychology-bsc-ba', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:integrated-law-llb:integrated-llb', 'Integrated LLB', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Law', '{"source_path_ids": ["integrated-law-llb"], "original_degree_texts": ["Integrated LLB, 5 years"], "course_specific_award": true}'::jsonb,
 'integrated-law-llb', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:design-bdes:b-des', 'B.Des', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Design', '{"source_path_ids": ["design-bdes"], "original_degree_texts": ["B.Des, 4 years"], "course_specific_award": true}'::jsonb,
 'design-bdes', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:fashion-technology-bftech:b-ftech', 'B.FTech', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Design & Tech', '{"source_path_ids": ["fashion-technology-bftech"], "original_degree_texts": ["B.FTech, 4 years"], "course_specific_award": true}'::jsonb,
 'fashion-technology-bftech', 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:jee-main', 'JEE Main', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["engineering-btech", "cs-ai-data-science-btech", "biomedical-engineering", "biotechnology-engineering"], "original_labels": ["JEE Main"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:jee-advanced', 'JEE Advanced', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["engineering-btech", "cs-ai-data-science-btech", "bs-ms-integrated-research"], "original_labels": ["JEE Advanced"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:state-cets', 'State CETs', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["engineering-btech", "cs-ai-data-science-btech", "biomedical-engineering", "biotechnology-engineering", "food-dairy-fisheries-tech", "pharmacy-bpharm", "allied-health-sciences"], "original_labels": ["State CETs"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:bitsat', 'BITSAT', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["engineering-btech"], "original_labels": ["BITSAT"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:viteee', 'VITEEE', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["engineering-btech"], "original_labels": ["VITEEE"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:cuet-ug', 'CUET-UG', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["bioinformatics-computational-bio", "cognitive-neuroscience", "pure-sciences-bsc", "data-science-statistics-bstat", "bca-specialized-computing", "bsc-cs-it-ai", "pharmacy-bpharm", "allied-health-sciences", "biotech-life-sciences-umbrella", "psychology-bsc-ba", "bba-bms-analytics", "commerce-ca-cs-cma", "hospital-healthcare-mgmt", "mass-comm-journalism", "economics-bse-ba", "environmental-climate-studies", "public-health-epidemiology", "nutrition-dietetics-bsc"], "original_labels": ["CUET-UG"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:icar-aieea', 'ICAR AIEEA', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["food-dairy-fisheries-tech", "agriculture-bsc"], "original_labels": ["ICAR AIEEA"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:state-merit', 'State merit', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["pure-sciences-bsc"], "original_labels": ["State merit"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:university-tests', 'University tests', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["pure-sciences-bsc", "bca-specialized-computing", "forensic-science-bsc", "public-health-epidemiology", "nutrition-dietetics-bsc"], "original_labels": ["University tests"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:isi-admission-test', 'ISI Admission Test', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["data-science-statistics-bstat"], "original_labels": ["ISI Admission Test"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:cmi-entrance', 'CMI Entrance', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["data-science-statistics-bstat"], "original_labels": ["CMI Entrance"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:nata', 'NATA', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["architecture-barch"], "original_labels": ["NATA"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:jee-main-paper-2', 'JEE Main Paper 2', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["architecture-barch"], "original_labels": ["JEE Main Paper 2"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:upsc-nda-and-na', 'UPSC NDA & NA', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["defence-nda"], "original_labels": ["UPSC NDA & NA"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:dgca-exams', 'DGCA exams', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["aviation-pilot-training"], "original_labels": ["DGCA exams"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:airline-cadet-tests', 'Airline cadet tests', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["aviation-pilot-training"], "original_labels": ["Airline cadet tests"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:b-sc-aviation-tests', 'B.Sc Aviation tests', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["aviation-pilot-training"], "original_labels": ["B.Sc Aviation tests"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:imu-cet', 'IMU-CET', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["merchant-navy-marine"], "original_labels": ["IMU-CET"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:company-sponsorship-tests', 'Company sponsorship tests', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["merchant-navy-marine"], "original_labels": ["Company sponsorship tests"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:acet-iai', 'ACET (IAI)', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["actuarial-science"], "original_labels": ["ACET (IAI)"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:ifoa-papers', 'IFoA papers', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["actuarial-science"], "original_labels": ["IFoA papers"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:state-polytechnic-cets', 'State Polytechnic CETs', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["polytechnic-diploma"], "original_labels": ["State Polytechnic CETs"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:ncvt-state-iti', 'NCVT/State ITI', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["iti-bvoc-route"], "original_labels": ["NCVT/State ITI"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:university-nsqf-entry', 'University/NSQF entry', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["iti-bvoc-route"], "original_labels": ["University/NSQF entry"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:neet-ug', 'NEET-UG', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["medicine-mbbs", "dentistry-bds", "ayush-bams-bhms-bums"], "original_labels": ["NEET-UG"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:state-ayush-counseling', 'State AYUSH counseling', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["ayush-bams-bhms-bums"], "original_labels": ["State AYUSH counseling"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:neet-ug-aiims-nursing-state-exams', 'NEET-UG / AIIMS Nursing / State exams', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["nursing-bsc"], "original_labels": ["NEET-UG / AIIMS Nursing / State exams"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:bitsat-pharm', 'BITSAT Pharm', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["pharmacy-bpharm"], "original_labels": ["BITSAT Pharm"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:institute-tests', 'Institute tests', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["allied-health-sciences", "hospitality-culinary-bhm"], "original_labels": ["Institute tests"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:neet-ug-vci-state-vet-exams', 'NEET-UG / VCI / State vet exams', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["veterinary-science-bvsc"], "original_labels": ["NEET-UG / VCI / State vet exams"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:state-agri-cets', 'State Agri CETs', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["agriculture-bsc"], "original_labels": ["State Agri CETs"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:merit-university-tests', 'Merit/University tests', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["biotech-life-sciences-umbrella"], "original_labels": ["Merit/University tests"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:nfat-cuet-ug', 'NFAT / CUET-UG', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["forensic-science-bsc"], "original_labels": ["NFAT / CUET-UG"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:christ-university-tests', 'Christ/University tests', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["psychology-bsc-ba"], "original_labels": ["Christ/University tests"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:clat', 'CLAT', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["integrated-law-llb"], "original_labels": ["CLAT"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:ailet', 'AILET', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["integrated-law-llb"], "original_labels": ["AILET"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:slat-mht-cet-law', 'SLAT/MHT-CET Law', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["integrated-law-llb"], "original_labels": ["SLAT/MHT-CET Law"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:uceed', 'UCEED', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["design-bdes"], "original_labels": ["UCEED"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:nid-dat', 'NID DAT', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["design-bdes"], "original_labels": ["NID DAT"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:mitid-institute-tests', 'MITID/Institute tests', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["design-bdes"], "original_labels": ["MITID/Institute tests"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:nift-entrance-exam', 'NIFT Entrance Exam', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage": "entry", "source_path_ids": ["fashion-technology-bftech"], "original_labels": ["NIFT Entrance Exam"]}'::jsonb,
 NULL, 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-tech', 'M.Tech', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["engineering-btech"], "original_labels": ["M.Tech"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:mba', 'MBA', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["engineering-btech"], "original_labels": ["MBA"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:software-core-job', 'Software/Core job', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["engineering-btech"], "original_labels": ["Software/Core job"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('unclassified:next:gate-psu', 'Gate/PSU', 'unclassified', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["engineering-btech"], "original_labels": ["Gate/PSU"], "is_next_step_node": true}'::jsonb,
 NULL, 'unclassified', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('professional_route:next:entrepreneurship', 'Entrepreneurship', 'professional_route', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["engineering-btech"], "original_labels": ["Entrepreneurship"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-sc', 'M.Sc', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["pure-sciences-bsc"], "original_labels": ["M.Sc"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:next:jam-gate', 'JAM/GATE', 'exam', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["pure-sciences-bsc"], "original_labels": ["JAM/GATE"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:phd', 'PhD', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["pure-sciences-bsc"], "original_labels": ["PhD"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:teaching-analytics', 'Teaching/Analytics', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["pure-sciences-bsc"], "original_labels": ["Teaching/Analytics"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-stat', 'M.Stat', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["data-science-statistics-bstat"], "original_labels": ["M.Stat"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:quant-ds-roles', 'Quant/DS roles', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["data-science-statistics-bstat"], "original_labels": ["Quant/DS roles"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:actuarial-risk', 'Actuarial/Risk', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["data-science-statistics-bstat"], "original_labels": ["Actuarial/Risk"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-arch', 'M.Arch', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["architecture-barch"], "original_labels": ["M.Arch"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('specialization:next:urban-design', 'Urban design', 'specialization', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["architecture-barch"], "original_labels": ["Urban design"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('unclassified:next:coa-registration-studio', 'COA registration/Studio', 'unclassified', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["architecture-barch"], "original_labels": ["COA registration/Studio"], "is_next_step_node": true}'::jsonb,
 NULL, 'unclassified', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:commissioned-service', 'Commissioned service', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["defence-nda"], "original_labels": ["Commissioned service"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:technical-corps', 'Technical corps', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["defence-nda"], "original_labels": ["Technical corps"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:command-roles', 'Command roles', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["defence-nda"], "original_labels": ["Command roles"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:type-rating', 'Type rating', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["aviation-pilot-training"], "original_labels": ["Type rating"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:first-officer', 'First Officer', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["aviation-pilot-training"], "original_labels": ["First Officer"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:captain-ops', 'Captain/Ops', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["aviation-pilot-training"], "original_labels": ["Captain/Ops"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:next:coc-exams', 'COC exams', 'exam', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["merchant-navy-marine"], "original_labels": ["COC exams"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:marine-engineer-officer', 'Marine engineer/Officer', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["merchant-navy-marine"], "original_labels": ["Marine engineer/Officer"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:port-fleet-mgmt', 'Port/Fleet mgmt', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["merchant-navy-marine"], "original_labels": ["Port/Fleet mgmt"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:next:fellowship-papers', 'Fellowship papers', 'exam', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["actuarial-science"], "original_labels": ["Fellowship papers"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:insurance-pension-risk', 'Insurance/Pension risk', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["actuarial-science"], "original_labels": ["Insurance/Pension risk"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:consulting', 'Consulting', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["actuarial-science", "ipm-integrated-management"], "original_labels": ["Consulting"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:lateral-b-tech-2nd-year', 'Lateral B.Tech (2nd year)', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["polytechnic-diploma"], "original_labels": ["Lateral B.Tech (2nd year)"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:junior-engineer-technician', 'Junior engineer/Technician', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["polytechnic-diploma"], "original_labels": ["Junior engineer/Technician"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('professional_route:next:apprenticeship', 'Apprenticeship', 'professional_route', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["iti-bvoc-route"], "original_labels": ["Apprenticeship"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('professional_route:next:skill-entrepreneurship', 'Skill entrepreneurship', 'professional_route', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["iti-bvoc-route"], "original_labels": ["Skill entrepreneurship"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:supervisor-roles', 'Supervisor roles', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["iti-bvoc-route"], "original_labels": ["Supervisor roles"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:next:neet-pg-ini-cet', 'NEET-PG/INI-CET', 'exam', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["medicine-mbbs"], "original_labels": ["NEET-PG/INI-CET"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:md-ms', 'MD/MS', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["medicine-mbbs"], "original_labels": ["MD/MS"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:clinical-practice', 'Clinical practice', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["medicine-mbbs"], "original_labels": ["Clinical practice"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:mds', 'MDS', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["dentistry-bds"], "original_labels": ["MDS"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:clinic-practice', 'Clinic practice', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["dentistry-bds"], "original_labels": ["Clinic practice"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:hospital-dentistry', 'Hospital dentistry', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["dentistry-bds"], "original_labels": ["Hospital dentistry"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:md-ms-ayurveda-homeo', 'MD/MS Ayurveda/Homeo', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["ayush-bams-bhms-bums"], "original_labels": ["MD/MS Ayurveda/Homeo"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:practice', 'Practice', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["ayush-bams-bhms-bums"], "original_labels": ["Practice"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:wellness-integrative-care', 'Wellness/Integrative care', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["ayush-bams-bhms-bums"], "original_labels": ["Wellness/Integrative care"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-sc-nursing', 'M.Sc Nursing', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["nursing-bsc"], "original_labels": ["M.Sc Nursing"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:icu-critical-care', 'ICU/Critical care', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["nursing-bsc"], "original_labels": ["ICU/Critical care"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:global-nursing', 'Global nursing', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["nursing-bsc"], "original_labels": ["Global nursing"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:next:gpat-m-pharm', 'GPAT/M.Pharm', 'exam', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["pharmacy-bpharm"], "original_labels": ["GPAT/M.Pharm"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:pharma-qa-ra', 'Pharma QA/RA', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["pharmacy-bpharm"], "original_labels": ["Pharma QA/RA"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:clinical-trials', 'Clinical trials', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["pharmacy-bpharm"], "original_labels": ["Clinical trials"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:mpt-m-sc', 'MPT/M.Sc', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["allied-health-sciences"], "original_labels": ["MPT/M.Sc"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:diagnostics', 'Diagnostics', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["allied-health-sciences"], "original_labels": ["Diagnostics"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:rehab-clinics', 'Rehab clinics', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["allied-health-sciences"], "original_labels": ["Rehab clinics"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-v-sc', 'M.V.Sc', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["veterinary-science-bvsc"], "original_labels": ["M.V.Sc"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:animal-hospitals', 'Animal hospitals', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["veterinary-science-bvsc"], "original_labels": ["Animal hospitals"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:livestock-dairy-govt', 'Livestock/Dairy govt', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["veterinary-science-bvsc"], "original_labels": ["Livestock/Dairy govt"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-sc-agri', 'M.Sc Agri', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["agriculture-bsc"], "original_labels": ["M.Sc Agri"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:agri-banking-nabard', 'Agri-banking/NABARD', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["agriculture-bsc"], "original_labels": ["Agri-banking/NABARD"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:agri-tech', 'Agri-tech', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["agriculture-bsc"], "original_labels": ["Agri-tech"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-sc-biotech-micro-genetics', 'M.Sc Biotech/Micro/Genetics', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["biotech-life-sciences-umbrella"], "original_labels": ["M.Sc Biotech/Micro/Genetics"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:next:iit-jam-bt', 'IIT JAM BT', 'exam', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["biotech-life-sciences-umbrella"], "original_labels": ["IIT JAM BT"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:lab-qa', 'Lab/QA', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["biotech-life-sciences-umbrella"], "original_labels": ["Lab/QA"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-sc-forensics', 'M.Sc Forensics', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["forensic-science-bsc"], "original_labels": ["M.Sc Forensics"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:fsl-cyber-forensics', 'FSL/Cyber-forensics', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["forensic-science-bsc"], "original_labels": ["FSL/Cyber-forensics"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:law-enforcement-support', 'Law enforcement support', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["forensic-science-bsc"], "original_labels": ["Law enforcement support"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-sc-clinical-org-psych', 'M.Sc Clinical/Org Psych', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["psychology-bsc-ba"], "original_labels": ["M.Sc Clinical/Org Psych"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('professional_route:next:rci-licensing', 'RCI licensing', 'professional_route', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["psychology-bsc-ba"], "original_labels": ["RCI licensing"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:ux-hr-research', 'UX/HR research', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["psychology-bsc-ba"], "original_labels": ["UX/HR research"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:litigation', 'Litigation', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["integrated-law-llb"], "original_labels": ["Litigation"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:corporate-ip-tech-law', 'Corporate/IP/Tech law', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["integrated-law-llb"], "original_labels": ["Corporate/IP/Tech law"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('unclassified:next:judiciary-llm', 'Judiciary/LLM', 'unclassified', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["integrated-law-llb"], "original_labels": ["Judiciary/LLM"], "is_next_step_node": true}'::jsonb,
 NULL, 'unclassified', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-des', 'M.Des', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["design-bdes"], "original_labels": ["M.Des"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('specialization:next:product-ux-design', 'Product/UX design', 'specialization', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["design-bdes"], "original_labels": ["Product/UX design"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:industrial-design', 'Industrial design', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["design-bdes"], "original_labels": ["Industrial design"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-ftech', 'M.FTech', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["fashion-technology-bftech"], "original_labels": ["M.FTech"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:supply-chain-merchandising', 'Supply chain/Merchandising', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["fashion-technology-bftech"], "original_labels": ["Supply chain/Merchandising"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:apparel-tech', 'Apparel tech', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids": ["fashion-technology-bftech"], "original_labels": ["Apparel tech"], "is_next_step_node": true}'::jsonb,
 NULL, 'inferred', false)
on conflict (id) do nothing;

-- pathway_edges
insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ceb549813f0b88380d11', 'stage:class-11-12-pcmc', 'course:engineering-btech', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'engineering-btech', '{"eligibility_rule_ids": ["eligibility:engineering-btech:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:engineering-btech:1", "accepted_streams": ["PCMC", "PCMB"], "accepted_stream_for_this_edge": "PCMC", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:75c0f5d084888897ab5e', 'stage:class-11-12-pcmb', 'course:engineering-btech', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'engineering-btech', '{"eligibility_rule_ids": ["eligibility:engineering-btech:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:engineering-btech:1", "accepted_streams": ["PCMC", "PCMB"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:348fb739b70f90554214', 'stage:class-11-12-pcmc', 'course:pure-sciences-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'pure-sciences-bsc', '{"eligibility_rule_ids": ["eligibility:pure-sciences-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:pure-sciences-bsc:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMC", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6bb103962d99bb7caf76', 'stage:class-11-12-pcmb', 'course:pure-sciences-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'pure-sciences-bsc', '{"eligibility_rule_ids": ["eligibility:pure-sciences-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:pure-sciences-bsc:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d2560fedecc88991a2e3', 'stage:class-11-12-pcm', 'course:pure-sciences-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'pure-sciences-bsc', '{"eligibility_rule_ids": ["eligibility:pure-sciences-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:pure-sciences-bsc:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCM", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:384571e3c1e7d65b0032', 'stage:class-11-12-pcmc', 'course:data-science-statistics-bstat', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'data-science-statistics-bstat', '{"eligibility_rule_ids": ["eligibility:data-science-statistics-bstat:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:data-science-statistics-bstat:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMC", "applies_to_all_streams": false, "required_subjects": ["Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ca91daee1abb49eaa5c1', 'stage:class-11-12-pcmb', 'course:data-science-statistics-bstat', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'data-science-statistics-bstat', '{"eligibility_rule_ids": ["eligibility:data-science-statistics-bstat:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:data-science-statistics-bstat:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:725b1dea90ef3714df25', 'stage:class-11-12-pcm', 'course:data-science-statistics-bstat', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'data-science-statistics-bstat', '{"eligibility_rule_ids": ["eligibility:data-science-statistics-bstat:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:data-science-statistics-bstat:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCM", "applies_to_all_streams": false, "required_subjects": ["Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:404aeca7d8f8bc2ad95d', 'stage:class-11-12-pcmc', 'course:architecture-barch', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'architecture-barch', '{"eligibility_rule_ids": ["eligibility:architecture-barch:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:architecture-barch:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMC", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:eca8254ca9320e1b18fd', 'stage:class-11-12-pcmb', 'course:architecture-barch', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'architecture-barch', '{"eligibility_rule_ids": ["eligibility:architecture-barch:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:architecture-barch:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3dd4f303dd741c5283b9', 'stage:class-11-12-pcm', 'course:architecture-barch', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'architecture-barch', '{"eligibility_rule_ids": ["eligibility:architecture-barch:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:architecture-barch:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCM", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:70d5b4024c20f6efbb69', 'stage:class-11-12-pcmc', 'course:defence-nda', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'defence-nda', '{"eligibility_rule_ids": ["eligibility:defence-nda:1", "eligibility:defence-nda:2"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:defence-nda:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": "Army"}, {"eligibility_rule_id": "eligibility:defence-nda:2", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMC", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": "Air Force/Navy"}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8afa00046a56ed3e2015', 'stage:class-11-12-pcmb', 'course:defence-nda', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'defence-nda', '{"eligibility_rule_ids": ["eligibility:defence-nda:1", "eligibility:defence-nda:2"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:defence-nda:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": "Army"}, {"eligibility_rule_id": "eligibility:defence-nda:2", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": "Air Force/Navy"}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:57e94971e6ce3cca1b37', 'stage:class-11-12-pcb', 'course:defence-nda', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'defence-nda', '{"eligibility_rule_ids": ["eligibility:defence-nda:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:defence-nda:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": "Army"}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:af32c54cbfbdc2be85ec', 'stage:class-11-12-pcm', 'course:defence-nda', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'defence-nda', '{"eligibility_rule_ids": ["eligibility:defence-nda:1", "eligibility:defence-nda:2"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:defence-nda:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": "Army"}, {"eligibility_rule_id": "eligibility:defence-nda:2", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCM", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": "Air Force/Navy"}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b45a04b03e3949db8ae8', 'stage:class-11-12-other', 'course:defence-nda', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'defence-nda', '{"eligibility_rule_ids": ["eligibility:defence-nda:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:defence-nda:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": "Army"}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:eaa7d9b89520f67e9d37', 'stage:class-11-12-pcmc', 'course:aviation-pilot-training', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'aviation-pilot-training', '{"eligibility_rule_ids": ["eligibility:aviation-pilot-training:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:aviation-pilot-training:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMC", "applies_to_all_streams": false, "required_subjects": ["Physics", "Mathematics", "Class 1 medical"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:88ee42e9671bf1a1da89', 'stage:class-11-12-pcmb', 'course:aviation-pilot-training', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'aviation-pilot-training', '{"eligibility_rule_ids": ["eligibility:aviation-pilot-training:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:aviation-pilot-training:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Mathematics", "Class 1 medical"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4632a894373fee23164e', 'stage:class-11-12-pcm', 'course:aviation-pilot-training', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'aviation-pilot-training', '{"eligibility_rule_ids": ["eligibility:aviation-pilot-training:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:aviation-pilot-training:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCM", "applies_to_all_streams": false, "required_subjects": ["Physics", "Mathematics", "Class 1 medical"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b417079d96149c4a306f', 'stage:class-11-12-pcmc', 'course:merchant-navy-marine', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'merchant-navy-marine', '{"eligibility_rule_ids": ["eligibility:merchant-navy-marine:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:merchant-navy-marine:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMC", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics", "Medical fitness"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0f9373d531c226aa3e36', 'stage:class-11-12-pcmb', 'course:merchant-navy-marine', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'merchant-navy-marine', '{"eligibility_rule_ids": ["eligibility:merchant-navy-marine:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:merchant-navy-marine:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics", "Medical fitness"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2cb5d9bb3861bc6676a8', 'stage:class-11-12-pcm', 'course:merchant-navy-marine', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'merchant-navy-marine', '{"eligibility_rule_ids": ["eligibility:merchant-navy-marine:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:merchant-navy-marine:1", "accepted_streams": ["PCMC", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCM", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Mathematics", "Medical fitness"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e15932fd806bd00f5cc1', 'stage:class-11-12-pcmc', 'course:actuarial-science', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'actuarial-science', '{"eligibility_rule_ids": ["eligibility:actuarial-science:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:actuarial-science:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["Strong Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1b379790c205654f8331', 'stage:class-11-12-pcmb', 'course:actuarial-science', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'actuarial-science', '{"eligibility_rule_ids": ["eligibility:actuarial-science:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:actuarial-science:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["Strong Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b71a7205aaf3ce2becd1', 'stage:class-11-12-pcb', 'course:actuarial-science', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'actuarial-science', '{"eligibility_rule_ids": ["eligibility:actuarial-science:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:actuarial-science:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["Strong Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cc9fd3aebf192f579adb', 'stage:class-11-12-pcm', 'course:actuarial-science', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'actuarial-science', '{"eligibility_rule_ids": ["eligibility:actuarial-science:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:actuarial-science:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["Strong Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cf9f3b5e3c65d0f3bebb', 'stage:class-11-12-other', 'course:actuarial-science', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'actuarial-science', '{"eligibility_rule_ids": ["eligibility:actuarial-science:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:actuarial-science:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["Strong Mathematics"], "requires_maths": true, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cf0abf1df998e6f0a296', 'stage:class-11-12-pcmc', 'course:polytechnic-diploma', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'polytechnic-diploma', '{"eligibility_rule_ids": ["eligibility:polytechnic-diploma:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:polytechnic-diploma:1", "accepted_streams": ["PCMC", "PCMB", "PCB", "PCM"], "accepted_stream_for_this_edge": "PCMC", "applies_to_all_streams": false, "required_subjects": ["Science (10th/12th route; exact subjects vary by state/programme)"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_10_or_12_science", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c001065572ce2bb805ec', 'stage:class-11-12-pcmb', 'course:polytechnic-diploma', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'polytechnic-diploma', '{"eligibility_rule_ids": ["eligibility:polytechnic-diploma:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:polytechnic-diploma:1", "accepted_streams": ["PCMC", "PCMB", "PCB", "PCM"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Science (10th/12th route; exact subjects vary by state/programme)"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_10_or_12_science", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e738630ac74f689d79b1', 'stage:class-11-12-pcb', 'course:polytechnic-diploma', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'polytechnic-diploma', '{"eligibility_rule_ids": ["eligibility:polytechnic-diploma:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:polytechnic-diploma:1", "accepted_streams": ["PCMC", "PCMB", "PCB", "PCM"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Science (10th/12th route; exact subjects vary by state/programme)"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_10_or_12_science", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:706e566c4605856a79c6', 'stage:class-11-12-pcm', 'course:polytechnic-diploma', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'polytechnic-diploma', '{"eligibility_rule_ids": ["eligibility:polytechnic-diploma:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:polytechnic-diploma:1", "accepted_streams": ["PCMC", "PCMB", "PCB", "PCM"], "accepted_stream_for_this_edge": "PCM", "applies_to_all_streams": false, "required_subjects": ["Science (10th/12th route; exact subjects vary by state/programme)"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_10_or_12_science", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e9ff1384fe103ec77710', 'stage:class-11-12-pcmc', 'course:iti-bvoc-route', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'iti-bvoc-route', '{"eligibility_rule_ids": ["eligibility:iti-bvoc-route:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:iti-bvoc-route:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["10th/12th; specific programme requirements vary"], "requires_maths": false, "requires_bio": false, "entry_stage": "class_10_or_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:55b69357a34849e51bc4', 'stage:class-11-12-pcmb', 'course:iti-bvoc-route', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'iti-bvoc-route', '{"eligibility_rule_ids": ["eligibility:iti-bvoc-route:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:iti-bvoc-route:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["10th/12th; specific programme requirements vary"], "requires_maths": false, "requires_bio": false, "entry_stage": "class_10_or_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a10a3697048f6b3bbeb2', 'stage:class-11-12-pcb', 'course:iti-bvoc-route', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'iti-bvoc-route', '{"eligibility_rule_ids": ["eligibility:iti-bvoc-route:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:iti-bvoc-route:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["10th/12th; specific programme requirements vary"], "requires_maths": false, "requires_bio": false, "entry_stage": "class_10_or_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c3a3427f0f97baa15437', 'stage:class-11-12-pcm', 'course:iti-bvoc-route', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'iti-bvoc-route', '{"eligibility_rule_ids": ["eligibility:iti-bvoc-route:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:iti-bvoc-route:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["10th/12th; specific programme requirements vary"], "requires_maths": false, "requires_bio": false, "entry_stage": "class_10_or_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9b04cfc43489a862107c', 'stage:class-11-12-other', 'course:iti-bvoc-route', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'iti-bvoc-route', '{"eligibility_rule_ids": ["eligibility:iti-bvoc-route:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:iti-bvoc-route:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["10th/12th; specific programme requirements vary"], "requires_maths": false, "requires_bio": false, "entry_stage": "class_10_or_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1febe6b334071a1f0bc1', 'stage:class-11-12-pcb', 'course:medicine-mbbs', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'medicine-mbbs', '{"eligibility_rule_ids": ["eligibility:medicine-mbbs:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:medicine-mbbs:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e5ef5e48def1149a7829', 'stage:class-11-12-pcmb', 'course:medicine-mbbs', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'medicine-mbbs', '{"eligibility_rule_ids": ["eligibility:medicine-mbbs:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:medicine-mbbs:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c54772d936cc135db715', 'stage:class-11-12-pcb', 'course:dentistry-bds', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'dentistry-bds', '{"eligibility_rule_ids": ["eligibility:dentistry-bds:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:dentistry-bds:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7ecf883c226023f32766', 'stage:class-11-12-pcmb', 'course:dentistry-bds', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'dentistry-bds', '{"eligibility_rule_ids": ["eligibility:dentistry-bds:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:dentistry-bds:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:773e0b7bdb1770eec47d', 'stage:class-11-12-pcb', 'course:ayush-bams-bhms-bums', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'ayush-bams-bhms-bums', '{"eligibility_rule_ids": ["eligibility:ayush-bams-bhms-bums:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:ayush-bams-bhms-bums:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6c4b4390be33417b068e', 'stage:class-11-12-pcmb', 'course:ayush-bams-bhms-bums', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'ayush-bams-bhms-bums', '{"eligibility_rule_ids": ["eligibility:ayush-bams-bhms-bums:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:ayush-bams-bhms-bums:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e8d842fb7e66c8b9e946', 'stage:class-11-12-pcb', 'course:nursing-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'nursing-bsc', '{"eligibility_rule_ids": ["eligibility:nursing-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:nursing-bsc:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6a7c7ab49cd54f5f519d', 'stage:class-11-12-pcmb', 'course:nursing-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'nursing-bsc', '{"eligibility_rule_ids": ["eligibility:nursing-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:nursing-bsc:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c6618d5d99997add6f10', 'stage:class-11-12-pcm', 'course:pharmacy-bpharm', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'pharmacy-bpharm', '{"eligibility_rule_ids": ["eligibility:pharmacy-bpharm:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:pharmacy-bpharm:1", "accepted_streams": ["PCM", "PCB", "PCMB"], "accepted_stream_for_this_edge": "PCM", "applies_to_all_streams": false, "required_subjects": ["Physics/Chemistry with Mathematics or Biology route"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5ab929afdb332a3ecc2f', 'stage:class-11-12-pcb', 'course:pharmacy-bpharm', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'pharmacy-bpharm', '{"eligibility_rule_ids": ["eligibility:pharmacy-bpharm:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:pharmacy-bpharm:1", "accepted_streams": ["PCM", "PCB", "PCMB"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Physics/Chemistry with Mathematics or Biology route"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:29ef82f974eb1e9ee5e9', 'stage:class-11-12-pcmb', 'course:pharmacy-bpharm', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'pharmacy-bpharm', '{"eligibility_rule_ids": ["eligibility:pharmacy-bpharm:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:pharmacy-bpharm:1", "accepted_streams": ["PCM", "PCB", "PCMB"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics/Chemistry with Mathematics or Biology route"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bc03ffb6d7707336dc25', 'stage:class-11-12-pcb', 'course:allied-health-sciences', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'allied-health-sciences', '{"eligibility_rule_ids": ["eligibility:allied-health-sciences:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:allied-health-sciences:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:fe3723363300f7bad050', 'stage:class-11-12-pcmb', 'course:allied-health-sciences', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'allied-health-sciences', '{"eligibility_rule_ids": ["eligibility:allied-health-sciences:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:allied-health-sciences:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:263375bdec941be89731', 'stage:class-11-12-pcb', 'course:veterinary-science-bvsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'veterinary-science-bvsc', '{"eligibility_rule_ids": ["eligibility:veterinary-science-bvsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:veterinary-science-bvsc:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ae8f24c286a1d00372cf', 'stage:class-11-12-pcmb', 'course:veterinary-science-bvsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'veterinary-science-bvsc', '{"eligibility_rule_ids": ["eligibility:veterinary-science-bvsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:veterinary-science-bvsc:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f03bf4997544127b265b', 'stage:class-11-12-pcb', 'course:agriculture-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'agriculture-bsc', '{"eligibility_rule_ids": ["eligibility:agriculture-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:agriculture-bsc:1", "accepted_streams": ["PCB", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Physics/Chemistry with Biology or Mathematics route"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:409984ce3a056a631c92', 'stage:class-11-12-pcmb', 'course:agriculture-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'agriculture-bsc', '{"eligibility_rule_ids": ["eligibility:agriculture-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:agriculture-bsc:1", "accepted_streams": ["PCB", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics/Chemistry with Biology or Mathematics route"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c96ed31f298cdf04f738', 'stage:class-11-12-pcm', 'course:agriculture-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'agriculture-bsc', '{"eligibility_rule_ids": ["eligibility:agriculture-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:agriculture-bsc:1", "accepted_streams": ["PCB", "PCMB", "PCM"], "accepted_stream_for_this_edge": "PCM", "applies_to_all_streams": false, "required_subjects": ["Physics/Chemistry with Biology or Mathematics route"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8877ff8286fcabe7151c', 'stage:class-11-12-pcb', 'course:biotech-life-sciences-umbrella', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'biotech-life-sciences-umbrella', '{"eligibility_rule_ids": ["eligibility:biotech-life-sciences-umbrella:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:biotech-life-sciences-umbrella:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:40bbe65b67d4c4b70d59', 'stage:class-11-12-pcmb', 'course:biotech-life-sciences-umbrella', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'biotech-life-sciences-umbrella', '{"eligibility_rule_ids": ["eligibility:biotech-life-sciences-umbrella:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:biotech-life-sciences-umbrella:1", "accepted_streams": ["PCB", "PCMB"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Physics", "Chemistry", "Biology"], "requires_maths": false, "requires_bio": true, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:dca0ef1f50dffadb33e8', 'stage:class-11-12-pcm', 'course:forensic-science-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'forensic-science-bsc', '{"eligibility_rule_ids": ["eligibility:forensic-science-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:forensic-science-bsc:1", "accepted_streams": ["PCM", "PCB", "PCMB"], "accepted_stream_for_this_edge": "PCM", "applies_to_all_streams": false, "required_subjects": ["Science subjects"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d89f960c3945e115b725', 'stage:class-11-12-pcb', 'course:forensic-science-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'forensic-science-bsc', '{"eligibility_rule_ids": ["eligibility:forensic-science-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:forensic-science-bsc:1", "accepted_streams": ["PCM", "PCB", "PCMB"], "accepted_stream_for_this_edge": "PCB", "applies_to_all_streams": false, "required_subjects": ["Science subjects"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:91d45f1b0321527f3b27', 'stage:class-11-12-pcmb', 'course:forensic-science-bsc', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'forensic-science-bsc', '{"eligibility_rule_ids": ["eligibility:forensic-science-bsc:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:forensic-science-bsc:1", "accepted_streams": ["PCM", "PCB", "PCMB"], "accepted_stream_for_this_edge": "PCMB", "applies_to_all_streams": false, "required_subjects": ["Science subjects"], "requires_maths": null, "requires_bio": null, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:907e5d50d70c0b9e7e7c', 'stage:class-11-12-pcmc', 'course:psychology-bsc-ba', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'psychology-bsc-ba', '{"eligibility_rule_ids": ["eligibility:psychology-bsc-ba:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:psychology-bsc-ba:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:223b9121ea68561e7e60', 'stage:class-11-12-pcmb', 'course:psychology-bsc-ba', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'psychology-bsc-ba', '{"eligibility_rule_ids": ["eligibility:psychology-bsc-ba:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:psychology-bsc-ba:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:da83b8e78dc4ae255970', 'stage:class-11-12-pcb', 'course:psychology-bsc-ba', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'psychology-bsc-ba', '{"eligibility_rule_ids": ["eligibility:psychology-bsc-ba:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:psychology-bsc-ba:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d5ed8c7c37c3145ffcd0', 'stage:class-11-12-pcm', 'course:psychology-bsc-ba', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'psychology-bsc-ba', '{"eligibility_rule_ids": ["eligibility:psychology-bsc-ba:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:psychology-bsc-ba:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1fccf5a86bc8896e5b84', 'stage:class-11-12-other', 'course:psychology-bsc-ba', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'psychology-bsc-ba', '{"eligibility_rule_ids": ["eligibility:psychology-bsc-ba:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:psychology-bsc-ba:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ce7b702d2ef08d970cff', 'stage:class-11-12-pcmc', 'course:integrated-law-llb', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'integrated-law-llb', '{"eligibility_rule_ids": ["eligibility:integrated-law-llb:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:integrated-law-llb:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c7e2361b38eb9ea8beb1', 'stage:class-11-12-pcmb', 'course:integrated-law-llb', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'integrated-law-llb', '{"eligibility_rule_ids": ["eligibility:integrated-law-llb:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:integrated-law-llb:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:432c2519da30e000651a', 'stage:class-11-12-pcb', 'course:integrated-law-llb', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'integrated-law-llb', '{"eligibility_rule_ids": ["eligibility:integrated-law-llb:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:integrated-law-llb:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7783ee39c42e6009442a', 'stage:class-11-12-pcm', 'course:integrated-law-llb', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'integrated-law-llb', '{"eligibility_rule_ids": ["eligibility:integrated-law-llb:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:integrated-law-llb:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:70de36d588a73f8074ce', 'stage:class-11-12-other', 'course:integrated-law-llb', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'integrated-law-llb', '{"eligibility_rule_ids": ["eligibility:integrated-law-llb:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:integrated-law-llb:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:857bc02e8c0487f20a07', 'stage:class-11-12-pcmc', 'course:design-bdes', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'design-bdes', '{"eligibility_rule_ids": ["eligibility:design-bdes:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:design-bdes:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:301b650f3a3fbe963717', 'stage:class-11-12-pcmb', 'course:design-bdes', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'design-bdes', '{"eligibility_rule_ids": ["eligibility:design-bdes:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:design-bdes:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bdf9abc3f30d40e96b07', 'stage:class-11-12-pcb', 'course:design-bdes', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'design-bdes', '{"eligibility_rule_ids": ["eligibility:design-bdes:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:design-bdes:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5f8db37c0e5b2f50ba80', 'stage:class-11-12-pcm', 'course:design-bdes', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'design-bdes', '{"eligibility_rule_ids": ["eligibility:design-bdes:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:design-bdes:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c3c4ea00727fde51a0e7', 'stage:class-11-12-other', 'course:design-bdes', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'design-bdes', '{"eligibility_rule_ids": ["eligibility:design-bdes:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:design-bdes:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": [], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:da7ac8a43a8c44b06e30', 'stage:class-11-12-pcmc', 'course:fashion-technology-bftech', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'fashion-technology-bftech', '{"eligibility_rule_ids": ["eligibility:fashion-technology-bftech:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:fashion-technology-bftech:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["PCM/CS helpful for technical tracks"], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b281007e87125815bfba', 'stage:class-11-12-pcmb', 'course:fashion-technology-bftech', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'fashion-technology-bftech', '{"eligibility_rule_ids": ["eligibility:fashion-technology-bftech:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:fashion-technology-bftech:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["PCM/CS helpful for technical tracks"], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ffb57d09cd6d7dbff350', 'stage:class-11-12-pcb', 'course:fashion-technology-bftech', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'fashion-technology-bftech', '{"eligibility_rule_ids": ["eligibility:fashion-technology-bftech:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:fashion-technology-bftech:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["PCM/CS helpful for technical tracks"], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:058683f1f75abf152b92', 'stage:class-11-12-pcm', 'course:fashion-technology-bftech', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'fashion-technology-bftech', '{"eligibility_rule_ids": ["eligibility:fashion-technology-bftech:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:fashion-technology-bftech:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["PCM/CS helpful for technical tracks"], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bc17101e1dbca198a972', 'stage:class-11-12-other', 'course:fashion-technology-bftech', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'fashion-technology-bftech', '{"eligibility_rule_ids": ["eligibility:fashion-technology-bftech:1"], "eligibility_routes": [{"eligibility_rule_id": "eligibility:fashion-technology-bftech:1", "accepted_streams": ["ANY"], "accepted_stream_for_this_edge": "ANY", "applies_to_all_streams": true, "required_subjects": ["PCM/CS helpful for technical tracks"], "requires_maths": false, "requires_bio": false, "entry_stage": "class_12", "route_label": null}], "verification_status": "needs_review"}'::jsonb,
 0.7, 'needs_review', 'Eligibility route(s) extracted from supplied eligibility text. Verify the current official admission criteria.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5c9cdd9017ee8234d77e', 'stage:class-10', 'course:polytechnic-diploma', 'alternative_route',
 '10th-entry route stated in source eligibility', 'polytechnic-diploma', '{"eligibility_rule_ids": ["eligibility:polytechnic-diploma:1"], "original_eligibility": "10th/12th science", "entry_stage": "class_10_or_12"}'::jsonb,
 0.9, 'source_supported', 'The original eligibility text explicitly mentions 10th.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5120bafdd3182c235c6b', 'stage:class-10', 'course:iti-bvoc-route', 'alternative_route',
 '10th-entry route stated in source eligibility', 'iti-bvoc-route', '{"eligibility_rule_ids": ["eligibility:iti-bvoc-route:1"], "original_eligibility": "10th/12th", "entry_stage": "class_10_or_12"}'::jsonb,
 0.9, 'source_supported', 'The original eligibility text explicitly mentions 10th.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:37dfd573d914f62d481e', 'course:engineering-btech', 'qualification:engineering-btech:b-tech-b-e', 'qualification',
 'Completes / awards B.Tech/B.E.', 'engineering-btech', '{"original_degree_text": "B.Tech/B.E., 4 years", "duration": "4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3f3a59b5f54c162f2d66', 'course:pure-sciences-bsc', 'qualification:pure-sciences-bsc:b-sc-b-sc-hons', 'qualification',
 'Completes / awards B.Sc / B.Sc (Hons)', 'pure-sciences-bsc', '{"original_degree_text": "B.Sc / B.Sc (Hons), 3-4 years", "duration": "3-4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f85f72ea721df9374b9a', 'course:data-science-statistics-bstat', 'qualification:data-science-statistics-bstat:b-stat-b-math-b-sc', 'qualification',
 'Completes / awards B.Stat / B.Math / B.Sc', 'data-science-statistics-bstat', '{"original_degree_text": "B.Stat / B.Math / B.Sc, 3-4 years", "duration": "3-4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5c2c18d332631d1d3373', 'course:architecture-barch', 'qualification:architecture-barch:b-arch', 'qualification',
 'Completes / awards B.Arch', 'architecture-barch', '{"original_degree_text": "B.Arch, 5 years", "duration": "5 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ea562c474216c973e24e', 'course:defence-nda', 'qualification:defence-nda:b-sc-b-tech-plus-military-training', 'qualification',
 'Completes / awards B.Sc / B.Tech + Military Training', 'defence-nda', '{"original_degree_text": "B.Sc / B.Tech + Military Training", "duration": null}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c537dea3d79585ff7a75', 'course:aviation-pilot-training', 'qualification:aviation-pilot-training:cpl-b-sc-aviation', 'qualification',
 'Completes / awards CPL / B.Sc Aviation', 'aviation-pilot-training', '{"original_degree_text": "CPL / B.Sc Aviation", "duration": null}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:49dcac36876f4aa71a9e', 'course:merchant-navy-marine', 'qualification:merchant-navy-marine:b-tech-marine-engg-b-sc-nautical-sci', 'qualification',
 'Completes / awards B.Tech Marine Engg / B.Sc Nautical Sci', 'merchant-navy-marine', '{"original_degree_text": "B.Tech Marine Engg / B.Sc Nautical Sci, 3-4 years", "duration": "3-4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d1d26c081eebf11b66bd', 'course:actuarial-science', 'qualification:actuarial-science:professional-exams-plus-ug-degree', 'qualification',
 'Completes / awards Professional exams + UG degree', 'actuarial-science', '{"original_degree_text": "Professional exams + UG degree", "duration": null}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8dd5d3ac6bdeddfd2031', 'course:polytechnic-diploma', 'qualification:polytechnic-diploma:diploma-in-engineering', 'qualification',
 'Completes / awards Diploma in Engineering', 'polytechnic-diploma', '{"original_degree_text": "Diploma in Engineering, 2-3 years", "duration": "2-3 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:288977b645f31b24fe6e', 'course:iti-bvoc-route', 'qualification:iti-bvoc-route:iti-b-voc', 'qualification',
 'Completes / awards ITI / B.Voc', 'iti-bvoc-route', '{"original_degree_text": "ITI / B.Voc, 1-3 years", "duration": "1-3 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:760ad6a0be8d27fe46f8', 'course:medicine-mbbs', 'qualification:medicine-mbbs:mbbs', 'qualification',
 'Completes / awards MBBS', 'medicine-mbbs', '{"original_degree_text": "MBBS, 5.5 years incl. internship", "duration": "5.5 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:43c67522e3460dfb7ece', 'course:dentistry-bds', 'qualification:dentistry-bds:bds', 'qualification',
 'Completes / awards BDS', 'dentistry-bds', '{"original_degree_text": "BDS, 5 years incl. internship", "duration": "5 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7d3a2e6fc09f2693667d', 'course:ayush-bams-bhms-bums', 'qualification:ayush-bams-bhms-bums:bams-bhms-bums-bsms', 'qualification',
 'Completes / awards BAMS/BHMS/BUMS/BSMS', 'ayush-bams-bhms-bums', '{"original_degree_text": "BAMS/BHMS/BUMS/BSMS, 5.5 years", "duration": "5.5 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:96c736c7a48c19aa9a7d', 'course:nursing-bsc', 'qualification:nursing-bsc:b-sc-nursing', 'qualification',
 'Completes / awards B.Sc Nursing', 'nursing-bsc', '{"original_degree_text": "B.Sc Nursing, 4 years", "duration": "4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7a121f9b700005bb32fb', 'course:pharmacy-bpharm', 'qualification:pharmacy-bpharm:b-pharm', 'qualification',
 'Completes / awards B.Pharm', 'pharmacy-bpharm', '{"original_degree_text": "B.Pharm, 4 years", "duration": "4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b5cda2548286b2b20f05', 'course:allied-health-sciences', 'qualification:allied-health-sciences:bpt-b-sc-allied-health-3-4-5-years', 'qualification',
 'Completes / awards BPT / B.Sc Allied Health, 3-4.5 years', 'allied-health-sciences', '{"original_degree_text": "BPT / B.Sc Allied Health, 3-4.5 years", "duration": "4.5 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:166736b98be76edfb817', 'course:veterinary-science-bvsc', 'qualification:veterinary-science-bvsc:b-v-sc-and-ah', 'qualification',
 'Completes / awards B.V.Sc & AH', 'veterinary-science-bvsc', '{"original_degree_text": "B.V.Sc & AH, 5.5 years", "duration": "5.5 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:23892984eda42ae10b1e', 'course:agriculture-bsc', 'qualification:agriculture-bsc:b-sc-hons-agriculture', 'qualification',
 'Completes / awards B.Sc (Hons) Agriculture', 'agriculture-bsc', '{"original_degree_text": "B.Sc (Hons) Agriculture, 4 years", "duration": "4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:60f092c9d8341a2d2e87', 'course:biotech-life-sciences-umbrella', 'qualification:biotech-life-sciences-umbrella:b-sc-b-sc-hons', 'qualification',
 'Completes / awards B.Sc / B.Sc (Hons)', 'biotech-life-sciences-umbrella', '{"original_degree_text": "B.Sc / B.Sc (Hons), 3-4 years", "duration": "3-4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:efaff7b4e7939379f453', 'course:forensic-science-bsc', 'qualification:forensic-science-bsc:b-sc-forensic-science', 'qualification',
 'Completes / awards B.Sc Forensic Science', 'forensic-science-bsc', '{"original_degree_text": "B.Sc Forensic Science, 3-4 years", "duration": "3-4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:093290848ad665a25db7', 'course:psychology-bsc-ba', 'qualification:psychology-bsc-ba:b-sc-b-a-psychology', 'qualification',
 'Completes / awards B.Sc/B.A Psychology', 'psychology-bsc-ba', '{"original_degree_text": "B.Sc/B.A Psychology, 3-4 years", "duration": "3-4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:dbcef0841ea947d5c62e', 'course:integrated-law-llb', 'qualification:integrated-law-llb:integrated-llb', 'qualification',
 'Completes / awards Integrated LLB', 'integrated-law-llb', '{"original_degree_text": "Integrated LLB, 5 years", "duration": "5 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cb89428f2c64c797b54c', 'course:design-bdes', 'qualification:design-bdes:b-des', 'qualification',
 'Completes / awards B.Des', 'design-bdes', '{"original_degree_text": "B.Des, 4 years", "duration": "4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f041a833b06ff9cd91c6', 'course:fashion-technology-bftech', 'qualification:fashion-technology-bftech:b-ftech', 'qualification',
 'Completes / awards B.FTech', 'fashion-technology-bftech', '{"original_degree_text": "B.FTech, 4 years", "duration": "4 years"}'::jsonb,
 0.85, 'inferred', 'Qualification node extracted from the supplied degree field; review the exact programme award wording.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b54970b695e6ff7df8e9', 'qualification:engineering-btech:b-tech-b-e', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'engineering-btech', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e46e690de5d89a314cd9', 'qualification:pure-sciences-bsc:b-sc-b-sc-hons', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'pure-sciences-bsc', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:93dc6b2742424c34c748', 'qualification:data-science-statistics-bstat:b-stat-b-math-b-sc', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'data-science-statistics-bstat', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:56f331ca19970e5d51f5', 'qualification:architecture-barch:b-arch', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'architecture-barch', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:449f3481ea073a2723e0', 'qualification:defence-nda:b-sc-b-tech-plus-military-training', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'defence-nda', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cb655e7d7786a89a4d98', 'qualification:aviation-pilot-training:cpl-b-sc-aviation', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'aviation-pilot-training', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:60d08195c1c7c38652ed', 'qualification:merchant-navy-marine:b-tech-marine-engg-b-sc-nautical-sci', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'merchant-navy-marine', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4f0cee0233b654ea3a4b', 'qualification:actuarial-science:professional-exams-plus-ug-degree', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'actuarial-science', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:45890d8cebfdc05d2b7b', 'qualification:medicine-mbbs:mbbs', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'medicine-mbbs', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b9c80d54e3375b76230a', 'qualification:dentistry-bds:bds', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'dentistry-bds', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4afac1b13dde143a08ed', 'qualification:ayush-bams-bhms-bums:bams-bhms-bums-bsms', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'ayush-bams-bhms-bums', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:fff70227e9c673a518fb', 'qualification:nursing-bsc:b-sc-nursing', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'nursing-bsc', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:53da9e33fa4aea04aa6b', 'qualification:pharmacy-bpharm:b-pharm', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'pharmacy-bpharm', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c5b26b2327d64e1087a4', 'qualification:allied-health-sciences:bpt-b-sc-allied-health-3-4-5-years', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'allied-health-sciences', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5c2738a621bab2354257', 'qualification:veterinary-science-bvsc:b-v-sc-and-ah', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'veterinary-science-bvsc', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f377df25390ca03da9d1', 'qualification:agriculture-bsc:b-sc-hons-agriculture', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'agriculture-bsc', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:285411fd9fd420accb27', 'qualification:biotech-life-sciences-umbrella:b-sc-b-sc-hons', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'biotech-life-sciences-umbrella', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:fd60dfd282bb9fb455d7', 'qualification:forensic-science-bsc:b-sc-forensic-science', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'forensic-science-bsc', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e6a0ef62331130b84ad8', 'qualification:psychology-bsc-ba:b-sc-b-a-psychology', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'psychology-bsc-ba', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:53b4f84e87e08137262b', 'qualification:integrated-law-llb:integrated-llb', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'integrated-law-llb', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:fd7afde0fa0fa4476078', 'qualification:design-bdes:b-des', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'design-bdes', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4dab54abf2e309d3657f', 'qualification:fashion-technology-bftech:b-ftech', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'fashion-technology-bftech', '{"possible_entry_to_postgraduate_or_professional_routes": true}'::jsonb,
 0.65, 'inferred', 'Degree field explicitly contains a bachelor’s/undergraduate award marker; civil-services source says any bachelor’s degree.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:52bcbe444f08a208e9ea', 'exam:entry:jee-main', 'course:engineering-btech', 'listed_entrance_route',
 'Listed admission route to Engineering (B.Tech/B.E.)', 'engineering-btech', '{"mandatory_status": "not_established", "original_entrance_exam_label": "JEE Main"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d0880f3492c8b837a692', 'exam:entry:jee-advanced', 'course:engineering-btech', 'listed_entrance_route',
 'Listed admission route to Engineering (B.Tech/B.E.)', 'engineering-btech', '{"mandatory_status": "not_established", "original_entrance_exam_label": "JEE Advanced"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:099b45314f2817dba4e0', 'exam:entry:state-cets', 'course:engineering-btech', 'listed_entrance_route',
 'Listed admission route to Engineering (B.Tech/B.E.)', 'engineering-btech', '{"mandatory_status": "not_established", "original_entrance_exam_label": "State CETs"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cb04f6e01bd4dc1225f3', 'exam:entry:bitsat', 'course:engineering-btech', 'listed_entrance_route',
 'Listed admission route to Engineering (B.Tech/B.E.)', 'engineering-btech', '{"mandatory_status": "not_established", "original_entrance_exam_label": "BITSAT"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7e218e08bd2d630803e2', 'exam:entry:viteee', 'course:engineering-btech', 'listed_entrance_route',
 'Listed admission route to Engineering (B.Tech/B.E.)', 'engineering-btech', '{"mandatory_status": "not_established", "original_entrance_exam_label": "VITEEE"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:46daac4c8db4d613f4ee', 'exam:entry:cuet-ug', 'course:pure-sciences-bsc', 'listed_entrance_route',
 'Listed admission route to Pure Sciences (Physics/Chem/Math/Stat B.Sc)', 'pure-sciences-bsc', '{"mandatory_status": "not_established", "original_entrance_exam_label": "CUET-UG"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:db6373af90bbe2803165', 'exam:entry:state-merit', 'course:pure-sciences-bsc', 'listed_entrance_route',
 'Listed admission route to Pure Sciences (Physics/Chem/Math/Stat B.Sc)', 'pure-sciences-bsc', '{"mandatory_status": "not_established", "original_entrance_exam_label": "State merit"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2b7c7b17425cae44e017', 'exam:entry:university-tests', 'course:pure-sciences-bsc', 'listed_entrance_route',
 'Listed admission route to Pure Sciences (Physics/Chem/Math/Stat B.Sc)', 'pure-sciences-bsc', '{"mandatory_status": "not_established", "original_entrance_exam_label": "University tests"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:48b02d4ee395d06d508d', 'exam:entry:isi-admission-test', 'course:data-science-statistics-bstat', 'listed_entrance_route',
 'Listed admission route to Data Science & Statistics (B.Stat/B.Math/B.Sc)', 'data-science-statistics-bstat', '{"mandatory_status": "not_established", "original_entrance_exam_label": "ISI Admission Test"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:26f09f3825f7ad261356', 'exam:entry:cmi-entrance', 'course:data-science-statistics-bstat', 'listed_entrance_route',
 'Listed admission route to Data Science & Statistics (B.Stat/B.Math/B.Sc)', 'data-science-statistics-bstat', '{"mandatory_status": "not_established", "original_entrance_exam_label": "CMI Entrance"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1f9c7aa669ef7a89a732', 'exam:entry:cuet-ug', 'course:data-science-statistics-bstat', 'listed_entrance_route',
 'Listed admission route to Data Science & Statistics (B.Stat/B.Math/B.Sc)', 'data-science-statistics-bstat', '{"mandatory_status": "not_established", "original_entrance_exam_label": "CUET-UG"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ed9ef5f6e0f4c8baebdb', 'exam:entry:nata', 'course:architecture-barch', 'listed_entrance_route',
 'Listed admission route to Architecture (B.Arch)', 'architecture-barch', '{"mandatory_status": "not_established", "original_entrance_exam_label": "NATA"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:05e2e5b0111375a2cb2b', 'exam:entry:jee-main-paper-2', 'course:architecture-barch', 'listed_entrance_route',
 'Listed admission route to Architecture (B.Arch)', 'architecture-barch', '{"mandatory_status": "not_established", "original_entrance_exam_label": "JEE Main Paper 2"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:fe65c57cf76ff3a31cf0', 'exam:entry:upsc-nda-and-na', 'course:defence-nda', 'listed_entrance_route',
 'Listed admission route to Defence Officer Entry (NDA)', 'defence-nda', '{"mandatory_status": "not_established", "original_entrance_exam_label": "UPSC NDA & NA"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:469c960dd36bd78eea4b', 'exam:entry:dgca-exams', 'course:aviation-pilot-training', 'listed_entrance_route',
 'Listed admission route to Aviation & Commercial Pilot Training (CPL)', 'aviation-pilot-training', '{"mandatory_status": "not_established", "original_entrance_exam_label": "DGCA exams"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7316280771e4341f20e5', 'exam:entry:airline-cadet-tests', 'course:aviation-pilot-training', 'listed_entrance_route',
 'Listed admission route to Aviation & Commercial Pilot Training (CPL)', 'aviation-pilot-training', '{"mandatory_status": "not_established", "original_entrance_exam_label": "Airline cadet tests"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d95db0c15c62d3137da3', 'exam:entry:b-sc-aviation-tests', 'course:aviation-pilot-training', 'listed_entrance_route',
 'Listed admission route to Aviation & Commercial Pilot Training (CPL)', 'aviation-pilot-training', '{"mandatory_status": "not_established", "original_entrance_exam_label": "B.Sc Aviation tests"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6ddd83688a505fb9fbfd', 'exam:entry:imu-cet', 'course:merchant-navy-marine', 'listed_entrance_route',
 'Listed admission route to Merchant Navy & Marine Engineering', 'merchant-navy-marine', '{"mandatory_status": "not_established", "original_entrance_exam_label": "IMU-CET"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0cf81135968a25a1b808', 'exam:entry:company-sponsorship-tests', 'course:merchant-navy-marine', 'listed_entrance_route',
 'Listed admission route to Merchant Navy & Marine Engineering', 'merchant-navy-marine', '{"mandatory_status": "not_established", "original_entrance_exam_label": "Company sponsorship tests"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2a13eedff4ffa2634e12', 'exam:entry:acet-iai', 'course:actuarial-science', 'listed_entrance_route',
 'Listed admission route to Actuarial Science', 'actuarial-science', '{"mandatory_status": "not_established", "original_entrance_exam_label": "ACET (IAI)"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:29375cacebd3a9995f3d', 'exam:entry:ifoa-papers', 'course:actuarial-science', 'listed_entrance_route',
 'Listed admission route to Actuarial Science', 'actuarial-science', '{"mandatory_status": "not_established", "original_entrance_exam_label": "IFoA papers"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8b163364807689a85f81', 'exam:entry:state-polytechnic-cets', 'course:polytechnic-diploma', 'listed_entrance_route',
 'Listed admission route to Polytechnic Diploma Route', 'polytechnic-diploma', '{"mandatory_status": "not_established", "original_entrance_exam_label": "State Polytechnic CETs"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ddc8ea8441c81f0f96ff', 'exam:entry:ncvt-state-iti', 'course:iti-bvoc-route', 'listed_entrance_route',
 'Listed admission route to ITI & B.Voc Applied Tracks', 'iti-bvoc-route', '{"mandatory_status": "not_established", "original_entrance_exam_label": "NCVT/State ITI"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a3dc1dae59042033a41e', 'exam:entry:university-nsqf-entry', 'course:iti-bvoc-route', 'listed_entrance_route',
 'Listed admission route to ITI & B.Voc Applied Tracks', 'iti-bvoc-route', '{"mandatory_status": "not_established", "original_entrance_exam_label": "University/NSQF entry"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:486f94f8c1326d99e8d9', 'exam:entry:neet-ug', 'course:medicine-mbbs', 'listed_entrance_route',
 'Listed admission route to Medicine (MBBS)', 'medicine-mbbs', '{"mandatory_status": "not_established", "original_entrance_exam_label": "NEET-UG"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:04aa2ac08a3f342a73ba', 'exam:entry:neet-ug', 'course:dentistry-bds', 'listed_entrance_route',
 'Listed admission route to Dentistry (BDS)', 'dentistry-bds', '{"mandatory_status": "not_established", "original_entrance_exam_label": "NEET-UG"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cc69bbdd8eb97f7fb873', 'exam:entry:neet-ug', 'course:ayush-bams-bhms-bums', 'listed_entrance_route',
 'Listed admission route to AYUSH (BAMS / BHMS / BUMS / BSMS)', 'ayush-bams-bhms-bums', '{"mandatory_status": "not_established", "original_entrance_exam_label": "NEET-UG"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:072b28da0f0e5894a730', 'exam:entry:state-ayush-counseling', 'course:ayush-bams-bhms-bums', 'listed_entrance_route',
 'Listed admission route to AYUSH (BAMS / BHMS / BUMS / BSMS)', 'ayush-bams-bhms-bums', '{"mandatory_status": "not_established", "original_entrance_exam_label": "State AYUSH counseling"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:be5a3f032c9d8b09f0ef', 'exam:entry:neet-ug-aiims-nursing-state-exams', 'course:nursing-bsc', 'listed_entrance_route',
 'Listed admission route to Nursing (B.Sc Nursing)', 'nursing-bsc', '{"mandatory_status": "not_established", "original_entrance_exam_label": "NEET-UG / AIIMS Nursing / State exams"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:91f7d2a0b0eb0a8869e1', 'exam:entry:state-cets', 'course:pharmacy-bpharm', 'listed_entrance_route',
 'Listed admission route to Pharmacy (B.Pharm)', 'pharmacy-bpharm', '{"mandatory_status": "not_established", "original_entrance_exam_label": "State CETs"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4d8c8f014d9f012589c6', 'exam:entry:cuet-ug', 'course:pharmacy-bpharm', 'listed_entrance_route',
 'Listed admission route to Pharmacy (B.Pharm)', 'pharmacy-bpharm', '{"mandatory_status": "not_established", "original_entrance_exam_label": "CUET-UG"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e0e2e270502db42999d2', 'exam:entry:bitsat-pharm', 'course:pharmacy-bpharm', 'listed_entrance_route',
 'Listed admission route to Pharmacy (B.Pharm)', 'pharmacy-bpharm', '{"mandatory_status": "not_established", "original_entrance_exam_label": "BITSAT Pharm"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:49ee05c686a51aa8a371', 'exam:entry:state-cets', 'course:allied-health-sciences', 'listed_entrance_route',
 'Listed admission route to Allied Health Sciences (BPT / BMLT / Imaging)', 'allied-health-sciences', '{"mandatory_status": "not_established", "original_entrance_exam_label": "State CETs"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2d0cb3977bb2935808d1', 'exam:entry:cuet-ug', 'course:allied-health-sciences', 'listed_entrance_route',
 'Listed admission route to Allied Health Sciences (BPT / BMLT / Imaging)', 'allied-health-sciences', '{"mandatory_status": "not_established", "original_entrance_exam_label": "CUET-UG"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5f1f64c8bad2b1a306ba', 'exam:entry:institute-tests', 'course:allied-health-sciences', 'listed_entrance_route',
 'Listed admission route to Allied Health Sciences (BPT / BMLT / Imaging)', 'allied-health-sciences', '{"mandatory_status": "not_established", "original_entrance_exam_label": "Institute tests"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:68f38256cbeb59e196ae', 'exam:entry:neet-ug-vci-state-vet-exams', 'course:veterinary-science-bvsc', 'listed_entrance_route',
 'Listed admission route to Veterinary Science (B.V.Sc & AH)', 'veterinary-science-bvsc', '{"mandatory_status": "not_established", "original_entrance_exam_label": "NEET-UG / VCI / State vet exams"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f8550f583c76fa4fc5ca', 'exam:entry:icar-aieea', 'course:agriculture-bsc', 'listed_entrance_route',
 'Listed admission route to Agriculture (B.Sc Agriculture)', 'agriculture-bsc', '{"mandatory_status": "not_established", "original_entrance_exam_label": "ICAR AIEEA"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bdc220bd62916a2b67ea', 'exam:entry:state-agri-cets', 'course:agriculture-bsc', 'listed_entrance_route',
 'Listed admission route to Agriculture (B.Sc Agriculture)', 'agriculture-bsc', '{"mandatory_status": "not_established", "original_entrance_exam_label": "State Agri CETs"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:16152a0413df38a8eb77', 'exam:entry:cuet-ug', 'course:biotech-life-sciences-umbrella', 'listed_entrance_route',
 'Listed admission route to B.Sc Life Sciences & Specializations (Umbrella)', 'biotech-life-sciences-umbrella', '{"mandatory_status": "not_established", "original_entrance_exam_label": "CUET-UG"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4120be155f32b2bbf383', 'exam:entry:merit-university-tests', 'course:biotech-life-sciences-umbrella', 'listed_entrance_route',
 'Listed admission route to B.Sc Life Sciences & Specializations (Umbrella)', 'biotech-life-sciences-umbrella', '{"mandatory_status": "not_established", "original_entrance_exam_label": "Merit/University tests"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ca5a509030b46f9f87a7', 'exam:entry:nfat-cuet-ug', 'course:forensic-science-bsc', 'listed_entrance_route',
 'Listed admission route to Forensic Science (B.Sc)', 'forensic-science-bsc', '{"mandatory_status": "not_established", "original_entrance_exam_label": "NFAT / CUET-UG"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4d0b598d3e1603d1c7c6', 'exam:entry:university-tests', 'course:forensic-science-bsc', 'listed_entrance_route',
 'Listed admission route to Forensic Science (B.Sc)', 'forensic-science-bsc', '{"mandatory_status": "not_established", "original_entrance_exam_label": "University tests"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b079558878af3c062eac', 'exam:entry:cuet-ug', 'course:psychology-bsc-ba', 'listed_entrance_route',
 'Listed admission route to Psychology (B.Sc / B.A)', 'psychology-bsc-ba', '{"mandatory_status": "not_established", "original_entrance_exam_label": "CUET-UG"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f9bd4bf51e4b0fe09ac0', 'exam:entry:christ-university-tests', 'course:psychology-bsc-ba', 'listed_entrance_route',
 'Listed admission route to Psychology (B.Sc / B.A)', 'psychology-bsc-ba', '{"mandatory_status": "not_established", "original_entrance_exam_label": "Christ/University tests"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:68cdd33fd6dac6e6d859', 'exam:entry:clat', 'course:integrated-law-llb', 'listed_entrance_route',
 'Listed admission route to Integrated Law (BA/BBA/B.Sc LLB)', 'integrated-law-llb', '{"mandatory_status": "not_established", "original_entrance_exam_label": "CLAT"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:82ef938ec8899b95c4b5', 'exam:entry:ailet', 'course:integrated-law-llb', 'listed_entrance_route',
 'Listed admission route to Integrated Law (BA/BBA/B.Sc LLB)', 'integrated-law-llb', '{"mandatory_status": "not_established", "original_entrance_exam_label": "AILET"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a5ab429417b32c8bb2de', 'exam:entry:slat-mht-cet-law', 'course:integrated-law-llb', 'listed_entrance_route',
 'Listed admission route to Integrated Law (BA/BBA/B.Sc LLB)', 'integrated-law-llb', '{"mandatory_status": "not_established", "original_entrance_exam_label": "SLAT/MHT-CET Law"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:06725189656f77a460fc', 'exam:entry:uceed', 'course:design-bdes', 'listed_entrance_route',
 'Listed admission route to Design (B.Des — Product, UX, Interaction)', 'design-bdes', '{"mandatory_status": "not_established", "original_entrance_exam_label": "UCEED"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1b4a1596c074fa976f57', 'exam:entry:nid-dat', 'course:design-bdes', 'listed_entrance_route',
 'Listed admission route to Design (B.Des — Product, UX, Interaction)', 'design-bdes', '{"mandatory_status": "not_established", "original_entrance_exam_label": "NID DAT"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a7c816dee139ec491597', 'exam:entry:mitid-institute-tests', 'course:design-bdes', 'listed_entrance_route',
 'Listed admission route to Design (B.Des — Product, UX, Interaction)', 'design-bdes', '{"mandatory_status": "not_established", "original_entrance_exam_label": "MITID/Institute tests"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c3d6a434afccb3a5e36a', 'exam:entry:nift-entrance-exam', 'course:fashion-technology-bftech', 'listed_entrance_route',
 'Listed admission route to Fashion Technology (B.FTech / Apparel Prod)', 'fashion-technology-bftech', '{"mandatory_status": "not_established", "original_entrance_exam_label": "NIFT Entrance Exam"}'::jsonb,
 0.95, 'source_supported', 'Copied from the source entrance_exams array; not necessarily mandatory for all institutions or routes.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7d7f939d1507dfa3bfc8', 'qualification:engineering-btech:b-tech-b-e', 'qualification:next:m-tech', 'further_study',
 'M.Tech', 'engineering-btech', '{"original_next_step_label": "M.Tech", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9e810018fcd0f55d1841', 'qualification:engineering-btech:b-tech-b-e', 'qualification:next:mba', 'further_study',
 'MBA', 'engineering-btech', '{"original_next_step_label": "MBA", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:08da3ce7278bedadf061', 'qualification:engineering-btech:b-tech-b-e', 'career:next:software-core-job', 'career_outcome',
 'Software/Core job', 'engineering-btech', '{"original_next_step_label": "Software/Core job", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:55680a49dd97deb9a431', 'qualification:engineering-btech:b-tech-b-e', 'unclassified:next:gate-psu', 'unclassified_next_step',
 'Gate/PSU', 'engineering-btech', '{"original_next_step_label": "Gate/PSU", "original_index": 3, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.4, 'unclassified', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5efc2038da2df358d830', 'qualification:engineering-btech:b-tech-b-e', 'professional_route:next:entrepreneurship', 'professional_route',
 'Entrepreneurship', 'engineering-btech', '{"original_next_step_label": "Entrepreneurship", "original_index": 4, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:760ad7eee608fb301211', 'qualification:pure-sciences-bsc:b-sc-b-sc-hons', 'qualification:next:m-sc', 'further_study',
 'M.Sc', 'pure-sciences-bsc', '{"original_next_step_label": "M.Sc", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7bae7e72da47cd306e92', 'qualification:pure-sciences-bsc:b-sc-b-sc-hons', 'exam:next:jam-gate', 'professional_route',
 'JAM/GATE', 'pure-sciences-bsc', '{"original_next_step_label": "JAM/GATE", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4e362b9e207894c9a290', 'qualification:pure-sciences-bsc:b-sc-b-sc-hons', 'qualification:next:phd', 'further_study',
 'PhD', 'pure-sciences-bsc', '{"original_next_step_label": "PhD", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f110524036e50e1c8858', 'qualification:pure-sciences-bsc:b-sc-b-sc-hons', 'career:next:teaching-analytics', 'career_outcome',
 'Teaching/Analytics', 'pure-sciences-bsc', '{"original_next_step_label": "Teaching/Analytics", "original_index": 3, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9d074c26baa1535ac230', 'qualification:data-science-statistics-bstat:b-stat-b-math-b-sc', 'qualification:next:m-stat', 'further_study',
 'M.Stat', 'data-science-statistics-bstat', '{"original_next_step_label": "M.Stat", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d4d29381047656d179ef', 'qualification:data-science-statistics-bstat:b-stat-b-math-b-sc', 'career:next:quant-ds-roles', 'career_outcome',
 'Quant/DS roles', 'data-science-statistics-bstat', '{"original_next_step_label": "Quant/DS roles", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:44a0fed3846d593e1702', 'qualification:data-science-statistics-bstat:b-stat-b-math-b-sc', 'career:next:actuarial-risk', 'career_outcome',
 'Actuarial/Risk', 'data-science-statistics-bstat', '{"original_next_step_label": "Actuarial/Risk", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5619ce178eaaed4b1c33', 'qualification:architecture-barch:b-arch', 'qualification:next:m-arch', 'further_study',
 'M.Arch', 'architecture-barch', '{"original_next_step_label": "M.Arch", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:89564228a35a9c378812', 'qualification:architecture-barch:b-arch', 'specialization:next:urban-design', 'specialization',
 'Urban design', 'architecture-barch', '{"original_next_step_label": "Urban design", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:505247f73cef17205f53', 'qualification:architecture-barch:b-arch', 'unclassified:next:coa-registration-studio', 'unclassified_next_step',
 'COA registration/Studio', 'architecture-barch', '{"original_next_step_label": "COA registration/Studio", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.4, 'unclassified', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:935f75d7d497eaa59338', 'qualification:defence-nda:b-sc-b-tech-plus-military-training', 'career:next:commissioned-service', 'career_outcome',
 'Commissioned service', 'defence-nda', '{"original_next_step_label": "Commissioned service", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c74de6a71d26d47b88da', 'qualification:defence-nda:b-sc-b-tech-plus-military-training', 'career:next:technical-corps', 'career_outcome',
 'Technical corps', 'defence-nda', '{"original_next_step_label": "Technical corps", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:91dcae0a064708bc9460', 'qualification:defence-nda:b-sc-b-tech-plus-military-training', 'career:next:command-roles', 'career_outcome',
 'Command roles', 'defence-nda', '{"original_next_step_label": "Command roles", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:29b87e102ed2942e0bbe', 'qualification:aviation-pilot-training:cpl-b-sc-aviation', 'qualification:next:type-rating', 'further_study',
 'Type rating', 'aviation-pilot-training', '{"original_next_step_label": "Type rating", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3ca3e47b331810682189', 'qualification:aviation-pilot-training:cpl-b-sc-aviation', 'career:next:first-officer', 'career_outcome',
 'First Officer', 'aviation-pilot-training', '{"original_next_step_label": "First Officer", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:90af1017fc13cdb881a9', 'qualification:aviation-pilot-training:cpl-b-sc-aviation', 'career:next:captain-ops', 'career_outcome',
 'Captain/Ops', 'aviation-pilot-training', '{"original_next_step_label": "Captain/Ops", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5cff907097c86aade191', 'qualification:merchant-navy-marine:b-tech-marine-engg-b-sc-nautical-sci', 'exam:next:coc-exams', 'professional_route',
 'COC exams', 'merchant-navy-marine', '{"original_next_step_label": "COC exams", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bb18d2f6b84ebbf482da', 'qualification:merchant-navy-marine:b-tech-marine-engg-b-sc-nautical-sci', 'career:next:marine-engineer-officer', 'career_outcome',
 'Marine engineer/Officer', 'merchant-navy-marine', '{"original_next_step_label": "Marine engineer/Officer", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6ccc6c5c23988761fe29', 'qualification:merchant-navy-marine:b-tech-marine-engg-b-sc-nautical-sci', 'career:next:port-fleet-mgmt', 'career_outcome',
 'Port/Fleet mgmt', 'merchant-navy-marine', '{"original_next_step_label": "Port/Fleet mgmt", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5cd13a594239b0b17645', 'qualification:actuarial-science:professional-exams-plus-ug-degree', 'exam:next:fellowship-papers', 'professional_route',
 'Fellowship papers', 'actuarial-science', '{"original_next_step_label": "Fellowship papers", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:00365c4d479813a71dbd', 'qualification:actuarial-science:professional-exams-plus-ug-degree', 'career:next:insurance-pension-risk', 'career_outcome',
 'Insurance/Pension risk', 'actuarial-science', '{"original_next_step_label": "Insurance/Pension risk", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4245629b06125e21f8b3', 'qualification:actuarial-science:professional-exams-plus-ug-degree', 'career:next:consulting', 'career_outcome',
 'Consulting', 'actuarial-science', '{"original_next_step_label": "Consulting", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:828facad7f887479c3d7', 'qualification:polytechnic-diploma:diploma-in-engineering', 'qualification:next:lateral-b-tech-2nd-year', 'further_study',
 'Lateral B.Tech (2nd year)', 'polytechnic-diploma', '{"original_next_step_label": "Lateral B.Tech (2nd year)", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5711921539ddccb3666c', 'qualification:polytechnic-diploma:diploma-in-engineering', 'career:next:junior-engineer-technician', 'career_outcome',
 'Junior engineer/Technician', 'polytechnic-diploma', '{"original_next_step_label": "Junior engineer/Technician", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:75231137addf026f0987', 'qualification:iti-bvoc-route:iti-b-voc', 'professional_route:next:apprenticeship', 'professional_route',
 'Apprenticeship', 'iti-bvoc-route', '{"original_next_step_label": "Apprenticeship", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a20b58fbe05b75ed11ad', 'qualification:iti-bvoc-route:iti-b-voc', 'professional_route:next:skill-entrepreneurship', 'professional_route',
 'Skill entrepreneurship', 'iti-bvoc-route', '{"original_next_step_label": "Skill entrepreneurship", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:824cf21e305f12947af4', 'qualification:iti-bvoc-route:iti-b-voc', 'career:next:supervisor-roles', 'career_outcome',
 'Supervisor roles', 'iti-bvoc-route', '{"original_next_step_label": "Supervisor roles", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bf899695c9f7a9338a21', 'qualification:medicine-mbbs:mbbs', 'exam:next:neet-pg-ini-cet', 'professional_route',
 'NEET-PG/INI-CET', 'medicine-mbbs', '{"original_next_step_label": "NEET-PG/INI-CET", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d9bb1ea1f2f8cfb43f43', 'qualification:medicine-mbbs:mbbs', 'qualification:next:md-ms', 'further_study',
 'MD/MS', 'medicine-mbbs', '{"original_next_step_label": "MD/MS", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0194f1fbc66619126d35', 'qualification:medicine-mbbs:mbbs', 'career:next:clinical-practice', 'career_outcome',
 'Clinical practice', 'medicine-mbbs', '{"original_next_step_label": "Clinical practice", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f503d1a125756cfedefd', 'qualification:dentistry-bds:bds', 'qualification:next:mds', 'further_study',
 'MDS', 'dentistry-bds', '{"original_next_step_label": "MDS", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:388eb8f2cd6b4c448503', 'qualification:dentistry-bds:bds', 'career:next:clinic-practice', 'career_outcome',
 'Clinic practice', 'dentistry-bds', '{"original_next_step_label": "Clinic practice", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5a52014230220f4fed7e', 'qualification:dentistry-bds:bds', 'career:next:hospital-dentistry', 'career_outcome',
 'Hospital dentistry', 'dentistry-bds', '{"original_next_step_label": "Hospital dentistry", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a958453a9c7f9a1e931f', 'qualification:ayush-bams-bhms-bums:bams-bhms-bums-bsms', 'qualification:next:md-ms-ayurveda-homeo', 'further_study',
 'MD/MS Ayurveda/Homeo', 'ayush-bams-bhms-bums', '{"original_next_step_label": "MD/MS Ayurveda/Homeo", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7b5851f42dc72c33a5bc', 'qualification:ayush-bams-bhms-bums:bams-bhms-bums-bsms', 'career:next:practice', 'career_outcome',
 'Practice', 'ayush-bams-bhms-bums', '{"original_next_step_label": "Practice", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:82f33ea9d5c9895ef6ac', 'qualification:ayush-bams-bhms-bums:bams-bhms-bums-bsms', 'career:next:wellness-integrative-care', 'career_outcome',
 'Wellness/Integrative care', 'ayush-bams-bhms-bums', '{"original_next_step_label": "Wellness/Integrative care", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:19f775c8635ea2d7b0bc', 'qualification:nursing-bsc:b-sc-nursing', 'qualification:next:m-sc-nursing', 'further_study',
 'M.Sc Nursing', 'nursing-bsc', '{"original_next_step_label": "M.Sc Nursing", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:fb1042cf4e80d5d899f0', 'qualification:nursing-bsc:b-sc-nursing', 'career:next:icu-critical-care', 'career_outcome',
 'ICU/Critical care', 'nursing-bsc', '{"original_next_step_label": "ICU/Critical care", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:dc3bbef15ae2e76dd0d8', 'qualification:nursing-bsc:b-sc-nursing', 'career:next:global-nursing', 'career_outcome',
 'Global nursing', 'nursing-bsc', '{"original_next_step_label": "Global nursing", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:93429ce31d7f33f9d4ce', 'qualification:pharmacy-bpharm:b-pharm', 'exam:next:gpat-m-pharm', 'professional_route',
 'GPAT/M.Pharm', 'pharmacy-bpharm', '{"original_next_step_label": "GPAT/M.Pharm", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6b2355d196155faf5f91', 'qualification:pharmacy-bpharm:b-pharm', 'career:next:pharma-qa-ra', 'career_outcome',
 'Pharma QA/RA', 'pharmacy-bpharm', '{"original_next_step_label": "Pharma QA/RA", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1c4f6ed0e93261f9089c', 'qualification:pharmacy-bpharm:b-pharm', 'career:next:clinical-trials', 'career_outcome',
 'Clinical trials', 'pharmacy-bpharm', '{"original_next_step_label": "Clinical trials", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:58ead5128924709c6b1c', 'qualification:allied-health-sciences:bpt-b-sc-allied-health-3-4-5-years', 'qualification:next:mpt-m-sc', 'further_study',
 'MPT/M.Sc', 'allied-health-sciences', '{"original_next_step_label": "MPT/M.Sc", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6162b641c032ce8d7d76', 'qualification:allied-health-sciences:bpt-b-sc-allied-health-3-4-5-years', 'career:next:diagnostics', 'career_outcome',
 'Diagnostics', 'allied-health-sciences', '{"original_next_step_label": "Diagnostics", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:960c148291adf1e33971', 'qualification:allied-health-sciences:bpt-b-sc-allied-health-3-4-5-years', 'career:next:rehab-clinics', 'career_outcome',
 'Rehab clinics', 'allied-health-sciences', '{"original_next_step_label": "Rehab clinics", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7238bada8c2bf00acc4d', 'qualification:veterinary-science-bvsc:b-v-sc-and-ah', 'qualification:next:m-v-sc', 'further_study',
 'M.V.Sc', 'veterinary-science-bvsc', '{"original_next_step_label": "M.V.Sc", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b835207a90a8f200f6d0', 'qualification:veterinary-science-bvsc:b-v-sc-and-ah', 'career:next:animal-hospitals', 'career_outcome',
 'Animal hospitals', 'veterinary-science-bvsc', '{"original_next_step_label": "Animal hospitals", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:465ca0aa496a3460608e', 'qualification:veterinary-science-bvsc:b-v-sc-and-ah', 'career:next:livestock-dairy-govt', 'career_outcome',
 'Livestock/Dairy govt', 'veterinary-science-bvsc', '{"original_next_step_label": "Livestock/Dairy govt", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f2dd1997d8dfad17c911', 'qualification:agriculture-bsc:b-sc-hons-agriculture', 'qualification:next:m-sc-agri', 'further_study',
 'M.Sc Agri', 'agriculture-bsc', '{"original_next_step_label": "M.Sc Agri", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:077a8b065bbd3e1fae4b', 'qualification:agriculture-bsc:b-sc-hons-agriculture', 'career:next:agri-banking-nabard', 'career_outcome',
 'Agri-banking/NABARD', 'agriculture-bsc', '{"original_next_step_label": "Agri-banking/NABARD", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bbfb8b7160056bfd73cf', 'qualification:agriculture-bsc:b-sc-hons-agriculture', 'career:next:agri-tech', 'career_outcome',
 'Agri-tech', 'agriculture-bsc', '{"original_next_step_label": "Agri-tech", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f0338e82651b811a71f1', 'qualification:biotech-life-sciences-umbrella:b-sc-b-sc-hons', 'qualification:next:m-sc-biotech-micro-genetics', 'further_study',
 'M.Sc Biotech/Micro/Genetics', 'biotech-life-sciences-umbrella', '{"original_next_step_label": "M.Sc Biotech/Micro/Genetics", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:89bef28cb7b47b8a506e', 'qualification:biotech-life-sciences-umbrella:b-sc-b-sc-hons', 'exam:next:iit-jam-bt', 'professional_route',
 'IIT JAM BT', 'biotech-life-sciences-umbrella', '{"original_next_step_label": "IIT JAM BT", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4d8e10066ea8ea36aa55', 'qualification:biotech-life-sciences-umbrella:b-sc-b-sc-hons', 'career:next:lab-qa', 'career_outcome',
 'Lab/QA', 'biotech-life-sciences-umbrella', '{"original_next_step_label": "Lab/QA", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:fb70c70f672c09e341a6', 'qualification:forensic-science-bsc:b-sc-forensic-science', 'qualification:next:m-sc-forensics', 'further_study',
 'M.Sc Forensics', 'forensic-science-bsc', '{"original_next_step_label": "M.Sc Forensics", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:243766f7778adc749f10', 'qualification:forensic-science-bsc:b-sc-forensic-science', 'career:next:fsl-cyber-forensics', 'career_outcome',
 'FSL/Cyber-forensics', 'forensic-science-bsc', '{"original_next_step_label": "FSL/Cyber-forensics", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f2f5abb27d338071d60e', 'qualification:forensic-science-bsc:b-sc-forensic-science', 'career:next:law-enforcement-support', 'career_outcome',
 'Law enforcement support', 'forensic-science-bsc', '{"original_next_step_label": "Law enforcement support", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9ce8b736445a9226db3e', 'qualification:psychology-bsc-ba:b-sc-b-a-psychology', 'qualification:next:m-sc-clinical-org-psych', 'further_study',
 'M.Sc Clinical/Org Psych', 'psychology-bsc-ba', '{"original_next_step_label": "M.Sc Clinical/Org Psych", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:43a8e4484abb679184bd', 'qualification:psychology-bsc-ba:b-sc-b-a-psychology', 'professional_route:next:rci-licensing', 'professional_route',
 'RCI licensing', 'psychology-bsc-ba', '{"original_next_step_label": "RCI licensing", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1fbd4d805f25a00650b7', 'qualification:psychology-bsc-ba:b-sc-b-a-psychology', 'career:next:ux-hr-research', 'career_outcome',
 'UX/HR research', 'psychology-bsc-ba', '{"original_next_step_label": "UX/HR research", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:54fd256ddda1ba44c7d8', 'qualification:integrated-law-llb:integrated-llb', 'career:next:litigation', 'career_outcome',
 'Litigation', 'integrated-law-llb', '{"original_next_step_label": "Litigation", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d23c190887123751d41b', 'qualification:integrated-law-llb:integrated-llb', 'career:next:corporate-ip-tech-law', 'career_outcome',
 'Corporate/IP/Tech law', 'integrated-law-llb', '{"original_next_step_label": "Corporate/IP/Tech law", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9c83961e0140d2f511f0', 'qualification:integrated-law-llb:integrated-llb', 'unclassified:next:judiciary-llm', 'unclassified_next_step',
 'Judiciary/LLM', 'integrated-law-llb', '{"original_next_step_label": "Judiciary/LLM", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.4, 'unclassified', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:68c457d5b53e28a40147', 'qualification:design-bdes:b-des', 'qualification:next:m-des', 'further_study',
 'M.Des', 'design-bdes', '{"original_next_step_label": "M.Des", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ada02381d318a1b9ddc3', 'qualification:design-bdes:b-des', 'specialization:next:product-ux-design', 'specialization',
 'Product/UX design', 'design-bdes', '{"original_next_step_label": "Product/UX design", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6850a62f37d0e488ca14', 'qualification:design-bdes:b-des', 'career:next:industrial-design', 'career_outcome',
 'Industrial design', 'design-bdes', '{"original_next_step_label": "Industrial design", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:16735c9c10b3650adab0', 'qualification:fashion-technology-bftech:b-ftech', 'qualification:next:m-ftech', 'further_study',
 'M.FTech', 'fashion-technology-bftech', '{"original_next_step_label": "M.FTech", "original_index": 0, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:319027f5434e73f1224c', 'qualification:fashion-technology-bftech:b-ftech', 'career:next:supply-chain-merchandising', 'career_outcome',
 'Supply chain/Merchandising', 'fashion-technology-bftech', '{"original_next_step_label": "Supply chain/Merchandising", "original_index": 1, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f9418a045f01c287828f', 'qualification:fashion-technology-bftech:b-ftech', 'career:next:apparel-tech', 'career_outcome',
 'Apparel tech', 'fashion-technology-bftech', '{"original_next_step_label": "Apparel tech", "original_index": 2, "interpretation": "Possible next direction from the source record; not a guaranteed sequence.", "from_node_role": "course_award"}'::jsonb,
 0.75, 'inferred', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f0c129248c71e82234f0', 'stage:class-10', 'decision:choose-stream', 'progression',
 'Choose a stream / subject combination', NULL, '{}'::jsonb,
 0.6, 'inferred', 'Navigation scaffold for the visual journey; not an assertion that all students must choose a science stream.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:023472c66b5656a39114', 'decision:choose-stream', 'stream:pcmc', 'alternative_route',
 'Select PCMC', NULL, '{}'::jsonb,
 0.6, 'inferred', 'Student-selected subject combination; exact offerings vary by school and board.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4fc7187287af6fbad90d', 'stream:pcmc', 'stage:class-11-12-pcmc', 'progression',
 'Continue to Class 11–12', NULL, '{}'::jsonb,
 0.7, 'inferred', 'Visual stage link for the selected subject combination.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:38e98318d23e260a693b', 'decision:choose-stream', 'stream:pcmb', 'alternative_route',
 'Select PCMB', NULL, '{}'::jsonb,
 0.6, 'inferred', 'Student-selected subject combination; exact offerings vary by school and board.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:dde883e13997201e51a6', 'stream:pcmb', 'stage:class-11-12-pcmb', 'progression',
 'Continue to Class 11–12', NULL, '{}'::jsonb,
 0.7, 'inferred', 'Visual stage link for the selected subject combination.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:296755c707e70335b7cc', 'decision:choose-stream', 'stream:pcb', 'alternative_route',
 'Select PCB', NULL, '{}'::jsonb,
 0.6, 'inferred', 'Student-selected subject combination; exact offerings vary by school and board.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ceaf94d3ea4413d8c095', 'stream:pcb', 'stage:class-11-12-pcb', 'progression',
 'Continue to Class 11–12', NULL, '{}'::jsonb,
 0.7, 'inferred', 'Visual stage link for the selected subject combination.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:27158f7d05fbf0fd70fd', 'decision:choose-stream', 'stream:pcm', 'alternative_route',
 'Select PCM', NULL, '{}'::jsonb,
 0.6, 'inferred', 'Student-selected subject combination; exact offerings vary by school and board.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cc7b1861ddb7edb2827e', 'stream:pcm', 'stage:class-11-12-pcm', 'progression',
 'Continue to Class 11–12', NULL, '{}'::jsonb,
 0.7, 'inferred', 'Visual stage link for the selected subject combination.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4fb39113400c4b4e7405', 'decision:choose-stream', 'stream:other', 'alternative_route',
 'Select Other stream (e.g. Arts / Commerce)', NULL, '{}'::jsonb,
 0.6, 'inferred', 'Student-selected subject combination; exact offerings vary by school and board.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:34c025538501d477c956', 'stream:other', 'stage:class-11-12-other', 'progression',
 'Continue to Class 11–12', NULL, '{}'::jsonb,
 0.7, 'inferred', 'Visual stage link for the selected subject combination.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:49bdbb93edc2b688622a', 'stage:class-11-12-pcmb', 'exam:entry:jee-main', 'admission_exam_option',
 'Possible listed entrance exam: JEE Main', NULL, '{"listed_for_courses": ["biomedical-engineering", "biotechnology-engineering", "cs-ai-data-science-btech", "engineering-btech"], "source_path_ids": ["biomedical-engineering", "biotechnology-engineering", "cs-ai-data-science-btech", "engineering-btech"], "exam_label": "JEE Main", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c0819c5ff7b22c51d26b', 'stage:class-11-12-pcmc', 'exam:entry:jee-main', 'admission_exam_option',
 'Possible listed entrance exam: JEE Main', NULL, '{"listed_for_courses": ["cs-ai-data-science-btech", "engineering-btech"], "source_path_ids": ["cs-ai-data-science-btech", "engineering-btech"], "exam_label": "JEE Main", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4381819760fa0b5ec136', 'stage:class-11-12-pcmb', 'exam:entry:jee-advanced', 'admission_exam_option',
 'Possible listed entrance exam: JEE Advanced', NULL, '{"listed_for_courses": ["bs-ms-integrated-research", "cs-ai-data-science-btech", "engineering-btech"], "source_path_ids": ["bs-ms-integrated-research", "cs-ai-data-science-btech", "engineering-btech"], "exam_label": "JEE Advanced", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d13a2325a098427bc5dd', 'stage:class-11-12-pcmc', 'exam:entry:jee-advanced', 'admission_exam_option',
 'Possible listed entrance exam: JEE Advanced', NULL, '{"listed_for_courses": ["bs-ms-integrated-research", "cs-ai-data-science-btech", "engineering-btech"], "source_path_ids": ["bs-ms-integrated-research", "cs-ai-data-science-btech", "engineering-btech"], "exam_label": "JEE Advanced", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:170f0c228c34d58d1bbe', 'stage:class-11-12-pcmb', 'exam:entry:state-cets', 'admission_exam_option',
 'Possible listed entrance exam: State CETs', NULL, '{"listed_for_courses": ["allied-health-sciences", "biomedical-engineering", "biotechnology-engineering", "cs-ai-data-science-btech", "engineering-btech", "food-dairy-fisheries-tech", "pharmacy-bpharm"], "source_path_ids": ["allied-health-sciences", "biomedical-engineering", "biotechnology-engineering", "cs-ai-data-science-btech", "engineering-btech", "food-dairy-fisheries-tech", "pharmacy-bpharm"], "exam_label": "State CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e2c2ea5f3e210f66531c', 'stage:class-11-12-pcmc', 'exam:entry:state-cets', 'admission_exam_option',
 'Possible listed entrance exam: State CETs', NULL, '{"listed_for_courses": ["cs-ai-data-science-btech", "engineering-btech"], "source_path_ids": ["cs-ai-data-science-btech", "engineering-btech"], "exam_label": "State CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ea6952304876c11138f4', 'stage:class-11-12-pcmb', 'exam:entry:bitsat', 'admission_exam_option',
 'Possible listed entrance exam: BITSAT', NULL, '{"listed_for_courses": ["engineering-btech"], "source_path_ids": ["engineering-btech"], "exam_label": "BITSAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:17105c9a274937ea6d43', 'stage:class-11-12-pcmc', 'exam:entry:bitsat', 'admission_exam_option',
 'Possible listed entrance exam: BITSAT', NULL, '{"listed_for_courses": ["engineering-btech"], "source_path_ids": ["engineering-btech"], "exam_label": "BITSAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8ef68ebd6b876843b613', 'stage:class-11-12-pcmb', 'exam:entry:viteee', 'admission_exam_option',
 'Possible listed entrance exam: VITEEE', NULL, '{"listed_for_courses": ["engineering-btech"], "source_path_ids": ["engineering-btech"], "exam_label": "VITEEE", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:32d50685ded08360c5c0', 'stage:class-11-12-pcmc', 'exam:entry:viteee', 'admission_exam_option',
 'Possible listed entrance exam: VITEEE', NULL, '{"listed_for_courses": ["engineering-btech"], "source_path_ids": ["engineering-btech"], "exam_label": "VITEEE", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:15ce41f4b38930a6a7ec', 'stage:class-11-12-pcm', 'exam:entry:jee-main', 'admission_exam_option',
 'Possible listed entrance exam: JEE Main', NULL, '{"listed_for_courses": ["biomedical-engineering"], "source_path_ids": ["biomedical-engineering"], "exam_label": "JEE Main", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cefbf2c4ede01939182c', 'stage:class-11-12-pcm', 'exam:entry:state-cets', 'admission_exam_option',
 'Possible listed entrance exam: State CETs', NULL, '{"listed_for_courses": ["biomedical-engineering", "food-dairy-fisheries-tech", "pharmacy-bpharm"], "source_path_ids": ["biomedical-engineering", "food-dairy-fisheries-tech", "pharmacy-bpharm"], "exam_label": "State CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f9dd3d8346b8a1dc7b85', 'stage:class-11-12-pcmb', 'exam:entry:cuet-ug', 'admission_exam_option',
 'Possible listed entrance exam: CUET-UG', NULL, '{"listed_for_courses": ["allied-health-sciences", "bba-bms-analytics", "bca-specialized-computing", "bioinformatics-computational-bio", "biotech-life-sciences-umbrella", "bsc-cs-it-ai", "cognitive-neuroscience", "commerce-ca-cs-cma", "data-science-statistics-bstat", "economics-bse-ba", "environmental-climate-studies", "hospital-healthcare-mgmt", "mass-comm-journalism", "nutrition-dietetics-bsc", "pharmacy-bpharm", "psychology-bsc-ba", "public-health-epidemiology", "pure-sciences-bsc"], "source_path_ids": ["allied-health-sciences", "bba-bms-analytics", "bca-specialized-computing", "bioinformatics-computational-bio", "biotech-life-sciences-umbrella", "bsc-cs-it-ai", "cognitive-neuroscience", "commerce-ca-cs-cma", "data-science-statistics-bstat", "economics-bse-ba", "environmental-climate-studies", "hospital-healthcare-mgmt", "mass-comm-journalism", "nutrition-dietetics-bsc", "pharmacy-bpharm", "psychology-bsc-ba", "public-health-epidemiology", "pure-sciences-bsc"], "exam_label": "CUET-UG", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:467166c6f186130eac1c', 'stage:class-11-12-pcb', 'exam:entry:jee-main', 'admission_exam_option',
 'Possible listed entrance exam: JEE Main', NULL, '{"listed_for_courses": ["biotechnology-engineering"], "source_path_ids": ["biotechnology-engineering"], "exam_label": "JEE Main", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cdcfe38af979b342554e', 'stage:class-11-12-pcb', 'exam:entry:state-cets', 'admission_exam_option',
 'Possible listed entrance exam: State CETs', NULL, '{"listed_for_courses": ["allied-health-sciences", "biotechnology-engineering", "food-dairy-fisheries-tech", "pharmacy-bpharm"], "source_path_ids": ["allied-health-sciences", "biotechnology-engineering", "food-dairy-fisheries-tech", "pharmacy-bpharm"], "exam_label": "State CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9c60fdd9bf1ec9e78b49', 'stage:class-11-12-pcb', 'exam:entry:icar-aieea', 'admission_exam_option',
 'Possible listed entrance exam: ICAR AIEEA', NULL, '{"listed_for_courses": ["agriculture-bsc", "food-dairy-fisheries-tech"], "source_path_ids": ["agriculture-bsc", "food-dairy-fisheries-tech"], "exam_label": "ICAR AIEEA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7f944c765c0465dcf670', 'stage:class-11-12-pcm', 'exam:entry:icar-aieea', 'admission_exam_option',
 'Possible listed entrance exam: ICAR AIEEA', NULL, '{"listed_for_courses": ["agriculture-bsc", "food-dairy-fisheries-tech"], "source_path_ids": ["agriculture-bsc", "food-dairy-fisheries-tech"], "exam_label": "ICAR AIEEA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:17c1b337c05a43aad6e4', 'stage:class-11-12-pcmb', 'exam:entry:icar-aieea', 'admission_exam_option',
 'Possible listed entrance exam: ICAR AIEEA', NULL, '{"listed_for_courses": ["agriculture-bsc", "food-dairy-fisheries-tech"], "source_path_ids": ["agriculture-bsc", "food-dairy-fisheries-tech"], "exam_label": "ICAR AIEEA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6a2bd6ed20e6d4568c70', 'stage:class-11-12-pcm', 'exam:entry:cuet-ug', 'admission_exam_option',
 'Possible listed entrance exam: CUET-UG', NULL, '{"listed_for_courses": ["bba-bms-analytics", "commerce-ca-cs-cma", "data-science-statistics-bstat", "economics-bse-ba", "mass-comm-journalism", "pharmacy-bpharm", "psychology-bsc-ba", "pure-sciences-bsc"], "source_path_ids": ["bba-bms-analytics", "commerce-ca-cs-cma", "data-science-statistics-bstat", "economics-bse-ba", "mass-comm-journalism", "pharmacy-bpharm", "psychology-bsc-ba", "pure-sciences-bsc"], "exam_label": "CUET-UG", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:39e34229856a3194b443', 'stage:class-11-12-pcmc', 'exam:entry:cuet-ug', 'admission_exam_option',
 'Possible listed entrance exam: CUET-UG', NULL, '{"listed_for_courses": ["bba-bms-analytics", "bca-specialized-computing", "bsc-cs-it-ai", "commerce-ca-cs-cma", "data-science-statistics-bstat", "economics-bse-ba", "environmental-climate-studies", "mass-comm-journalism", "psychology-bsc-ba", "pure-sciences-bsc"], "source_path_ids": ["bba-bms-analytics", "bca-specialized-computing", "bsc-cs-it-ai", "commerce-ca-cs-cma", "data-science-statistics-bstat", "economics-bse-ba", "environmental-climate-studies", "mass-comm-journalism", "psychology-bsc-ba", "pure-sciences-bsc"], "exam_label": "CUET-UG", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:448a2451e5d7b9d93b4c', 'stage:class-11-12-pcm', 'exam:entry:state-merit', 'admission_exam_option',
 'Possible listed entrance exam: State merit', NULL, '{"listed_for_courses": ["pure-sciences-bsc"], "source_path_ids": ["pure-sciences-bsc"], "exam_label": "State merit", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c6a49d8e0d26bbad115a', 'stage:class-11-12-pcmb', 'exam:entry:state-merit', 'admission_exam_option',
 'Possible listed entrance exam: State merit', NULL, '{"listed_for_courses": ["pure-sciences-bsc"], "source_path_ids": ["pure-sciences-bsc"], "exam_label": "State merit", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2f7903d2b0bc0b3378b5', 'stage:class-11-12-pcmc', 'exam:entry:state-merit', 'admission_exam_option',
 'Possible listed entrance exam: State merit', NULL, '{"listed_for_courses": ["pure-sciences-bsc"], "source_path_ids": ["pure-sciences-bsc"], "exam_label": "State merit", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3da90b51c5ef668fed7e', 'stage:class-11-12-pcm', 'exam:entry:university-tests', 'admission_exam_option',
 'Possible listed entrance exam: University tests', NULL, '{"listed_for_courses": ["forensic-science-bsc", "pure-sciences-bsc"], "source_path_ids": ["forensic-science-bsc", "pure-sciences-bsc"], "exam_label": "University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e9da22fda072e7b54fa7', 'stage:class-11-12-pcmb', 'exam:entry:university-tests', 'admission_exam_option',
 'Possible listed entrance exam: University tests', NULL, '{"listed_for_courses": ["bca-specialized-computing", "forensic-science-bsc", "nutrition-dietetics-bsc", "public-health-epidemiology", "pure-sciences-bsc"], "source_path_ids": ["bca-specialized-computing", "forensic-science-bsc", "nutrition-dietetics-bsc", "public-health-epidemiology", "pure-sciences-bsc"], "exam_label": "University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f07acd48ddb94b90fd35', 'stage:class-11-12-pcmc', 'exam:entry:university-tests', 'admission_exam_option',
 'Possible listed entrance exam: University tests', NULL, '{"listed_for_courses": ["bca-specialized-computing", "pure-sciences-bsc"], "source_path_ids": ["bca-specialized-computing", "pure-sciences-bsc"], "exam_label": "University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c14e0b1eecb9fdb21842', 'stage:class-11-12-pcb', 'exam:entry:jee-advanced', 'admission_exam_option',
 'Possible listed entrance exam: JEE Advanced', NULL, '{"listed_for_courses": ["bs-ms-integrated-research"], "source_path_ids": ["bs-ms-integrated-research"], "exam_label": "JEE Advanced", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:345af73622a36e3cc40c', 'stage:class-11-12-pcm', 'exam:entry:jee-advanced', 'admission_exam_option',
 'Possible listed entrance exam: JEE Advanced', NULL, '{"listed_for_courses": ["bs-ms-integrated-research"], "source_path_ids": ["bs-ms-integrated-research"], "exam_label": "JEE Advanced", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1d22d2ec2e03392882dd', 'stage:class-11-12-pcm', 'exam:entry:isi-admission-test', 'admission_exam_option',
 'Possible listed entrance exam: ISI Admission Test', NULL, '{"listed_for_courses": ["data-science-statistics-bstat"], "source_path_ids": ["data-science-statistics-bstat"], "exam_label": "ISI Admission Test", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:39a0cf78771013921a0d', 'stage:class-11-12-pcmb', 'exam:entry:isi-admission-test', 'admission_exam_option',
 'Possible listed entrance exam: ISI Admission Test', NULL, '{"listed_for_courses": ["data-science-statistics-bstat"], "source_path_ids": ["data-science-statistics-bstat"], "exam_label": "ISI Admission Test", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ff91604d270b60335826', 'stage:class-11-12-pcmc', 'exam:entry:isi-admission-test', 'admission_exam_option',
 'Possible listed entrance exam: ISI Admission Test', NULL, '{"listed_for_courses": ["data-science-statistics-bstat"], "source_path_ids": ["data-science-statistics-bstat"], "exam_label": "ISI Admission Test", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6af5ef7b5984ea23dd74', 'stage:class-11-12-pcm', 'exam:entry:cmi-entrance', 'admission_exam_option',
 'Possible listed entrance exam: CMI Entrance', NULL, '{"listed_for_courses": ["data-science-statistics-bstat"], "source_path_ids": ["data-science-statistics-bstat"], "exam_label": "CMI Entrance", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c31d51e32b0b2c5c54f3', 'stage:class-11-12-pcmb', 'exam:entry:cmi-entrance', 'admission_exam_option',
 'Possible listed entrance exam: CMI Entrance', NULL, '{"listed_for_courses": ["data-science-statistics-bstat"], "source_path_ids": ["data-science-statistics-bstat"], "exam_label": "CMI Entrance", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:21e5956c08b77880ae4c', 'stage:class-11-12-pcmc', 'exam:entry:cmi-entrance', 'admission_exam_option',
 'Possible listed entrance exam: CMI Entrance', NULL, '{"listed_for_courses": ["data-science-statistics-bstat"], "source_path_ids": ["data-science-statistics-bstat"], "exam_label": "CMI Entrance", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7f4e699aa96629bf98db', 'stage:class-11-12-pcm', 'exam:entry:nata', 'admission_exam_option',
 'Possible listed entrance exam: NATA', NULL, '{"listed_for_courses": ["architecture-barch"], "source_path_ids": ["architecture-barch"], "exam_label": "NATA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4b5a39192f15061b6f33', 'stage:class-11-12-pcmb', 'exam:entry:nata', 'admission_exam_option',
 'Possible listed entrance exam: NATA', NULL, '{"listed_for_courses": ["architecture-barch"], "source_path_ids": ["architecture-barch"], "exam_label": "NATA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b854ba6a97c41fd49f9a', 'stage:class-11-12-pcmc', 'exam:entry:nata', 'admission_exam_option',
 'Possible listed entrance exam: NATA', NULL, '{"listed_for_courses": ["architecture-barch"], "source_path_ids": ["architecture-barch"], "exam_label": "NATA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2f01f5d06eda33cbb67c', 'stage:class-11-12-pcm', 'exam:entry:jee-main-paper-2', 'admission_exam_option',
 'Possible listed entrance exam: JEE Main Paper 2', NULL, '{"listed_for_courses": ["architecture-barch"], "source_path_ids": ["architecture-barch"], "exam_label": "JEE Main Paper 2", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e9449363491443722612', 'stage:class-11-12-pcmb', 'exam:entry:jee-main-paper-2', 'admission_exam_option',
 'Possible listed entrance exam: JEE Main Paper 2', NULL, '{"listed_for_courses": ["architecture-barch"], "source_path_ids": ["architecture-barch"], "exam_label": "JEE Main Paper 2", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:21c1ddc1e565fbafca3e', 'stage:class-11-12-pcmc', 'exam:entry:jee-main-paper-2', 'admission_exam_option',
 'Possible listed entrance exam: JEE Main Paper 2', NULL, '{"listed_for_courses": ["architecture-barch"], "source_path_ids": ["architecture-barch"], "exam_label": "JEE Main Paper 2", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3f6d951e8774dbc2c23a', 'stage:class-11-12-other', 'exam:entry:upsc-nda-and-na', 'admission_exam_option',
 'Possible listed entrance exam: UPSC NDA & NA', NULL, '{"listed_for_courses": ["defence-nda"], "source_path_ids": ["defence-nda"], "exam_label": "UPSC NDA & NA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:fe94d9d8e831392d0207', 'stage:class-11-12-pcb', 'exam:entry:upsc-nda-and-na', 'admission_exam_option',
 'Possible listed entrance exam: UPSC NDA & NA', NULL, '{"listed_for_courses": ["defence-nda"], "source_path_ids": ["defence-nda"], "exam_label": "UPSC NDA & NA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f3fa50a93121fd19f091', 'stage:class-11-12-pcm', 'exam:entry:upsc-nda-and-na', 'admission_exam_option',
 'Possible listed entrance exam: UPSC NDA & NA', NULL, '{"listed_for_courses": ["defence-nda"], "source_path_ids": ["defence-nda"], "exam_label": "UPSC NDA & NA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4e01c7c0a13f249fe3b5', 'stage:class-11-12-pcmb', 'exam:entry:upsc-nda-and-na', 'admission_exam_option',
 'Possible listed entrance exam: UPSC NDA & NA', NULL, '{"listed_for_courses": ["defence-nda"], "source_path_ids": ["defence-nda"], "exam_label": "UPSC NDA & NA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c2949ef078396df66447', 'stage:class-11-12-pcmc', 'exam:entry:upsc-nda-and-na', 'admission_exam_option',
 'Possible listed entrance exam: UPSC NDA & NA', NULL, '{"listed_for_courses": ["defence-nda"], "source_path_ids": ["defence-nda"], "exam_label": "UPSC NDA & NA", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d9c1d728e65d68a2aa24', 'stage:class-11-12-pcm', 'exam:entry:dgca-exams', 'admission_exam_option',
 'Possible listed entrance exam: DGCA exams', NULL, '{"listed_for_courses": ["aviation-pilot-training"], "source_path_ids": ["aviation-pilot-training"], "exam_label": "DGCA exams", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:73075a94dcf2577382a6', 'stage:class-11-12-pcmb', 'exam:entry:dgca-exams', 'admission_exam_option',
 'Possible listed entrance exam: DGCA exams', NULL, '{"listed_for_courses": ["aviation-pilot-training"], "source_path_ids": ["aviation-pilot-training"], "exam_label": "DGCA exams", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2367fe675344466a9e12', 'stage:class-11-12-pcmc', 'exam:entry:dgca-exams', 'admission_exam_option',
 'Possible listed entrance exam: DGCA exams', NULL, '{"listed_for_courses": ["aviation-pilot-training"], "source_path_ids": ["aviation-pilot-training"], "exam_label": "DGCA exams", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6245920339d3ae7183cb', 'stage:class-11-12-pcm', 'exam:entry:airline-cadet-tests', 'admission_exam_option',
 'Possible listed entrance exam: Airline cadet tests', NULL, '{"listed_for_courses": ["aviation-pilot-training"], "source_path_ids": ["aviation-pilot-training"], "exam_label": "Airline cadet tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:dbecf19f9a331279734a', 'stage:class-11-12-pcmb', 'exam:entry:airline-cadet-tests', 'admission_exam_option',
 'Possible listed entrance exam: Airline cadet tests', NULL, '{"listed_for_courses": ["aviation-pilot-training"], "source_path_ids": ["aviation-pilot-training"], "exam_label": "Airline cadet tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1b63474d56d6d78ba549', 'stage:class-11-12-pcmc', 'exam:entry:airline-cadet-tests', 'admission_exam_option',
 'Possible listed entrance exam: Airline cadet tests', NULL, '{"listed_for_courses": ["aviation-pilot-training"], "source_path_ids": ["aviation-pilot-training"], "exam_label": "Airline cadet tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6445ae6dc7708854542c', 'stage:class-11-12-pcm', 'exam:entry:b-sc-aviation-tests', 'admission_exam_option',
 'Possible listed entrance exam: B.Sc Aviation tests', NULL, '{"listed_for_courses": ["aviation-pilot-training"], "source_path_ids": ["aviation-pilot-training"], "exam_label": "B.Sc Aviation tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6e1472581663b5522d58', 'stage:class-11-12-pcmb', 'exam:entry:b-sc-aviation-tests', 'admission_exam_option',
 'Possible listed entrance exam: B.Sc Aviation tests', NULL, '{"listed_for_courses": ["aviation-pilot-training"], "source_path_ids": ["aviation-pilot-training"], "exam_label": "B.Sc Aviation tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bc645026b08c68205665', 'stage:class-11-12-pcmc', 'exam:entry:b-sc-aviation-tests', 'admission_exam_option',
 'Possible listed entrance exam: B.Sc Aviation tests', NULL, '{"listed_for_courses": ["aviation-pilot-training"], "source_path_ids": ["aviation-pilot-training"], "exam_label": "B.Sc Aviation tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:36c9957af8e839aed730', 'stage:class-11-12-pcm', 'exam:entry:imu-cet', 'admission_exam_option',
 'Possible listed entrance exam: IMU-CET', NULL, '{"listed_for_courses": ["merchant-navy-marine"], "source_path_ids": ["merchant-navy-marine"], "exam_label": "IMU-CET", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:67e3a63535e189f1cc74', 'stage:class-11-12-pcmb', 'exam:entry:imu-cet', 'admission_exam_option',
 'Possible listed entrance exam: IMU-CET', NULL, '{"listed_for_courses": ["merchant-navy-marine"], "source_path_ids": ["merchant-navy-marine"], "exam_label": "IMU-CET", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5e216385caaf286958fd', 'stage:class-11-12-pcmc', 'exam:entry:imu-cet', 'admission_exam_option',
 'Possible listed entrance exam: IMU-CET', NULL, '{"listed_for_courses": ["merchant-navy-marine"], "source_path_ids": ["merchant-navy-marine"], "exam_label": "IMU-CET", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d3527dd447098a1f475c', 'stage:class-11-12-pcm', 'exam:entry:company-sponsorship-tests', 'admission_exam_option',
 'Possible listed entrance exam: Company sponsorship tests', NULL, '{"listed_for_courses": ["merchant-navy-marine"], "source_path_ids": ["merchant-navy-marine"], "exam_label": "Company sponsorship tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:11c6f42db3c24f975898', 'stage:class-11-12-pcmb', 'exam:entry:company-sponsorship-tests', 'admission_exam_option',
 'Possible listed entrance exam: Company sponsorship tests', NULL, '{"listed_for_courses": ["merchant-navy-marine"], "source_path_ids": ["merchant-navy-marine"], "exam_label": "Company sponsorship tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0befc9e901f630a54277', 'stage:class-11-12-pcmc', 'exam:entry:company-sponsorship-tests', 'admission_exam_option',
 'Possible listed entrance exam: Company sponsorship tests', NULL, '{"listed_for_courses": ["merchant-navy-marine"], "source_path_ids": ["merchant-navy-marine"], "exam_label": "Company sponsorship tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9387ecf50e5b0bd80e3f', 'stage:class-11-12-other', 'exam:entry:acet-iai', 'admission_exam_option',
 'Possible listed entrance exam: ACET (IAI)', NULL, '{"listed_for_courses": ["actuarial-science"], "source_path_ids": ["actuarial-science"], "exam_label": "ACET (IAI)", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0a5e16a2d0d07a354963', 'stage:class-11-12-pcb', 'exam:entry:acet-iai', 'admission_exam_option',
 'Possible listed entrance exam: ACET (IAI)', NULL, '{"listed_for_courses": ["actuarial-science"], "source_path_ids": ["actuarial-science"], "exam_label": "ACET (IAI)", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b80203657bbc8f5f4226', 'stage:class-11-12-pcm', 'exam:entry:acet-iai', 'admission_exam_option',
 'Possible listed entrance exam: ACET (IAI)', NULL, '{"listed_for_courses": ["actuarial-science"], "source_path_ids": ["actuarial-science"], "exam_label": "ACET (IAI)", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b99482ddc279f0386107', 'stage:class-11-12-pcmb', 'exam:entry:acet-iai', 'admission_exam_option',
 'Possible listed entrance exam: ACET (IAI)', NULL, '{"listed_for_courses": ["actuarial-science"], "source_path_ids": ["actuarial-science"], "exam_label": "ACET (IAI)", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1c98d4d71baa9d3c5ccf', 'stage:class-11-12-pcmc', 'exam:entry:acet-iai', 'admission_exam_option',
 'Possible listed entrance exam: ACET (IAI)', NULL, '{"listed_for_courses": ["actuarial-science"], "source_path_ids": ["actuarial-science"], "exam_label": "ACET (IAI)", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9ae368270309305a6385', 'stage:class-11-12-other', 'exam:entry:ifoa-papers', 'admission_exam_option',
 'Possible listed entrance exam: IFoA papers', NULL, '{"listed_for_courses": ["actuarial-science"], "source_path_ids": ["actuarial-science"], "exam_label": "IFoA papers", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ed22884f2e7442ec504d', 'stage:class-11-12-pcb', 'exam:entry:ifoa-papers', 'admission_exam_option',
 'Possible listed entrance exam: IFoA papers', NULL, '{"listed_for_courses": ["actuarial-science"], "source_path_ids": ["actuarial-science"], "exam_label": "IFoA papers", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:31b10ae9682ca451fcc7', 'stage:class-11-12-pcm', 'exam:entry:ifoa-papers', 'admission_exam_option',
 'Possible listed entrance exam: IFoA papers', NULL, '{"listed_for_courses": ["actuarial-science"], "source_path_ids": ["actuarial-science"], "exam_label": "IFoA papers", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:92b9229caf9069428648', 'stage:class-11-12-pcmb', 'exam:entry:ifoa-papers', 'admission_exam_option',
 'Possible listed entrance exam: IFoA papers', NULL, '{"listed_for_courses": ["actuarial-science"], "source_path_ids": ["actuarial-science"], "exam_label": "IFoA papers", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:64d0f2ddd5c0f43811fc', 'stage:class-11-12-pcmc', 'exam:entry:ifoa-papers', 'admission_exam_option',
 'Possible listed entrance exam: IFoA papers', NULL, '{"listed_for_courses": ["actuarial-science"], "source_path_ids": ["actuarial-science"], "exam_label": "IFoA papers", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:678ef506503722f80131', 'stage:class-10', 'exam:entry:state-polytechnic-cets', 'admission_exam_option',
 'Possible listed entrance exam: State Polytechnic CETs', NULL, '{"listed_for_courses": ["polytechnic-diploma"], "source_path_ids": ["polytechnic-diploma"], "exam_label": "State Polytechnic CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4a49aa27930b9a583a6e', 'stage:class-11-12-pcb', 'exam:entry:state-polytechnic-cets', 'admission_exam_option',
 'Possible listed entrance exam: State Polytechnic CETs', NULL, '{"listed_for_courses": ["polytechnic-diploma"], "source_path_ids": ["polytechnic-diploma"], "exam_label": "State Polytechnic CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bd5212d0242a01fa8337', 'stage:class-11-12-pcm', 'exam:entry:state-polytechnic-cets', 'admission_exam_option',
 'Possible listed entrance exam: State Polytechnic CETs', NULL, '{"listed_for_courses": ["polytechnic-diploma"], "source_path_ids": ["polytechnic-diploma"], "exam_label": "State Polytechnic CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ba61047d0293d40ae51f', 'stage:class-11-12-pcmb', 'exam:entry:state-polytechnic-cets', 'admission_exam_option',
 'Possible listed entrance exam: State Polytechnic CETs', NULL, '{"listed_for_courses": ["polytechnic-diploma"], "source_path_ids": ["polytechnic-diploma"], "exam_label": "State Polytechnic CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e35331d2dab6862423aa', 'stage:class-11-12-pcmc', 'exam:entry:state-polytechnic-cets', 'admission_exam_option',
 'Possible listed entrance exam: State Polytechnic CETs', NULL, '{"listed_for_courses": ["polytechnic-diploma"], "source_path_ids": ["polytechnic-diploma"], "exam_label": "State Polytechnic CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6f8b1f444e57d6faea9c', 'stage:class-10', 'exam:entry:ncvt-state-iti', 'admission_exam_option',
 'Possible listed entrance exam: NCVT/State ITI', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "NCVT/State ITI", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2570a7202d766bf247a6', 'stage:class-11-12-other', 'exam:entry:ncvt-state-iti', 'admission_exam_option',
 'Possible listed entrance exam: NCVT/State ITI', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "NCVT/State ITI", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7321f119d78d90f0d9a9', 'stage:class-11-12-pcb', 'exam:entry:ncvt-state-iti', 'admission_exam_option',
 'Possible listed entrance exam: NCVT/State ITI', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "NCVT/State ITI", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:def11d409b90a82d8ec8', 'stage:class-11-12-pcm', 'exam:entry:ncvt-state-iti', 'admission_exam_option',
 'Possible listed entrance exam: NCVT/State ITI', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "NCVT/State ITI", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:dc33ee212211eeb9e4fd', 'stage:class-11-12-pcmb', 'exam:entry:ncvt-state-iti', 'admission_exam_option',
 'Possible listed entrance exam: NCVT/State ITI', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "NCVT/State ITI", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0a1ddeaca5acf10bcea7', 'stage:class-11-12-pcmc', 'exam:entry:ncvt-state-iti', 'admission_exam_option',
 'Possible listed entrance exam: NCVT/State ITI', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "NCVT/State ITI", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4972f525d8f848c4dcc9', 'stage:class-10', 'exam:entry:university-nsqf-entry', 'admission_exam_option',
 'Possible listed entrance exam: University/NSQF entry', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "University/NSQF entry", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:29649ce542cf70a63764', 'stage:class-11-12-other', 'exam:entry:university-nsqf-entry', 'admission_exam_option',
 'Possible listed entrance exam: University/NSQF entry', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "University/NSQF entry", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1f3e17674c236f1fa89c', 'stage:class-11-12-pcb', 'exam:entry:university-nsqf-entry', 'admission_exam_option',
 'Possible listed entrance exam: University/NSQF entry', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "University/NSQF entry", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:452351ce5469fdb6919b', 'stage:class-11-12-pcm', 'exam:entry:university-nsqf-entry', 'admission_exam_option',
 'Possible listed entrance exam: University/NSQF entry', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "University/NSQF entry", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:39e1e745c99522a6bf12', 'stage:class-11-12-pcmb', 'exam:entry:university-nsqf-entry', 'admission_exam_option',
 'Possible listed entrance exam: University/NSQF entry', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "University/NSQF entry", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f43b9595cb132c7b3b27', 'stage:class-11-12-pcmc', 'exam:entry:university-nsqf-entry', 'admission_exam_option',
 'Possible listed entrance exam: University/NSQF entry', NULL, '{"listed_for_courses": ["iti-bvoc-route"], "source_path_ids": ["iti-bvoc-route"], "exam_label": "University/NSQF entry", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2a1afd777adfc9017759', 'stage:class-11-12-pcb', 'exam:entry:neet-ug', 'admission_exam_option',
 'Possible listed entrance exam: NEET-UG', NULL, '{"listed_for_courses": ["ayush-bams-bhms-bums", "dentistry-bds", "medicine-mbbs"], "source_path_ids": ["ayush-bams-bhms-bums", "dentistry-bds", "medicine-mbbs"], "exam_label": "NEET-UG", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:05b023f400c675322714', 'stage:class-11-12-pcmb', 'exam:entry:neet-ug', 'admission_exam_option',
 'Possible listed entrance exam: NEET-UG', NULL, '{"listed_for_courses": ["ayush-bams-bhms-bums", "dentistry-bds", "medicine-mbbs"], "source_path_ids": ["ayush-bams-bhms-bums", "dentistry-bds", "medicine-mbbs"], "exam_label": "NEET-UG", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:151282411d0759a89ca9', 'stage:class-11-12-pcb', 'exam:entry:state-ayush-counseling', 'admission_exam_option',
 'Possible listed entrance exam: State AYUSH counseling', NULL, '{"listed_for_courses": ["ayush-bams-bhms-bums"], "source_path_ids": ["ayush-bams-bhms-bums"], "exam_label": "State AYUSH counseling", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:78015942308cccd468c9', 'stage:class-11-12-pcmb', 'exam:entry:state-ayush-counseling', 'admission_exam_option',
 'Possible listed entrance exam: State AYUSH counseling', NULL, '{"listed_for_courses": ["ayush-bams-bhms-bums"], "source_path_ids": ["ayush-bams-bhms-bums"], "exam_label": "State AYUSH counseling", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8d16638cbbe5a97bdbed', 'stage:class-11-12-pcb', 'exam:entry:neet-ug-aiims-nursing-state-exams', 'admission_exam_option',
 'Possible listed entrance exam: NEET-UG / AIIMS Nursing / State exams', NULL, '{"listed_for_courses": ["nursing-bsc"], "source_path_ids": ["nursing-bsc"], "exam_label": "NEET-UG / AIIMS Nursing / State exams", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1bf2be0f2ed8d5b0f70b', 'stage:class-11-12-pcmb', 'exam:entry:neet-ug-aiims-nursing-state-exams', 'admission_exam_option',
 'Possible listed entrance exam: NEET-UG / AIIMS Nursing / State exams', NULL, '{"listed_for_courses": ["nursing-bsc"], "source_path_ids": ["nursing-bsc"], "exam_label": "NEET-UG / AIIMS Nursing / State exams", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:86846abb4ff781311fef', 'stage:class-11-12-pcb', 'exam:entry:cuet-ug', 'admission_exam_option',
 'Possible listed entrance exam: CUET-UG', NULL, '{"listed_for_courses": ["allied-health-sciences", "bba-bms-analytics", "biotech-life-sciences-umbrella", "commerce-ca-cs-cma", "economics-bse-ba", "hospital-healthcare-mgmt", "mass-comm-journalism", "nutrition-dietetics-bsc", "pharmacy-bpharm", "psychology-bsc-ba", "public-health-epidemiology"], "source_path_ids": ["allied-health-sciences", "bba-bms-analytics", "biotech-life-sciences-umbrella", "commerce-ca-cs-cma", "economics-bse-ba", "hospital-healthcare-mgmt", "mass-comm-journalism", "nutrition-dietetics-bsc", "pharmacy-bpharm", "psychology-bsc-ba", "public-health-epidemiology"], "exam_label": "CUET-UG", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6dcbbeeb8009e3c575da', 'stage:class-11-12-pcb', 'exam:entry:bitsat-pharm', 'admission_exam_option',
 'Possible listed entrance exam: BITSAT Pharm', NULL, '{"listed_for_courses": ["pharmacy-bpharm"], "source_path_ids": ["pharmacy-bpharm"], "exam_label": "BITSAT Pharm", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b070b2383cc9974ded60', 'stage:class-11-12-pcm', 'exam:entry:bitsat-pharm', 'admission_exam_option',
 'Possible listed entrance exam: BITSAT Pharm', NULL, '{"listed_for_courses": ["pharmacy-bpharm"], "source_path_ids": ["pharmacy-bpharm"], "exam_label": "BITSAT Pharm", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:61ecd228556e1e66dade', 'stage:class-11-12-pcmb', 'exam:entry:bitsat-pharm', 'admission_exam_option',
 'Possible listed entrance exam: BITSAT Pharm', NULL, '{"listed_for_courses": ["pharmacy-bpharm"], "source_path_ids": ["pharmacy-bpharm"], "exam_label": "BITSAT Pharm", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:86270e3635671e22f5b2', 'stage:class-11-12-pcb', 'exam:entry:institute-tests', 'admission_exam_option',
 'Possible listed entrance exam: Institute tests', NULL, '{"listed_for_courses": ["allied-health-sciences", "hospitality-culinary-bhm"], "source_path_ids": ["allied-health-sciences", "hospitality-culinary-bhm"], "exam_label": "Institute tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:18ee8194ed60400f17a0', 'stage:class-11-12-pcmb', 'exam:entry:institute-tests', 'admission_exam_option',
 'Possible listed entrance exam: Institute tests', NULL, '{"listed_for_courses": ["allied-health-sciences", "hospitality-culinary-bhm"], "source_path_ids": ["allied-health-sciences", "hospitality-culinary-bhm"], "exam_label": "Institute tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:120bd0e09ac5eeae4bac', 'stage:class-11-12-pcb', 'exam:entry:neet-ug-vci-state-vet-exams', 'admission_exam_option',
 'Possible listed entrance exam: NEET-UG / VCI / State vet exams', NULL, '{"listed_for_courses": ["veterinary-science-bvsc"], "source_path_ids": ["veterinary-science-bvsc"], "exam_label": "NEET-UG / VCI / State vet exams", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:02faf05231408f7bcba0', 'stage:class-11-12-pcmb', 'exam:entry:neet-ug-vci-state-vet-exams', 'admission_exam_option',
 'Possible listed entrance exam: NEET-UG / VCI / State vet exams', NULL, '{"listed_for_courses": ["veterinary-science-bvsc"], "source_path_ids": ["veterinary-science-bvsc"], "exam_label": "NEET-UG / VCI / State vet exams", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:94834980dfd30d480954', 'stage:class-11-12-pcb', 'exam:entry:state-agri-cets', 'admission_exam_option',
 'Possible listed entrance exam: State Agri CETs', NULL, '{"listed_for_courses": ["agriculture-bsc"], "source_path_ids": ["agriculture-bsc"], "exam_label": "State Agri CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7eebcde9ba4c5c75a146', 'stage:class-11-12-pcm', 'exam:entry:state-agri-cets', 'admission_exam_option',
 'Possible listed entrance exam: State Agri CETs', NULL, '{"listed_for_courses": ["agriculture-bsc"], "source_path_ids": ["agriculture-bsc"], "exam_label": "State Agri CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a4ad3e29fc7ab578580a', 'stage:class-11-12-pcmb', 'exam:entry:state-agri-cets', 'admission_exam_option',
 'Possible listed entrance exam: State Agri CETs', NULL, '{"listed_for_courses": ["agriculture-bsc"], "source_path_ids": ["agriculture-bsc"], "exam_label": "State Agri CETs", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:16cd91d617c7aca46fa8', 'stage:class-11-12-pcb', 'exam:entry:merit-university-tests', 'admission_exam_option',
 'Possible listed entrance exam: Merit/University tests', NULL, '{"listed_for_courses": ["biotech-life-sciences-umbrella"], "source_path_ids": ["biotech-life-sciences-umbrella"], "exam_label": "Merit/University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ed829fffefd47be19f7c', 'stage:class-11-12-pcmb', 'exam:entry:merit-university-tests', 'admission_exam_option',
 'Possible listed entrance exam: Merit/University tests', NULL, '{"listed_for_courses": ["biotech-life-sciences-umbrella"], "source_path_ids": ["biotech-life-sciences-umbrella"], "exam_label": "Merit/University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c9a515595877bfc83f47', 'stage:class-11-12-pcb', 'exam:entry:nfat-cuet-ug', 'admission_exam_option',
 'Possible listed entrance exam: NFAT / CUET-UG', NULL, '{"listed_for_courses": ["forensic-science-bsc"], "source_path_ids": ["forensic-science-bsc"], "exam_label": "NFAT / CUET-UG", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:94f4d1e614343187b4e8', 'stage:class-11-12-pcm', 'exam:entry:nfat-cuet-ug', 'admission_exam_option',
 'Possible listed entrance exam: NFAT / CUET-UG', NULL, '{"listed_for_courses": ["forensic-science-bsc"], "source_path_ids": ["forensic-science-bsc"], "exam_label": "NFAT / CUET-UG", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c9dc3d29a0f5466963ec', 'stage:class-11-12-pcmb', 'exam:entry:nfat-cuet-ug', 'admission_exam_option',
 'Possible listed entrance exam: NFAT / CUET-UG', NULL, '{"listed_for_courses": ["forensic-science-bsc"], "source_path_ids": ["forensic-science-bsc"], "exam_label": "NFAT / CUET-UG", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7716f5ef3721c765e5af', 'stage:class-11-12-pcb', 'exam:entry:university-tests', 'admission_exam_option',
 'Possible listed entrance exam: University tests', NULL, '{"listed_for_courses": ["forensic-science-bsc", "nutrition-dietetics-bsc", "public-health-epidemiology"], "source_path_ids": ["forensic-science-bsc", "nutrition-dietetics-bsc", "public-health-epidemiology"], "exam_label": "University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cfd4cbb0bcf8cf1d36a9', 'stage:class-11-12-other', 'exam:entry:cuet-ug', 'admission_exam_option',
 'Possible listed entrance exam: CUET-UG', NULL, '{"listed_for_courses": ["bba-bms-analytics", "commerce-ca-cs-cma", "economics-bse-ba", "mass-comm-journalism", "psychology-bsc-ba"], "source_path_ids": ["bba-bms-analytics", "commerce-ca-cs-cma", "economics-bse-ba", "mass-comm-journalism", "psychology-bsc-ba"], "exam_label": "CUET-UG", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e8a700e85863b7a23ece', 'stage:class-11-12-other', 'exam:entry:christ-university-tests', 'admission_exam_option',
 'Possible listed entrance exam: Christ/University tests', NULL, '{"listed_for_courses": ["psychology-bsc-ba"], "source_path_ids": ["psychology-bsc-ba"], "exam_label": "Christ/University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f0fa7199108156ea6930', 'stage:class-11-12-pcb', 'exam:entry:christ-university-tests', 'admission_exam_option',
 'Possible listed entrance exam: Christ/University tests', NULL, '{"listed_for_courses": ["psychology-bsc-ba"], "source_path_ids": ["psychology-bsc-ba"], "exam_label": "Christ/University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ec6dcdd3f98ed3542f16', 'stage:class-11-12-pcm', 'exam:entry:christ-university-tests', 'admission_exam_option',
 'Possible listed entrance exam: Christ/University tests', NULL, '{"listed_for_courses": ["psychology-bsc-ba"], "source_path_ids": ["psychology-bsc-ba"], "exam_label": "Christ/University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ddc28b4cc78405c96757', 'stage:class-11-12-pcmb', 'exam:entry:christ-university-tests', 'admission_exam_option',
 'Possible listed entrance exam: Christ/University tests', NULL, '{"listed_for_courses": ["psychology-bsc-ba"], "source_path_ids": ["psychology-bsc-ba"], "exam_label": "Christ/University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:663a777a1957366e10d9', 'stage:class-11-12-pcmc', 'exam:entry:christ-university-tests', 'admission_exam_option',
 'Possible listed entrance exam: Christ/University tests', NULL, '{"listed_for_courses": ["psychology-bsc-ba"], "source_path_ids": ["psychology-bsc-ba"], "exam_label": "Christ/University tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d7691c53dcd5dbd3b9b3', 'stage:class-11-12-other', 'exam:entry:clat', 'admission_exam_option',
 'Possible listed entrance exam: CLAT', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "CLAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8edb66881136225abda0', 'stage:class-11-12-pcb', 'exam:entry:clat', 'admission_exam_option',
 'Possible listed entrance exam: CLAT', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "CLAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:04d6defa23f29d2911ab', 'stage:class-11-12-pcm', 'exam:entry:clat', 'admission_exam_option',
 'Possible listed entrance exam: CLAT', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "CLAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:955f317efc7877a9f084', 'stage:class-11-12-pcmb', 'exam:entry:clat', 'admission_exam_option',
 'Possible listed entrance exam: CLAT', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "CLAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:097a5740e1fb52584be4', 'stage:class-11-12-pcmc', 'exam:entry:clat', 'admission_exam_option',
 'Possible listed entrance exam: CLAT', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "CLAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c22f9bd8111f021c05ba', 'stage:class-11-12-other', 'exam:entry:ailet', 'admission_exam_option',
 'Possible listed entrance exam: AILET', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "AILET", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f2c73bb13f76f2bf337d', 'stage:class-11-12-pcb', 'exam:entry:ailet', 'admission_exam_option',
 'Possible listed entrance exam: AILET', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "AILET", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:63ef4c9c41757097536c', 'stage:class-11-12-pcm', 'exam:entry:ailet', 'admission_exam_option',
 'Possible listed entrance exam: AILET', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "AILET", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e3053f3e58bcb4509e47', 'stage:class-11-12-pcmb', 'exam:entry:ailet', 'admission_exam_option',
 'Possible listed entrance exam: AILET', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "AILET", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4c9ce7a978b9a9a59036', 'stage:class-11-12-pcmc', 'exam:entry:ailet', 'admission_exam_option',
 'Possible listed entrance exam: AILET', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "AILET", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0b79eae370e420f70409', 'stage:class-11-12-other', 'exam:entry:slat-mht-cet-law', 'admission_exam_option',
 'Possible listed entrance exam: SLAT/MHT-CET Law', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "SLAT/MHT-CET Law", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bb9228ad81a33487f605', 'stage:class-11-12-pcb', 'exam:entry:slat-mht-cet-law', 'admission_exam_option',
 'Possible listed entrance exam: SLAT/MHT-CET Law', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "SLAT/MHT-CET Law", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a77907cceef36569270f', 'stage:class-11-12-pcm', 'exam:entry:slat-mht-cet-law', 'admission_exam_option',
 'Possible listed entrance exam: SLAT/MHT-CET Law', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "SLAT/MHT-CET Law", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e1a3018b5f5a05348fcb', 'stage:class-11-12-pcmb', 'exam:entry:slat-mht-cet-law', 'admission_exam_option',
 'Possible listed entrance exam: SLAT/MHT-CET Law', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "SLAT/MHT-CET Law", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:87f7fab5d073182004d3', 'stage:class-11-12-pcmc', 'exam:entry:slat-mht-cet-law', 'admission_exam_option',
 'Possible listed entrance exam: SLAT/MHT-CET Law', NULL, '{"listed_for_courses": ["integrated-law-llb"], "source_path_ids": ["integrated-law-llb"], "exam_label": "SLAT/MHT-CET Law", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bdd43d57f5645b9b287e', 'stage:class-11-12-other', 'exam:entry:uceed', 'admission_exam_option',
 'Possible listed entrance exam: UCEED', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "UCEED", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f2f0d369f706d6e67593', 'stage:class-11-12-pcb', 'exam:entry:uceed', 'admission_exam_option',
 'Possible listed entrance exam: UCEED', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "UCEED", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:921fe3656d8ec82f5ebf', 'stage:class-11-12-pcm', 'exam:entry:uceed', 'admission_exam_option',
 'Possible listed entrance exam: UCEED', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "UCEED", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:da2674237862f8f8016a', 'stage:class-11-12-pcmb', 'exam:entry:uceed', 'admission_exam_option',
 'Possible listed entrance exam: UCEED', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "UCEED", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8cf7a3307f97bf5df085', 'stage:class-11-12-pcmc', 'exam:entry:uceed', 'admission_exam_option',
 'Possible listed entrance exam: UCEED', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "UCEED", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:754fe980b67096eb3f0f', 'stage:class-11-12-other', 'exam:entry:nid-dat', 'admission_exam_option',
 'Possible listed entrance exam: NID DAT', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "NID DAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b9341ea173861ea614df', 'stage:class-11-12-pcb', 'exam:entry:nid-dat', 'admission_exam_option',
 'Possible listed entrance exam: NID DAT', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "NID DAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a2d808edc1e3ee36f81c', 'stage:class-11-12-pcm', 'exam:entry:nid-dat', 'admission_exam_option',
 'Possible listed entrance exam: NID DAT', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "NID DAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e7d1ed8b90ff39ae7964', 'stage:class-11-12-pcmb', 'exam:entry:nid-dat', 'admission_exam_option',
 'Possible listed entrance exam: NID DAT', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "NID DAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:41fa1b0f3711e46c9e9f', 'stage:class-11-12-pcmc', 'exam:entry:nid-dat', 'admission_exam_option',
 'Possible listed entrance exam: NID DAT', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "NID DAT", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f00e3b798d601e6ac86a', 'stage:class-11-12-other', 'exam:entry:mitid-institute-tests', 'admission_exam_option',
 'Possible listed entrance exam: MITID/Institute tests', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "MITID/Institute tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2acc1cfe8c9af42dcad3', 'stage:class-11-12-pcb', 'exam:entry:mitid-institute-tests', 'admission_exam_option',
 'Possible listed entrance exam: MITID/Institute tests', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "MITID/Institute tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3c9ad796644145c13069', 'stage:class-11-12-pcm', 'exam:entry:mitid-institute-tests', 'admission_exam_option',
 'Possible listed entrance exam: MITID/Institute tests', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "MITID/Institute tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6460403d48b584d4cb96', 'stage:class-11-12-pcmb', 'exam:entry:mitid-institute-tests', 'admission_exam_option',
 'Possible listed entrance exam: MITID/Institute tests', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "MITID/Institute tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:653ee72ffd5acd4e90b5', 'stage:class-11-12-pcmc', 'exam:entry:mitid-institute-tests', 'admission_exam_option',
 'Possible listed entrance exam: MITID/Institute tests', NULL, '{"listed_for_courses": ["design-bdes"], "source_path_ids": ["design-bdes"], "exam_label": "MITID/Institute tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4c7d50df85e8d8f3e2d8', 'stage:class-11-12-other', 'exam:entry:nift-entrance-exam', 'admission_exam_option',
 'Possible listed entrance exam: NIFT Entrance Exam', NULL, '{"listed_for_courses": ["fashion-technology-bftech"], "source_path_ids": ["fashion-technology-bftech"], "exam_label": "NIFT Entrance Exam", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a9a48d8ab167335f2a8f', 'stage:class-11-12-pcb', 'exam:entry:nift-entrance-exam', 'admission_exam_option',
 'Possible listed entrance exam: NIFT Entrance Exam', NULL, '{"listed_for_courses": ["fashion-technology-bftech"], "source_path_ids": ["fashion-technology-bftech"], "exam_label": "NIFT Entrance Exam", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8bdeb1e57921d2fb9b61', 'stage:class-11-12-pcm', 'exam:entry:nift-entrance-exam', 'admission_exam_option',
 'Possible listed entrance exam: NIFT Entrance Exam', NULL, '{"listed_for_courses": ["fashion-technology-bftech"], "source_path_ids": ["fashion-technology-bftech"], "exam_label": "NIFT Entrance Exam", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:48cebb24cb52a81993bd', 'stage:class-11-12-pcmb', 'exam:entry:nift-entrance-exam', 'admission_exam_option',
 'Possible listed entrance exam: NIFT Entrance Exam', NULL, '{"listed_for_courses": ["fashion-technology-bftech"], "source_path_ids": ["fashion-technology-bftech"], "exam_label": "NIFT Entrance Exam", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d8d2de2cde87ae148d87', 'stage:class-11-12-pcmc', 'exam:entry:nift-entrance-exam', 'admission_exam_option',
 'Possible listed entrance exam: NIFT Entrance Exam', NULL, '{"listed_for_courses": ["fashion-technology-bftech"], "source_path_ids": ["fashion-technology-bftech"], "exam_label": "NIFT Entrance Exam", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4245301c0a46a38cfc13', 'stage:class-11-12-other', 'exam:entry:institute-tests', 'admission_exam_option',
 'Possible listed entrance exam: Institute tests', NULL, '{"listed_for_courses": ["hospitality-culinary-bhm"], "source_path_ids": ["hospitality-culinary-bhm"], "exam_label": "Institute tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:21f020c5a1627f40219e', 'stage:class-11-12-pcm', 'exam:entry:institute-tests', 'admission_exam_option',
 'Possible listed entrance exam: Institute tests', NULL, '{"listed_for_courses": ["hospitality-culinary-bhm"], "source_path_ids": ["hospitality-culinary-bhm"], "exam_label": "Institute tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9b03bee5d1fba4c0fab4', 'stage:class-11-12-pcmc', 'exam:entry:institute-tests', 'admission_exam_option',
 'Possible listed entrance exam: Institute tests', NULL, '{"listed_for_courses": ["hospitality-culinary-bhm"], "source_path_ids": ["hospitality-culinary-bhm"], "exam_label": "Institute tests", "mandatory_status": "not_established"}'::jsonb,
 0.65, 'inferred', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.',
 false)
on conflict (id) do nothing;

-- eligibility_rules
insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:engineering-btech:1', 'engineering-btech', '{"PCMC","PCMB"}', '{"Physics","Chemistry","Mathematics"}',
 true, false, NULL,
 'Source says 12th with PCM; institute percentage range varies.', '12th with PCM (PCMC/PCMB), typically 45-75% depending on institute', '{"jeemain.nta.nic.in","AISHE directory"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:pure-sciences-bsc:1', 'pure-sciences-bsc', '{"PCMC","PCMB","PCM"}', '{"Physics","Chemistry","Mathematics"}',
 true, false, NULL,
 'Source says 12th with PCM.', '12th with PCM', '{"cuet.nta.nic.in","AISHE directory"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:data-science-statistics-bstat:1', 'data-science-statistics-bstat', '{"PCMC","PCMB","PCM"}', '{"Mathematics"}',
 true, false, NULL,
 'Mathematics explicitly stated.', '12th with Mathematics', '{"isical.ac.in","cmi.ac.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:architecture-barch:1', 'architecture-barch', '{"PCMC","PCMB","PCM"}', '{"Physics","Chemistry","Mathematics"}',
 true, false, NULL,
 'Source says PCM and 50% aggregate; verify current Council of Architecture and institute criteria.', '12th with PCM, 50% aggregate', '{"coa.gov.in","jeemain.nta.nic.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:defence-nda:1', 'defence-nda', '{"ANY"}', '{}',
 false, false, NULL,
 'Army route is described as any/PCM; this rule represents the Army route only.', '12th with PCM (Air Force/Navy), any/PCM (Army)', '{"upsc.gov.in"}',
 'class_12', 'needs_review', 0.7,
 'Army', true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:defence-nda:2', 'defence-nda', '{"PCMC","PCMB","PCM"}', '{"Physics","Chemistry","Mathematics"}',
 true, false, NULL,
 'Air Force/Navy route is described as PCM.', '12th with PCM (Air Force/Navy), any/PCM (Army)', '{"upsc.gov.in"}',
 'class_12', 'needs_review', 0.7,
 'Air Force/Navy', true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:aviation-pilot-training:1', 'aviation-pilot-training', '{"PCMC","PCMB","PCM"}', '{"Physics","Mathematics","Class 1 medical"}',
 true, false, NULL,
 'Physics, Maths and Class 1 medical are explicitly stated.', '12th with Physics & Maths + Class 1 medical', '{"dgca.gov.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:merchant-navy-marine:1', 'merchant-navy-marine', '{"PCMC","PCMB","PCM"}', '{"Physics","Chemistry","Mathematics","Medical fitness"}',
 true, false, NULL,
 'PCM and medical fitness explicitly stated.', '12th with PCM + medical fitness', '{"imu.edu.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:actuarial-science:1', 'actuarial-science', '{"ANY"}', '{"Strong Mathematics"}',
 true, false, NULL,
 'Strong Maths is explicitly stated; stream itself is not restricted.', '12th with strong Maths', '{"actuariesindia.org"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:polytechnic-diploma:1', 'polytechnic-diploma', '{"PCMC","PCMB","PCB","PCM"}', '{"Science (10th/12th route; exact subjects vary by state/programme)"}',
 NULL, NULL, NULL,
 'Source says 10th/12th science. Do not interpret this as any-stream admission; confirm the exact state and programme rules.', '10th/12th science', '{"AICTE"}',
 'class_10_or_12_science', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:iti-bvoc-route:1', 'iti-bvoc-route', '{"ANY"}', '{"10th/12th; specific programme requirements vary"}',
 false, false, NULL,
 'Source says 10th/12th. Individual ITI and B.Voc programme conditions still require checking.', '10th/12th', '{"dgt.gov.in"}',
 'class_10_or_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:medicine-mbbs:1', 'medicine-mbbs', '{"PCB","PCMB"}', '{"Physics","Chemistry","Biology"}',
 false, true, NULL,
 'Source says PCB; PCMB eligible. Percentage/category wording requires current official verification.', '12th with PCB (PCMB eligible), 50% gen / 40% reserved', '{"neet.nta.nic.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:dentistry-bds:1', 'dentistry-bds', '{"PCB","PCMB"}', '{"Physics","Chemistry","Biology"}',
 false, true, NULL,
 'Source says PCB/PCMB.', '12th with PCB/PCMB', '{"neet.nta.nic.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:ayush-bams-bhms-bums:1', 'ayush-bams-bhms-bums', '{"PCB","PCMB"}', '{"Physics","Chemistry","Biology"}',
 false, true, NULL,
 'Source says PCB/PCMB; check current programme-specific counselling criteria.', '12th with PCB/PCMB', '{"ayush.gov.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:nursing-bsc:1', 'nursing-bsc', '{"PCB","PCMB"}', '{"Physics","Chemistry","Biology"}',
 false, true, NULL,
 'Source says PCB/PCMB.', '12th with PCB/PCMB', '{"indiannursingcouncil.org"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:pharmacy-bpharm:1', 'pharmacy-bpharm', '{"PCM","PCB","PCMB"}', '{"Physics/Chemistry with Mathematics or Biology route"}',
 NULL, NULL, NULL,
 'Source lists PCM/PCB/PCMB alternatives; no single Maths/Biology flag represents all routes.', '12th with PCM/PCB/PCMB', '{"pci.nic.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:allied-health-sciences:1', 'allied-health-sciences', '{"PCB","PCMB"}', '{"Physics","Chemistry","Biology"}',
 false, true, NULL,
 'Source says PCB/PCMB.', '12th with PCB/PCMB', '{"AISHE directory"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:veterinary-science-bvsc:1', 'veterinary-science-bvsc', '{"PCB","PCMB"}', '{"Physics","Chemistry","Biology"}',
 false, true, NULL,
 'Source says PCB/PCMB; verify current VCI/state admission conditions.', '12th with PCB/PCMB', '{"dahd.nic.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:agriculture-bsc:1', 'agriculture-bsc', '{"PCB","PCMB","PCM"}', '{"Physics/Chemistry with Biology or Mathematics route"}',
 NULL, NULL, NULL,
 'Source lists PCB/PCMB/PCM alternatives; no single subject flag applies to all routes.', '12th with PCB/PCMB/PCM', '{"icar.org.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:biotech-life-sciences-umbrella:1', 'biotech-life-sciences-umbrella', '{"PCB","PCMB"}', '{"Physics","Chemistry","Biology"}',
 false, true, NULL,
 'Source says PCB/PCMB.', '12th with PCB/PCMB', '{"cuet.nta.nic.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:forensic-science-bsc:1', 'forensic-science-bsc', '{"PCM","PCB","PCMB"}', '{"Science subjects"}',
 NULL, NULL, NULL,
 'Source lists PCM/PCB/PCMB alternatives; individual university requirements vary.', '12th with PCM/PCB/PCMB', '{"nfsu.ac.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:psychology-bsc-ba:1', 'psychology-bsc-ba', '{"ANY"}', '{}',
 false, false, NULL,
 'Source explicitly says any stream.', '12th any stream (PCMB/PCMC eligible)', '{"cuet.nta.nic.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:integrated-law-llb:1', 'integrated-law-llb', '{"ANY"}', '{}',
 false, false, NULL,
 'Source explicitly says any stream; percentage and admissions require institution verification.', '12th any stream (45% typ.)', '{"consortiumofnlus.ac.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:design-bdes:1', 'design-bdes', '{"ANY"}', '{}',
 false, false, NULL,
 'Source explicitly says any stream.', '12th any stream', '{"uceed.iitb.ac.in","admissions.nid.edu"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active)
values
('eligibility:fashion-technology-bftech:1', 'fashion-technology-bftech', '{"ANY"}', '{"PCM/CS helpful for technical tracks"}',
 false, false, NULL,
 'Source says any stream; PCM/CS helps for technical tracks but is not stated as universal requirement.', '12th any stream (PCM/CS helps in tech tracks)', '{"nift.ac.in"}',
 'class_12', 'needs_review', 0.7,
 NULL, true)
on conflict (id) do nothing;

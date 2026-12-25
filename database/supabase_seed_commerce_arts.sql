-- Commerce & Arts seed: 20 new study paths + pathway_nodes + pathway_edges + eligibility_rules.
-- Run after database/supabase_schema.sql and database/supabase_seed_trimmed.sql.
-- Every new row has verification_status = 'needs_review' and is_published = false.
-- Idempotent: safe to re-run (ON CONFLICT (id) DO NOTHING).

-- study_paths
insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('b-com-general-honours', 'B.Com (General/Honours, with specialization options)', 'Commerce & Accounting', 'COMMERCE',
 '{"COMMERCE"}', '{"CUET-UG"}', '12th with Commerce or equivalent from a recognized board; university-specific cutoffs apply',
 'Bachelor of Commerce (General / Honours)', '3-4 years', '{"University of Delhi","Christ University","St. Xavier''s College Mumbai"}',
 '{"M.Com","MBA","CA","CFA","Accounting & audit roles"}', '₹3-7 LPA starting (estimate)', '{"Problem solving","Forecasting","Regulation"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"b-com-general-honours","name":"B.Com (General/Honours, with specialization options)","stream":"COMMERCE","category":"Commerce & Accounting","entrance_exams":["CUET-UG"],"eligibility":"12th with Commerce or equivalent from a recognized board; university-specific cutoffs apply","degree":"Bachelor of Commerce (General / Honours)","duration":"3-4 years","example_colleges":["University of Delhi","Christ University","St. Xavier''s College Mumbai"],"next_steps":["M.Com","MBA","CA","CFA","Accounting & audit roles"],"earning_estimate":"₹3-7 LPA starting (estimate)","interest_tags":["Problem solving","Forecasting","Regulation"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('chartered-accountancy-ca', 'Chartered Accountancy (CA)', 'Accounting & Taxation', 'COMMERCE/ARTS',
 '{"COMMERCE","ARTS"}', '{"CA Foundation"}', 'Passed or appearing in 12th from a recognized board; direct entry exemptions exist for graduates',
 'Chartered Accountant (ICAI qualification)', '3-5 years (including articleship)', '{"Institute of Chartered Accountants of India (ICAI)"}',
 '{"Statutory audit","Tax advisory","CFO track","Practice"}', '₹7-15 LPA starting (estimate)', '{"Math rigor","Regulation","Problem solving"}',
 '{"https://www.careers360.com/commerce/articles/ca-foundation-eligibility-criteria","https://www.pw.live/ca/exams/ca-eligibility"}', '2026-12-25', 'needs_review',
 '{"id":"chartered-accountancy-ca","name":"Chartered Accountancy (CA)","stream":"COMMERCE/ARTS","category":"Accounting & Taxation","entrance_exams":["CA Foundation"],"eligibility":"Passed or appearing in 12th from a recognized board; direct entry exemptions exist for graduates","degree":"Chartered Accountant (ICAI qualification)","duration":"3-5 years (including articleship)","example_colleges":["Institute of Chartered Accountants of India (ICAI)"],"next_steps":["Statutory audit","Tax advisory","CFO track","Practice"],"earning_estimate":"₹7-15 LPA starting (estimate)","interest_tags":["Math rigor","Regulation","Problem solving"],"source_links":["https://www.careers360.com/commerce/articles/ca-foundation-eligibility-criteria","https://www.pw.live/ca/exams/ca-eligibility"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('company-secretary-cs', 'Company Secretary (CS)', 'Corporate Governance', 'COMMERCE/ARTS',
 '{"COMMERCE","ARTS"}', '{"CSEET"}', 'Passed or appearing in 10+2 (Commerce, Arts, or Science; Fine Arts excluded from CSEET)',
 'Company Secretary (ICSI qualification)', '2-4 years (including practical training)', '{"Institute of Company Secretaries of India (ICSI)"}',
 '{"Corporate compliance","Board advisory","Legal governance","LLB"}', '₹5-10 LPA starting (estimate)', '{"Regulation","Policy","Leadership"}',
 '{"https://www.careers360.com/commerce/articles/cseet-eligibility-criteria","https://galgotiasonline.edu.in/blog/cseet-company-secretary-entrance-exam/"}', '2026-12-25', 'needs_review',
 '{"id":"company-secretary-cs","name":"Company Secretary (CS)","stream":"COMMERCE/ARTS","category":"Corporate Governance","entrance_exams":["CSEET"],"eligibility":"Passed or appearing in 10+2 (Commerce, Arts, or Science; Fine Arts excluded from CSEET)","degree":"Company Secretary (ICSI qualification)","duration":"2-4 years (including practical training)","example_colleges":["Institute of Company Secretaries of India (ICSI)"],"next_steps":["Corporate compliance","Board advisory","Legal governance","LLB"],"earning_estimate":"₹5-10 LPA starting (estimate)","interest_tags":["Regulation","Policy","Leadership"],"source_links":["https://www.careers360.com/commerce/articles/cseet-eligibility-criteria","https://galgotiasonline.edu.in/blog/cseet-company-secretary-entrance-exam/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('cost-management-accountancy-cma', 'Cost and Management Accountancy (CMA)', 'Accounting & Costing', 'COMMERCE/ARTS',
 '{"COMMERCE","ARTS"}', '{"CMA Foundation"}', 'Passed 10+2 or equivalent from a recognized board; provisional admission rules apply',
 'Cost and Management Accountant (ICMAI qualification)', '3-4 years (including practical training)', '{"Institute of Cost Accountants of India (ICMAI)"}',
 '{"Cost audit","FP&A","Manufacturing finance","Advisory"}', '₹6-12 LPA starting (estimate)', '{"Math-heavy","Forecasting","Systems"}',
 '{"https://icmai.in/ClntStudents/CourseEligibility","https://icmai.in/ClntStudents/Student_Admission"}', '2026-12-25', 'needs_review',
 '{"id":"cost-management-accountancy-cma","name":"Cost and Management Accountancy (CMA)","stream":"COMMERCE/ARTS","category":"Accounting & Costing","entrance_exams":["CMA Foundation"],"eligibility":"Passed 10+2 or equivalent from a recognized board; provisional admission rules apply","degree":"Cost and Management Accountant (ICMAI qualification)","duration":"3-4 years (including practical training)","example_colleges":["Institute of Cost Accountants of India (ICMAI)"],"next_steps":["Cost audit","FP&A","Manufacturing finance","Advisory"],"earning_estimate":"₹6-12 LPA starting (estimate)","interest_tags":["Math-heavy","Forecasting","Systems"],"source_links":["https://icmai.in/ClntStudents/CourseEligibility","https://icmai.in/ClntStudents/Student_Admission"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('bba-bms-management', 'BBA / BMS (Management & Operations)', 'Management', 'COMMERCE/ARTS',
 '{"COMMERCE","ARTS"}', '{"CUET-UG","NPAT","SET"}', '12th pass from a recognized board; subject and percentage cutoffs vary by institute',
 'Bachelor of Business Administration / Management Studies', '3-4 years', '{"Shaheed Sukhdev College of Business Studies","NMIMS","Symbiosis Centre for Management Studies"}',
 '{"MBA","Operations analyst","Product management","Consulting"}', '₹3.5-8 LPA starting (estimate)', '{"Leadership","Systems","Problem solving"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"bba-bms-management","name":"BBA / BMS (Management & Operations)","stream":"COMMERCE/ARTS","category":"Management","entrance_exams":["CUET-UG","NPAT","SET"],"eligibility":"12th pass from a recognized board; subject and percentage cutoffs vary by institute","degree":"Bachelor of Business Administration / Management Studies","duration":"3-4 years","example_colleges":["Shaheed Sukhdev College of Business Studies","NMIMS","Symbiosis Centre for Management Studies"],"next_steps":["MBA","Operations analyst","Product management","Consulting"],"earning_estimate":"₹3.5-8 LPA starting (estimate)","interest_tags":["Leadership","Systems","Problem solving"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('integrated-programme-management-ipm', 'Integrated Programme in Management (IPM)', 'Management', 'COMMERCE/ARTS',
 '{"COMMERCE","ARTS"}', '{"IPMAT","JIPMAT"}', '10th and 12th pass with institute-specific minimum marks and age limits; no stream restriction',
 'Integrated BBA + MBA (IPM)', '5 years', '{"IIM Indore","IIM Rohtak","IIM Ranchi"}',
 '{"Management consulting","Corporate strategy","Investment banking"}', '₹14-28 LPA post-program (estimate)', '{"Leadership","Forecasting","Problem solving"}',
 '{"https://iimidr.ac.in/wp-content/uploads/2026/01/AdmissionProcedure_IPM-2026-31_-Domestic-Applicants.pdf","https://www.iimrohtak.ac.in/ipm-admission.php"}', '2026-12-25', 'needs_review',
 '{"id":"integrated-programme-management-ipm","name":"Integrated Programme in Management (IPM)","stream":"COMMERCE/ARTS","category":"Management","entrance_exams":["IPMAT","JIPMAT"],"eligibility":"10th and 12th pass with institute-specific minimum marks and age limits; no stream restriction","degree":"Integrated BBA + MBA (IPM)","duration":"5 years","example_colleges":["IIM Indore","IIM Rohtak","IIM Ranchi"],"next_steps":["Management consulting","Corporate strategy","Investment banking"],"earning_estimate":"₹14-28 LPA post-program (estimate)","interest_tags":["Leadership","Forecasting","Problem solving"],"source_links":["https://iimidr.ac.in/wp-content/uploads/2026/01/AdmissionProcedure_IPM-2026-31_-Domestic-Applicants.pdf","https://www.iimrohtak.ac.in/ipm-admission.php"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('economics-ug', 'Economics (BA / B.Sc / B.Econ)', 'Economics & Policy', 'COMMERCE/ARTS',
 '{"COMMERCE","ARTS"}', '{"CUET-UG"}', '12th pass from a recognized board; Mathematics is required by select Honours/B.Sc Economics programs',
 'BA / B.Sc / B.Econ in Economics', '3-4 years', '{"Shri Ram College of Commerce","St. Stephen''s College Delhi","Madras School of Economics"}',
 '{"MA/M.Sc Economics","Policy research","Economic consulting","Civil services"}', '₹4.5-12 LPA starting (estimate)', '{"Statistics","Forecasting","Policy"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"economics-ug","name":"Economics (BA / B.Sc / B.Econ)","stream":"COMMERCE/ARTS","category":"Economics & Policy","entrance_exams":["CUET-UG"],"eligibility":"12th pass from a recognized board; Mathematics is required by select Honours/B.Sc Economics programs","degree":"BA / B.Sc / B.Econ in Economics","duration":"3-4 years","example_colleges":["Shri Ram College of Commerce","St. Stephen''s College Delhi","Madras School of Economics"],"next_steps":["MA/M.Sc Economics","Policy research","Economic consulting","Civil services"],"earning_estimate":"₹4.5-12 LPA starting (estimate)","interest_tags":["Statistics","Forecasting","Policy"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('banking-finance-insurance', 'Banking, Finance & Insurance Studies', 'Finance', 'COMMERCE',
 '{"COMMERCE"}', '{"CUET-UG"}', '12th with Commerce or equivalent; no standalone national entrance exam separate from university admissions',
 'B.Com / BBA in Banking, Finance & Insurance', '3-4 years', '{"University of Delhi","NMIMS","Christ University"}',
 '{"MBA Finance","Banking exams","Credit risk","Insurance operations"}', '₹3.5-7.5 LPA starting (estimate)', '{"Insurance","Risk math","Forecasting"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"banking-finance-insurance","name":"Banking, Finance & Insurance Studies","stream":"COMMERCE","category":"Finance","entrance_exams":["CUET-UG"],"eligibility":"12th with Commerce or equivalent; no standalone national entrance exam separate from university admissions","degree":"B.Com / BBA in Banking, Finance & Insurance","duration":"3-4 years","example_colleges":["University of Delhi","NMIMS","Christ University"],"next_steps":["MBA Finance","Banking exams","Credit risk","Insurance operations"],"earning_estimate":"₹3.5-7.5 LPA starting (estimate)","interest_tags":["Insurance","Risk math","Forecasting"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('global-finance-certifications', 'Global Finance & Accounting Tracks (ACCA/CFA/CPA)', 'Finance', 'COMMERCE',
 '{"COMMERCE"}', '{"ACCA Qualification Exams"}', 'Direct entry after 12th requires five subjects including English and Maths/Accounts (65% in two, 50%+ in others); FIA fallback exists',
 'ACCA / CFA / CPA Professional Credentials', '2-4 years (plus experience requirements)', '{"ACCA Global","CFA Institute","AICPA & CIMA"}',
 '{"Global audit","Equity research","Financial reporting","Advisory"}', '₹6-16 LPA starting (estimate)', '{"Math rigor","Regulation","Forecasting"}',
 '{"https://www.learningt.com/blog/acca-after-12th/","https://fintram.com/acca-after-12th-commerce/"}', '2026-12-25', 'needs_review',
 '{"id":"global-finance-certifications","name":"Global Finance & Accounting Tracks (ACCA/CFA/CPA)","stream":"COMMERCE","category":"Finance","entrance_exams":["ACCA Qualification Exams"],"eligibility":"Direct entry after 12th requires five subjects including English and Maths/Accounts (65% in two, 50%+ in others); FIA fallback exists","degree":"ACCA / CFA / CPA Professional Credentials","duration":"2-4 years (plus experience requirements)","example_colleges":["ACCA Global","CFA Institute","AICPA & CIMA"],"next_steps":["Global audit","Equity research","Financial reporting","Advisory"],"earning_estimate":"₹6-16 LPA starting (estimate)","interest_tags":["Math rigor","Regulation","Forecasting"],"source_links":["https://www.learningt.com/blog/acca-after-12th/","https://fintram.com/acca-after-12th-commerce/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('ba-general-honours-humanities', 'BA (General/Honours, Social Sciences & Humanities)', 'Humanities & Social Sciences', 'ARTS',
 '{"ARTS"}', '{"CUET-UG"}', '12th pass from a recognized board; university cutoffs vary by discipline',
 'Bachelor of Arts (General / Honours)', '3-4 years', '{"University of Delhi","Jawaharlal Nehru University","Presidency University Kolkata"}',
 '{"MA","Civil services","Research","Content & policy"}', '₹2.5-6 LPA starting (estimate)', '{"Research","Policy","Theory"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"ba-general-honours-humanities","name":"BA (General/Honours, Social Sciences & Humanities)","stream":"ARTS","category":"Humanities & Social Sciences","entrance_exams":["CUET-UG"],"eligibility":"12th pass from a recognized board; university cutoffs vary by discipline","degree":"Bachelor of Arts (General / Honours)","duration":"3-4 years","example_colleges":["University of Delhi","Jawaharlal Nehru University","Presidency University Kolkata"],"next_steps":["MA","Civil services","Research","Content & policy"],"earning_estimate":"₹2.5-6 LPA starting (estimate)","interest_tags":["Research","Policy","Theory"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('journalism-mass-communication', 'Journalism & Mass Communication', 'Media & Communication', 'ARTS/COMMERCE',
 '{"ARTS","COMMERCE"}', '{"CUET-UG"}', '12th pass from any stream (Arts/Commerce eligible) from a recognized board',
 'Bachelor of Journalism and Mass Communication (BJMC)', '3-4 years', '{"Indian Institute of Mass Communication","Xavier Institute of Communications","University of Delhi"}',
 '{"Broadcast/print reporting","Strategic communications","PG journalism","Media production"}', '₹3-6.5 LPA starting (estimate)', '{"Research","Policy","Argumentation"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"journalism-mass-communication","name":"Journalism & Mass Communication","stream":"ARTS/COMMERCE","category":"Media & Communication","entrance_exams":["CUET-UG"],"eligibility":"12th pass from any stream (Arts/Commerce eligible) from a recognized board","degree":"Bachelor of Journalism and Mass Communication (BJMC)","duration":"3-4 years","example_colleges":["Indian Institute of Mass Communication","Xavier Institute of Communications","University of Delhi"],"next_steps":["Broadcast/print reporting","Strategic communications","PG journalism","Media production"],"earning_estimate":"₹3-6.5 LPA starting (estimate)","interest_tags":["Research","Policy","Argumentation"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('public-policy-international-relations', 'Public Policy & International Relations', 'Governance & Policy', 'ARTS/COMMERCE',
 '{"ARTS","COMMERCE"}', '{"CUET-UG"}', '12th pass from a recognized board; university-specific entrance or merit rules apply',
 'BA / B.Sc in Public Policy or International Relations', '3-4 years', '{"Jawaharlal Nehru University","OP Jindal Global University","Christ University"}',
 '{"Master of Public Policy","Think tanks","Diplomacy/NGOs","Legislative research"}', '₹3.5-8 LPA starting (estimate)', '{"Policy","Research","Argumentation"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"public-policy-international-relations","name":"Public Policy & International Relations","stream":"ARTS/COMMERCE","category":"Governance & Policy","entrance_exams":["CUET-UG"],"eligibility":"12th pass from a recognized board; university-specific entrance or merit rules apply","degree":"BA / B.Sc in Public Policy or International Relations","duration":"3-4 years","example_colleges":["Jawaharlal Nehru University","OP Jindal Global University","Christ University"],"next_steps":["Master of Public Policy","Think tanks","Diplomacy/NGOs","Legislative research"],"earning_estimate":"₹3.5-8 LPA starting (estimate)","interest_tags":["Policy","Research","Argumentation"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('social-work-bsw', 'Social Work (BSW)', 'Development & NGOs', 'ARTS',
 '{"ARTS"}', '{"CUET-UG"}', '12th pass from a recognized board; interview/aptitude checks may apply at select institutes',
 'Bachelor of Social Work (BSW)', '3-4 years', '{"Tata Institute of Social Sciences","University of Delhi","Loyola College Chennai"}',
 '{"MSW","Community development","CSR programs","Policy advocacy"}', '₹2.5-5.5 LPA starting (estimate)', '{"Counseling","Service","Field work"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"social-work-bsw","name":"Social Work (BSW)","stream":"ARTS","category":"Development & NGOs","entrance_exams":["CUET-UG"],"eligibility":"12th pass from a recognized board; interview/aptitude checks may apply at select institutes","degree":"Bachelor of Social Work (BSW)","duration":"3-4 years","example_colleges":["Tata Institute of Social Sciences","University of Delhi","Loyola College Chennai"],"next_steps":["MSW","Community development","CSR programs","Policy advocacy"],"earning_estimate":"₹2.5-5.5 LPA starting (estimate)","interest_tags":["Counseling","Service","Field work"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('languages-linguistics-translation', 'Languages, Linguistics & Translation Studies', 'Languages & Literature', 'ARTS',
 '{"ARTS"}', '{"CUET-UG"}', '12th pass from a recognized board; language proficiency tests may apply',
 'BA (Hons) in Languages / Linguistics', '3-4 years', '{"The English and Foreign Languages University","Jawaharlal Nehru University","University of Delhi"}',
 '{"MA Linguistics","Localization/Translation","Publishing","Interpretation"}', '₹3-7 LPA starting (estimate)', '{"Research","Theory","Practice"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"languages-linguistics-translation","name":"Languages, Linguistics & Translation Studies","stream":"ARTS","category":"Languages & Literature","entrance_exams":["CUET-UG"],"eligibility":"12th pass from a recognized board; language proficiency tests may apply","degree":"BA (Hons) in Languages / Linguistics","duration":"3-4 years","example_colleges":["The English and Foreign Languages University","Jawaharlal Nehru University","University of Delhi"],"next_steps":["MA Linguistics","Localization/Translation","Publishing","Interpretation"],"earning_estimate":"₹3-7 LPA starting (estimate)","interest_tags":["Research","Theory","Practice"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('fine-performing-arts-bfa-bpa', 'Fine & Performing Arts (BFA / BPA)', 'Visual & Performing Arts', 'ARTS',
 '{"ARTS"}', '{"CUET-UG"}', '12th pass from a recognized board plus portfolio review or practical audition',
 'Bachelor of Fine Arts (BFA) / Bachelor of Performing Arts (BPA)', '4 years', '{"College of Art Delhi","Kalakshetra Foundation","MS University of Baroda"}',
 '{"MFA/MPA","Studio practice","Stage/screen arts","Curatorial work"}', '₹2.5-6 LPA starting (estimate)', '{"Visual thinking","Drafting","Practice"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"fine-performing-arts-bfa-bpa","name":"Fine & Performing Arts (BFA / BPA)","stream":"ARTS","category":"Visual & Performing Arts","entrance_exams":["CUET-UG"],"eligibility":"12th pass from a recognized board plus portfolio review or practical audition","degree":"Bachelor of Fine Arts (BFA) / Bachelor of Performing Arts (BPA)","duration":"4 years","example_colleges":["College of Art Delhi","Kalakshetra Foundation","MS University of Baroda"],"next_steps":["MFA/MPA","Studio practice","Stage/screen arts","Curatorial work"],"earning_estimate":"₹2.5-6 LPA starting (estimate)","interest_tags":["Visual thinking","Drafting","Practice"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('integrated-teacher-education-itep', 'Integrated Teacher Education (BA-B.Ed / B.Com-B.Ed)', 'Education', 'ARTS/COMMERCE',
 '{"ARTS","COMMERCE"}', '{"NCET"}', '12th pass from a recognized board under NCTE-recognized ITEP admission rules',
 'Integrated Teacher Education Programme (BA-B.Ed / B.Com-B.Ed)', '4 years', '{"Regional Institutes of Education (NCERT)","Central Universities offering ITEP"}',
 '{"School teaching","M.Ed","Curriculum design","Education administration"}', '₹3-6.5 LPA starting (estimate)', '{"Leadership","Service","Practice"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"integrated-teacher-education-itep","name":"Integrated Teacher Education (BA-B.Ed / B.Com-B.Ed)","stream":"ARTS/COMMERCE","category":"Education","entrance_exams":["NCET"],"eligibility":"12th pass from a recognized board under NCTE-recognized ITEP admission rules","degree":"Integrated Teacher Education Programme (BA-B.Ed / B.Com-B.Ed)","duration":"4 years","example_colleges":["Regional Institutes of Education (NCERT)","Central Universities offering ITEP"],"next_steps":["School teaching","M.Ed","Curriculum design","Education administration"],"earning_estimate":"₹3-6.5 LPA starting (estimate)","interest_tags":["Leadership","Service","Practice"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('hospitality-tourism-management', 'Hospitality & Tourism Management (BHM / BTTM)', 'Hospitality', 'COMMERCE/ARTS',
 '{"COMMERCE","ARTS"}', '{"NCHMCT JEE"}', '12th pass from a recognized board with English as a subject',
 'Bachelor of Hotel Management (BHM) / BTTM', '3-4 years', '{"Institute of Hotel Management Pusa","IHM Bengaluru","IHM Mumbai"}',
 '{"Hotel operations","Tourism boards","Hospitality MBA","Event management"}', '₹2.8-6 LPA starting (estimate)', '{"Service","Travel","Systems"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"hospitality-tourism-management","name":"Hospitality & Tourism Management (BHM / BTTM)","stream":"COMMERCE/ARTS","category":"Hospitality","entrance_exams":["NCHMCT JEE"],"eligibility":"12th pass from a recognized board with English as a subject","degree":"Bachelor of Hotel Management (BHM) / BTTM","duration":"3-4 years","example_colleges":["Institute of Hotel Management Pusa","IHM Bengaluru","IHM Mumbai"],"next_steps":["Hotel operations","Tourism boards","Hospitality MBA","Event management"],"earning_estimate":"₹2.8-6 LPA starting (estimate)","interest_tags":["Service","Travel","Systems"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('digital-marketing-brand-strategy', 'Digital Marketing & Brand Strategy', 'Marketing & Media', 'COMMERCE/ARTS',
 '{"COMMERCE","ARTS"}', '{"CUET-UG"}', '12th pass from a recognized board; offered via BBA/B.Com/BA marketing tracks',
 'BBA / B.Com / BA (Marketing & Brand Strategy)', '3-4 years', '{"NMIMS","Christ University","MICA"}',
 '{"Performance marketing","Brand management","MBA Marketing","Growth consulting"}', '₹3-7 LPA starting (estimate)', '{"Forecasting","Visual thinking","Problem solving"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"digital-marketing-brand-strategy","name":"Digital Marketing & Brand Strategy","stream":"COMMERCE/ARTS","category":"Marketing & Media","entrance_exams":["CUET-UG"],"eligibility":"12th pass from a recognized board; offered via BBA/B.Com/BA marketing tracks","degree":"BBA / B.Com / BA (Marketing & Brand Strategy)","duration":"3-4 years","example_colleges":["NMIMS","Christ University","MICA"],"next_steps":["Performance marketing","Brand management","MBA Marketing","Growth consulting"],"earning_estimate":"₹3-7 LPA starting (estimate)","interest_tags":["Forecasting","Visual thinking","Problem solving"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('library-information-science', 'Library & Information Science (BLIS)', 'Information Management', 'ARTS/COMMERCE',
 '{"ARTS","COMMERCE"}', '{}', 'Recognized qualifying qualification per university rules (commonly bachelor''s or integrated UG/PG tracks)',
 'Bachelor of Library and Information Science (BLIS)', '1-3 years', '{"University of Delhi","Banaras Hindu University","Jadavpur University"}',
 '{"MLIS","Archival management","Digital repositories","Research librarianship"}', '₹2.5-5.5 LPA starting (estimate)', '{"Systems","Research","Evidence"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"library-information-science","name":"Library & Information Science (BLIS)","stream":"ARTS/COMMERCE","category":"Information Management","entrance_exams":[],"eligibility":"Recognized qualifying qualification per university rules (commonly bachelor''s or integrated UG/PG tracks)","degree":"Bachelor of Library and Information Science (BLIS)","duration":"1-3 years","example_colleges":["University of Delhi","Banaras Hindu University","Jadavpur University"],"next_steps":["MLIS","Archival management","Digital repositories","Research librarianship"],"earning_estimate":"₹2.5-5.5 LPA starting (estimate)","interest_tags":["Systems","Research","Evidence"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

insert into public.study_paths
(id, name, category, original_stream, stream_tags, entrance_exams, eligibility, degree, duration,
 example_colleges, next_steps, earning_estimate, interest_tags, source_links, collected_date,
 verification_status, original_source_record, is_published)
values
('archaeology-museology-heritage', 'Archaeology, Museology & Heritage Studies', 'Heritage & Culture', 'ARTS',
 '{"ARTS"}', '{"CUET-UG"}', '12th pass from a recognized board; specialization typically deepens at PG level',
 'BA / B.Sc in Archaeology & Heritage Studies', '3-4 years', '{"Deccan College Post-Graduate and Research Institute","Banaras Hindu University","University of Calcutta"}',
 '{"MA Archaeology","ASI/Museum roles","Conservation","Heritage policy"}', '₹2.5-6 LPA starting (estimate)', '{"Evidence","Field work","Research"}',
 '{"https://cuet.nta.nic.in/"}', '2026-12-25', 'needs_review',
 '{"id":"archaeology-museology-heritage","name":"Archaeology, Museology & Heritage Studies","stream":"ARTS","category":"Heritage & Culture","entrance_exams":["CUET-UG"],"eligibility":"12th pass from a recognized board; specialization typically deepens at PG level","degree":"BA / B.Sc in Archaeology & Heritage Studies","duration":"3-4 years","example_colleges":["Deccan College Post-Graduate and Research Institute","Banaras Hindu University","University of Calcutta"],"next_steps":["MA Archaeology","ASI/Museum roles","Conservation","Heritage policy"],"earning_estimate":"₹2.5-6 LPA starting (estimate)","interest_tags":["Evidence","Field work","Research"],"source_links":["https://cuet.nta.nic.in/"],"collected_date":"2026-12-25"}'::jsonb, false)
on conflict (id) do nothing;

-- pathway_nodes
insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stream:commerce', 'Commerce', 'stream', 'Commerce stream covering accountancy, business studies, economics and finance.',
 NULL, NULL, '{"stream_code":"COMMERCE"}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stage:class-11-12-commerce', 'Class 11–12 (Commerce)', 'milestone', 'Senior-secondary stage with the selected stream.',
 NULL, NULL, '{"stream_code":"COMMERCE"}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stream:arts', 'Arts', 'stream', 'Arts / Humanities stream covering social sciences, languages, media and culture.',
 NULL, NULL, '{"stream_code":"ARTS"}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('stage:class-11-12-arts', 'Class 11–12 (Arts)', 'milestone', 'Senior-secondary stage with the selected stream.',
 NULL, NULL, '{"stream_code":"ARTS"}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:b-com-general-honours', 'B.Com (General/Honours, with specialization options)', 'course', '12th with Commerce or equivalent from a recognized board; university-specific cutoffs apply',
 'b-com-general-honours', 'Commerce & Accounting', '{"degree_text":"Bachelor of Commerce (General / Honours)","duration":"3-4 years","source_stream":"COMMERCE","stream_tags":["COMMERCE"],"interest_tags":["Problem solving","Forecasting","Regulation"],"source_path_ids":["b-com-general-honours"]}'::jsonb, 'b-com-general-honours',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:b-com-general-honours:bachelor-of-commerce-general-honours', 'Bachelor of Commerce (General / Honours)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Commerce & Accounting', '{"source_path_ids":["b-com-general-honours"],"original_degree_texts":["Bachelor of Commerce (General / Honours)"],"course_specific_award":true}'::jsonb, 'b-com-general-honours',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-com', 'M.Com', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["b-com-general-honours"],"original_labels":["M.Com"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:ca', 'CA', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["b-com-general-honours"],"original_labels":["CA"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:cfa', 'CFA', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["b-com-general-honours"],"original_labels":["CFA"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:accounting-audit-roles', 'Accounting & audit roles', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["b-com-general-honours"],"original_labels":["Accounting & audit roles"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:chartered-accountancy-ca', 'Chartered Accountancy (CA)', 'course', 'Passed or appearing in 12th from a recognized board; direct entry exemptions exist for graduates',
 'chartered-accountancy-ca', 'Accounting & Taxation', '{"degree_text":"Chartered Accountant (ICAI qualification)","duration":"3-5 years (including articleship)","source_stream":"COMMERCE/ARTS","stream_tags":["COMMERCE","ARTS"],"interest_tags":["Math rigor","Regulation","Problem solving"],"source_path_ids":["chartered-accountancy-ca"]}'::jsonb, 'chartered-accountancy-ca',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:chartered-accountancy-ca:chartered-accountant-icai-qualification', 'Chartered Accountant (ICAI qualification)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Accounting & Taxation', '{"source_path_ids":["chartered-accountancy-ca"],"original_degree_texts":["Chartered Accountant (ICAI qualification)"],"course_specific_award":true}'::jsonb, 'chartered-accountancy-ca',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:ca-foundation', 'CA Foundation', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage":"entry","source_path_ids":["chartered-accountancy-ca"],"original_labels":["CA Foundation"]}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:statutory-audit', 'Statutory audit', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["chartered-accountancy-ca"],"original_labels":["Statutory audit"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:tax-advisory', 'Tax advisory', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["chartered-accountancy-ca"],"original_labels":["Tax advisory"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:cfo-track', 'CFO track', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["chartered-accountancy-ca"],"original_labels":["CFO track"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('professional_route:next:practice', 'Practice', 'professional_route', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["chartered-accountancy-ca"],"original_labels":["Practice"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:company-secretary-cs', 'Company Secretary (CS)', 'course', 'Passed or appearing in 10+2 (Commerce, Arts, or Science; Fine Arts excluded from CSEET)',
 'company-secretary-cs', 'Corporate Governance', '{"degree_text":"Company Secretary (ICSI qualification)","duration":"2-4 years (including practical training)","source_stream":"COMMERCE/ARTS","stream_tags":["COMMERCE","ARTS"],"interest_tags":["Regulation","Policy","Leadership"],"source_path_ids":["company-secretary-cs"]}'::jsonb, 'company-secretary-cs',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:company-secretary-cs:company-secretary-icsi-qualification', 'Company Secretary (ICSI qualification)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Corporate Governance', '{"source_path_ids":["company-secretary-cs"],"original_degree_texts":["Company Secretary (ICSI qualification)"],"course_specific_award":true}'::jsonb, 'company-secretary-cs',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:cseet', 'CSEET', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage":"entry","source_path_ids":["company-secretary-cs"],"original_labels":["CSEET"]}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:corporate-compliance', 'Corporate compliance', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["company-secretary-cs"],"original_labels":["Corporate compliance"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:board-advisory', 'Board advisory', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["company-secretary-cs"],"original_labels":["Board advisory"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:legal-governance', 'Legal governance', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["company-secretary-cs"],"original_labels":["Legal governance"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:llb', 'LLB', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["company-secretary-cs"],"original_labels":["LLB"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:cost-management-accountancy-cma', 'Cost and Management Accountancy (CMA)', 'course', 'Passed 10+2 or equivalent from a recognized board; provisional admission rules apply',
 'cost-management-accountancy-cma', 'Accounting & Costing', '{"degree_text":"Cost and Management Accountant (ICMAI qualification)","duration":"3-4 years (including practical training)","source_stream":"COMMERCE/ARTS","stream_tags":["COMMERCE","ARTS"],"interest_tags":["Math-heavy","Forecasting","Systems"],"source_path_ids":["cost-management-accountancy-cma"]}'::jsonb, 'cost-management-accountancy-cma',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:cost-management-accountancy-cma:cost-and-management-accountant-icmai-qualification', 'Cost and Management Accountant (ICMAI qualification)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Accounting & Costing', '{"source_path_ids":["cost-management-accountancy-cma"],"original_degree_texts":["Cost and Management Accountant (ICMAI qualification)"],"course_specific_award":true}'::jsonb, 'cost-management-accountancy-cma',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:cma-foundation', 'CMA Foundation', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage":"entry","source_path_ids":["cost-management-accountancy-cma"],"original_labels":["CMA Foundation"]}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:cost-audit', 'Cost audit', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["cost-management-accountancy-cma"],"original_labels":["Cost audit"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:fp-a', 'FP&A', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["cost-management-accountancy-cma"],"original_labels":["FP&A"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:manufacturing-finance', 'Manufacturing finance', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["cost-management-accountancy-cma"],"original_labels":["Manufacturing finance"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:advisory', 'Advisory', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["cost-management-accountancy-cma","global-finance-certifications"],"original_labels":["Advisory"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:bba-bms-management', 'BBA / BMS (Management & Operations)', 'course', '12th pass from a recognized board; subject and percentage cutoffs vary by institute',
 'bba-bms-management', 'Management', '{"degree_text":"Bachelor of Business Administration / Management Studies","duration":"3-4 years","source_stream":"COMMERCE/ARTS","stream_tags":["COMMERCE","ARTS"],"interest_tags":["Leadership","Systems","Problem solving"],"source_path_ids":["bba-bms-management"]}'::jsonb, 'bba-bms-management',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:bba-bms-management:bachelor-of-business-administration-management-studies', 'Bachelor of Business Administration / Management Studies', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Management', '{"source_path_ids":["bba-bms-management"],"original_degree_texts":["Bachelor of Business Administration / Management Studies"],"course_specific_award":true}'::jsonb, 'bba-bms-management',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:npat', 'NPAT', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage":"entry","source_path_ids":["bba-bms-management"],"original_labels":["NPAT"]}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:set', 'SET', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage":"entry","source_path_ids":["bba-bms-management"],"original_labels":["SET"]}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:operations-analyst', 'Operations analyst', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["bba-bms-management"],"original_labels":["Operations analyst"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:product-management', 'Product management', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["bba-bms-management"],"original_labels":["Product management"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:integrated-programme-management-ipm', 'Integrated Programme in Management (IPM)', 'course', '10th and 12th pass with institute-specific minimum marks and age limits; no stream restriction',
 'integrated-programme-management-ipm', 'Management', '{"degree_text":"Integrated BBA + MBA (IPM)","duration":"5 years","source_stream":"COMMERCE/ARTS","stream_tags":["COMMERCE","ARTS"],"interest_tags":["Leadership","Forecasting","Problem solving"],"source_path_ids":["integrated-programme-management-ipm"]}'::jsonb, 'integrated-programme-management-ipm',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:integrated-programme-management-ipm:integrated-bba-mba-ipm', 'Integrated BBA + MBA (IPM)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Management', '{"source_path_ids":["integrated-programme-management-ipm"],"original_degree_texts":["Integrated BBA + MBA (IPM)"],"course_specific_award":true}'::jsonb, 'integrated-programme-management-ipm',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:ipmat', 'IPMAT', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage":"entry","source_path_ids":["integrated-programme-management-ipm"],"original_labels":["IPMAT"]}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:jipmat', 'JIPMAT', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage":"entry","source_path_ids":["integrated-programme-management-ipm"],"original_labels":["JIPMAT"]}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:management-consulting', 'Management consulting', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["integrated-programme-management-ipm"],"original_labels":["Management consulting"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:corporate-strategy', 'Corporate strategy', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["integrated-programme-management-ipm"],"original_labels":["Corporate strategy"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:investment-banking', 'Investment banking', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["integrated-programme-management-ipm"],"original_labels":["Investment banking"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:economics-ug', 'Economics (BA / B.Sc / B.Econ)', 'course', '12th pass from a recognized board; Mathematics is required by select Honours/B.Sc Economics programs',
 'economics-ug', 'Economics & Policy', '{"degree_text":"BA / B.Sc / B.Econ in Economics","duration":"3-4 years","source_stream":"COMMERCE/ARTS","stream_tags":["COMMERCE","ARTS"],"interest_tags":["Statistics","Forecasting","Policy"],"source_path_ids":["economics-ug"]}'::jsonb, 'economics-ug',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:economics-ug:ba-b-sc-b-econ-in-economics', 'BA / B.Sc / B.Econ in Economics', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Economics & Policy', '{"source_path_ids":["economics-ug"],"original_degree_texts":["BA / B.Sc / B.Econ in Economics"],"course_specific_award":true}'::jsonb, 'economics-ug',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:ma-m-sc-economics', 'MA/M.Sc Economics', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["economics-ug"],"original_labels":["MA/M.Sc Economics"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:policy-research', 'Policy research', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["economics-ug"],"original_labels":["Policy research"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:economic-consulting', 'Economic consulting', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["economics-ug"],"original_labels":["Economic consulting"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:civil-services', 'Civil services', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["economics-ug","ba-general-honours-humanities"],"original_labels":["Civil services"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:banking-finance-insurance', 'Banking, Finance & Insurance Studies', 'course', '12th with Commerce or equivalent; no standalone national entrance exam separate from university admissions',
 'banking-finance-insurance', 'Finance', '{"degree_text":"B.Com / BBA in Banking, Finance & Insurance","duration":"3-4 years","source_stream":"COMMERCE","stream_tags":["COMMERCE"],"interest_tags":["Insurance","Risk math","Forecasting"],"source_path_ids":["banking-finance-insurance"]}'::jsonb, 'banking-finance-insurance',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:banking-finance-insurance:b-com-bba-in-banking-finance-insurance', 'B.Com / BBA in Banking, Finance & Insurance', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Finance', '{"source_path_ids":["banking-finance-insurance"],"original_degree_texts":["B.Com / BBA in Banking, Finance & Insurance"],"course_specific_award":true}'::jsonb, 'banking-finance-insurance',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:mba-finance', 'MBA Finance', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["banking-finance-insurance"],"original_labels":["MBA Finance"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('unclassified:next:banking-exams', 'Banking exams', 'unclassified', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["banking-finance-insurance"],"original_labels":["Banking exams"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:credit-risk', 'Credit risk', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["banking-finance-insurance"],"original_labels":["Credit risk"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:insurance-operations', 'Insurance operations', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["banking-finance-insurance"],"original_labels":["Insurance operations"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:global-finance-certifications', 'Global Finance & Accounting Tracks (ACCA/CFA/CPA)', 'course', 'Direct entry after 12th requires five subjects including English and Maths/Accounts (65% in two, 50%+ in others); FIA fallback exists',
 'global-finance-certifications', 'Finance', '{"degree_text":"ACCA / CFA / CPA Professional Credentials","duration":"2-4 years (plus experience requirements)","source_stream":"COMMERCE","stream_tags":["COMMERCE"],"interest_tags":["Math rigor","Regulation","Forecasting"],"source_path_ids":["global-finance-certifications"]}'::jsonb, 'global-finance-certifications',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:global-finance-certifications:acca-cfa-cpa-professional-credentials', 'ACCA / CFA / CPA Professional Credentials', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Finance', '{"source_path_ids":["global-finance-certifications"],"original_degree_texts":["ACCA / CFA / CPA Professional Credentials"],"course_specific_award":true}'::jsonb, 'global-finance-certifications',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:acca-qualification-exams', 'ACCA Qualification Exams', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage":"entry","source_path_ids":["global-finance-certifications"],"original_labels":["ACCA Qualification Exams"]}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:global-audit', 'Global audit', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["global-finance-certifications"],"original_labels":["Global audit"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:equity-research', 'Equity research', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["global-finance-certifications"],"original_labels":["Equity research"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:financial-reporting', 'Financial reporting', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["global-finance-certifications"],"original_labels":["Financial reporting"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:ba-general-honours-humanities', 'BA (General/Honours, Social Sciences & Humanities)', 'course', '12th pass from a recognized board; university cutoffs vary by discipline',
 'ba-general-honours-humanities', 'Humanities & Social Sciences', '{"degree_text":"Bachelor of Arts (General / Honours)","duration":"3-4 years","source_stream":"ARTS","stream_tags":["ARTS"],"interest_tags":["Research","Policy","Theory"],"source_path_ids":["ba-general-honours-humanities"]}'::jsonb, 'ba-general-honours-humanities',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:ba-general-honours-humanities:bachelor-of-arts-general-honours', 'Bachelor of Arts (General / Honours)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Humanities & Social Sciences', '{"source_path_ids":["ba-general-honours-humanities"],"original_degree_texts":["Bachelor of Arts (General / Honours)"],"course_specific_award":true}'::jsonb, 'ba-general-honours-humanities',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:ma', 'MA', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["ba-general-honours-humanities"],"original_labels":["MA"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:research', 'Research', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["ba-general-honours-humanities"],"original_labels":["Research"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:content-policy', 'Content & policy', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["ba-general-honours-humanities"],"original_labels":["Content & policy"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:journalism-mass-communication', 'Journalism & Mass Communication', 'course', '12th pass from any stream (Arts/Commerce eligible) from a recognized board',
 'journalism-mass-communication', 'Media & Communication', '{"degree_text":"Bachelor of Journalism and Mass Communication (BJMC)","duration":"3-4 years","source_stream":"ARTS/COMMERCE","stream_tags":["ARTS","COMMERCE"],"interest_tags":["Research","Policy","Argumentation"],"source_path_ids":["journalism-mass-communication"]}'::jsonb, 'journalism-mass-communication',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:journalism-mass-communication:bachelor-of-journalism-and-mass-communication-bjmc', 'Bachelor of Journalism and Mass Communication (BJMC)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Media & Communication', '{"source_path_ids":["journalism-mass-communication"],"original_degree_texts":["Bachelor of Journalism and Mass Communication (BJMC)"],"course_specific_award":true}'::jsonb, 'journalism-mass-communication',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:broadcast-print-reporting', 'Broadcast/print reporting', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["journalism-mass-communication"],"original_labels":["Broadcast/print reporting"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:strategic-communications', 'Strategic communications', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["journalism-mass-communication"],"original_labels":["Strategic communications"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:pg-journalism', 'PG journalism', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["journalism-mass-communication"],"original_labels":["PG journalism"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:media-production', 'Media production', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["journalism-mass-communication"],"original_labels":["Media production"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:public-policy-international-relations', 'Public Policy & International Relations', 'course', '12th pass from a recognized board; university-specific entrance or merit rules apply',
 'public-policy-international-relations', 'Governance & Policy', '{"degree_text":"BA / B.Sc in Public Policy or International Relations","duration":"3-4 years","source_stream":"ARTS/COMMERCE","stream_tags":["ARTS","COMMERCE"],"interest_tags":["Policy","Research","Argumentation"],"source_path_ids":["public-policy-international-relations"]}'::jsonb, 'public-policy-international-relations',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:public-policy-international-relations:ba-b-sc-in-public-policy-or-international-relations', 'BA / B.Sc in Public Policy or International Relations', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Governance & Policy', '{"source_path_ids":["public-policy-international-relations"],"original_degree_texts":["BA / B.Sc in Public Policy or International Relations"],"course_specific_award":true}'::jsonb, 'public-policy-international-relations',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:master-of-public-policy', 'Master of Public Policy', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["public-policy-international-relations"],"original_labels":["Master of Public Policy"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:think-tanks', 'Think tanks', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["public-policy-international-relations"],"original_labels":["Think tanks"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:diplomacy-ngos', 'Diplomacy/NGOs', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["public-policy-international-relations"],"original_labels":["Diplomacy/NGOs"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:legislative-research', 'Legislative research', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["public-policy-international-relations"],"original_labels":["Legislative research"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:social-work-bsw', 'Social Work (BSW)', 'course', '12th pass from a recognized board; interview/aptitude checks may apply at select institutes',
 'social-work-bsw', 'Development & NGOs', '{"degree_text":"Bachelor of Social Work (BSW)","duration":"3-4 years","source_stream":"ARTS","stream_tags":["ARTS"],"interest_tags":["Counseling","Service","Field work"],"source_path_ids":["social-work-bsw"]}'::jsonb, 'social-work-bsw',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:social-work-bsw:bachelor-of-social-work-bsw', 'Bachelor of Social Work (BSW)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Development & NGOs', '{"source_path_ids":["social-work-bsw"],"original_degree_texts":["Bachelor of Social Work (BSW)"],"course_specific_award":true}'::jsonb, 'social-work-bsw',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:msw', 'MSW', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["social-work-bsw"],"original_labels":["MSW"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:community-development', 'Community development', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["social-work-bsw"],"original_labels":["Community development"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:csr-programs', 'CSR programs', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["social-work-bsw"],"original_labels":["CSR programs"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:policy-advocacy', 'Policy advocacy', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["social-work-bsw"],"original_labels":["Policy advocacy"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:languages-linguistics-translation', 'Languages, Linguistics & Translation Studies', 'course', '12th pass from a recognized board; language proficiency tests may apply',
 'languages-linguistics-translation', 'Languages & Literature', '{"degree_text":"BA (Hons) in Languages / Linguistics","duration":"3-4 years","source_stream":"ARTS","stream_tags":["ARTS"],"interest_tags":["Research","Theory","Practice"],"source_path_ids":["languages-linguistics-translation"]}'::jsonb, 'languages-linguistics-translation',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:languages-linguistics-translation:ba-hons-in-languages-linguistics', 'BA (Hons) in Languages / Linguistics', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Languages & Literature', '{"source_path_ids":["languages-linguistics-translation"],"original_degree_texts":["BA (Hons) in Languages / Linguistics"],"course_specific_award":true}'::jsonb, 'languages-linguistics-translation',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:ma-linguistics', 'MA Linguistics', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["languages-linguistics-translation"],"original_labels":["MA Linguistics"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:localization-translation', 'Localization/Translation', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["languages-linguistics-translation"],"original_labels":["Localization/Translation"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:publishing', 'Publishing', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["languages-linguistics-translation"],"original_labels":["Publishing"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:interpretation', 'Interpretation', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["languages-linguistics-translation"],"original_labels":["Interpretation"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:fine-performing-arts-bfa-bpa', 'Fine & Performing Arts (BFA / BPA)', 'course', '12th pass from a recognized board plus portfolio review or practical audition',
 'fine-performing-arts-bfa-bpa', 'Visual & Performing Arts', '{"degree_text":"Bachelor of Fine Arts (BFA) / Bachelor of Performing Arts (BPA)","duration":"4 years","source_stream":"ARTS","stream_tags":["ARTS"],"interest_tags":["Visual thinking","Drafting","Practice"],"source_path_ids":["fine-performing-arts-bfa-bpa"]}'::jsonb, 'fine-performing-arts-bfa-bpa',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:fine-performing-arts-bfa-bpa:bachelor-of-fine-arts-bfa-bachelor-of-performing-arts-bpa', 'Bachelor of Fine Arts (BFA) / Bachelor of Performing Arts (BPA)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Visual & Performing Arts', '{"source_path_ids":["fine-performing-arts-bfa-bpa"],"original_degree_texts":["Bachelor of Fine Arts (BFA) / Bachelor of Performing Arts (BPA)"],"course_specific_award":true}'::jsonb, 'fine-performing-arts-bfa-bpa',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:mfa-mpa', 'MFA/MPA', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["fine-performing-arts-bfa-bpa"],"original_labels":["MFA/MPA"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:studio-practice', 'Studio practice', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["fine-performing-arts-bfa-bpa"],"original_labels":["Studio practice"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:stage-screen-arts', 'Stage/screen arts', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["fine-performing-arts-bfa-bpa"],"original_labels":["Stage/screen arts"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:curatorial-work', 'Curatorial work', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["fine-performing-arts-bfa-bpa"],"original_labels":["Curatorial work"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:integrated-teacher-education-itep', 'Integrated Teacher Education (BA-B.Ed / B.Com-B.Ed)', 'course', '12th pass from a recognized board under NCTE-recognized ITEP admission rules',
 'integrated-teacher-education-itep', 'Education', '{"degree_text":"Integrated Teacher Education Programme (BA-B.Ed / B.Com-B.Ed)","duration":"4 years","source_stream":"ARTS/COMMERCE","stream_tags":["ARTS","COMMERCE"],"interest_tags":["Leadership","Service","Practice"],"source_path_ids":["integrated-teacher-education-itep"]}'::jsonb, 'integrated-teacher-education-itep',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:integrated-teacher-education-itep:integrated-teacher-education-programme-ba-b-ed-b-com-b-ed', 'Integrated Teacher Education Programme (BA-B.Ed / B.Com-B.Ed)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Education', '{"source_path_ids":["integrated-teacher-education-itep"],"original_degree_texts":["Integrated Teacher Education Programme (BA-B.Ed / B.Com-B.Ed)"],"course_specific_award":true}'::jsonb, 'integrated-teacher-education-itep',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:ncet', 'NCET', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage":"entry","source_path_ids":["integrated-teacher-education-itep"],"original_labels":["NCET"]}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:school-teaching', 'School teaching', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["integrated-teacher-education-itep"],"original_labels":["School teaching"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:m-ed', 'M.Ed', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["integrated-teacher-education-itep"],"original_labels":["M.Ed"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:curriculum-design', 'Curriculum design', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["integrated-teacher-education-itep"],"original_labels":["Curriculum design"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:education-administration', 'Education administration', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["integrated-teacher-education-itep"],"original_labels":["Education administration"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:hospitality-tourism-management', 'Hospitality & Tourism Management (BHM / BTTM)', 'course', '12th pass from a recognized board with English as a subject',
 'hospitality-tourism-management', 'Hospitality', '{"degree_text":"Bachelor of Hotel Management (BHM) / BTTM","duration":"3-4 years","source_stream":"COMMERCE/ARTS","stream_tags":["COMMERCE","ARTS"],"interest_tags":["Service","Travel","Systems"],"source_path_ids":["hospitality-tourism-management"]}'::jsonb, 'hospitality-tourism-management',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:hospitality-tourism-management:bachelor-of-hotel-management-bhm-bttm', 'Bachelor of Hotel Management (BHM) / BTTM', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Hospitality', '{"source_path_ids":["hospitality-tourism-management"],"original_degree_texts":["Bachelor of Hotel Management (BHM) / BTTM"],"course_specific_award":true}'::jsonb, 'hospitality-tourism-management',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('exam:entry:nchmct-jee', 'NCHMCT JEE', 'exam', 'Entrance/admission option listed in the source record; not established as mandatory for every institution.',
 NULL, NULL, '{"exam_stage":"entry","source_path_ids":["hospitality-tourism-management"],"original_labels":["NCHMCT JEE"]}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:hotel-operations', 'Hotel operations', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["hospitality-tourism-management"],"original_labels":["Hotel operations"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:tourism-boards', 'Tourism boards', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["hospitality-tourism-management"],"original_labels":["Tourism boards"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:hospitality-mba', 'Hospitality MBA', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["hospitality-tourism-management"],"original_labels":["Hospitality MBA"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:event-management', 'Event management', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["hospitality-tourism-management"],"original_labels":["Event management"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:digital-marketing-brand-strategy', 'Digital Marketing & Brand Strategy', 'course', '12th pass from a recognized board; offered via BBA/B.Com/BA marketing tracks',
 'digital-marketing-brand-strategy', 'Marketing & Media', '{"degree_text":"BBA / B.Com / BA (Marketing & Brand Strategy)","duration":"3-4 years","source_stream":"COMMERCE/ARTS","stream_tags":["COMMERCE","ARTS"],"interest_tags":["Forecasting","Visual thinking","Problem solving"],"source_path_ids":["digital-marketing-brand-strategy"]}'::jsonb, 'digital-marketing-brand-strategy',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:digital-marketing-brand-strategy:bba-b-com-ba-marketing-brand-strategy', 'BBA / B.Com / BA (Marketing & Brand Strategy)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Marketing & Media', '{"source_path_ids":["digital-marketing-brand-strategy"],"original_degree_texts":["BBA / B.Com / BA (Marketing & Brand Strategy)"],"course_specific_award":true}'::jsonb, 'digital-marketing-brand-strategy',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:performance-marketing', 'Performance marketing', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["digital-marketing-brand-strategy"],"original_labels":["Performance marketing"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:brand-management', 'Brand management', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["digital-marketing-brand-strategy"],"original_labels":["Brand management"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:mba-marketing', 'MBA Marketing', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["digital-marketing-brand-strategy"],"original_labels":["MBA Marketing"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:growth-consulting', 'Growth consulting', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["digital-marketing-brand-strategy"],"original_labels":["Growth consulting"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:library-information-science', 'Library & Information Science (BLIS)', 'course', 'Recognized qualifying qualification per university rules (commonly bachelor''s or integrated UG/PG tracks)',
 'library-information-science', 'Information Management', '{"degree_text":"Bachelor of Library and Information Science (BLIS)","duration":"1-3 years","source_stream":"ARTS/COMMERCE","stream_tags":["ARTS","COMMERCE"],"interest_tags":["Systems","Research","Evidence"],"source_path_ids":["library-information-science"]}'::jsonb, 'library-information-science',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:library-information-science:bachelor-of-library-and-information-science-blis', 'Bachelor of Library and Information Science (BLIS)', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Information Management', '{"source_path_ids":["library-information-science"],"original_degree_texts":["Bachelor of Library and Information Science (BLIS)"],"course_specific_award":true}'::jsonb, 'library-information-science',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:mlis', 'MLIS', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["library-information-science"],"original_labels":["MLIS"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:archival-management', 'Archival management', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["library-information-science"],"original_labels":["Archival management"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:digital-repositories', 'Digital repositories', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["library-information-science"],"original_labels":["Digital repositories"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:research-librarianship', 'Research librarianship', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["library-information-science"],"original_labels":["Research librarianship"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('course:archaeology-museology-heritage', 'Archaeology, Museology & Heritage Studies', 'course', '12th pass from a recognized board; specialization typically deepens at PG level',
 'archaeology-museology-heritage', 'Heritage & Culture', '{"degree_text":"BA / B.Sc in Archaeology & Heritage Studies","duration":"3-4 years","source_stream":"ARTS","stream_tags":["ARTS"],"interest_tags":["Evidence","Field work","Research"],"source_path_ids":["archaeology-museology-heritage"]}'::jsonb, 'archaeology-museology-heritage',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:archaeology-museology-heritage:ba-b-sc-in-archaeology-heritage-studies', 'BA / B.Sc in Archaeology & Heritage Studies', 'qualification', 'Qualification / award wording taken from this study path’s degree field.',
 NULL, 'Heritage & Culture', '{"source_path_ids":["archaeology-museology-heritage"],"original_degree_texts":["BA / B.Sc in Archaeology & Heritage Studies"],"course_specific_award":true}'::jsonb, 'archaeology-museology-heritage',
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('qualification:next:ma-archaeology', 'MA Archaeology', 'qualification', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["archaeology-museology-heritage"],"original_labels":["MA Archaeology"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:asi-museum-roles', 'ASI/Museum roles', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["archaeology-museology-heritage"],"original_labels":["ASI/Museum roles"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:conservation', 'Conservation', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["archaeology-museology-heritage"],"original_labels":["Conservation"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

insert into public.pathway_nodes
(id, label, node_type, description, study_path_id, category, metadata, source_path_id,
 verification_status, is_published)
values
('career:next:heritage-policy', 'Heritage policy', 'career', 'Next-step label preserved from the original next_steps array.',
 NULL, NULL, '{"source_path_ids":["archaeology-museology-heritage"],"original_labels":["Heritage policy"],"is_next_step_node":true}'::jsonb, NULL,
 'needs_review', false)
on conflict (id) do nothing;

-- pathway_edges
insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f7b6642dfc050e0694ef', 'decision:choose-stream', 'stream:commerce', 'alternative_route',
 'Select Commerce', NULL, '{"stream_code":"COMMERCE"}'::jsonb, 0.9,
 'needs_review', 'Stream scaffold added for Commerce and Arts study paths.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b77c1903cb5639e058d3', 'stream:commerce', 'stage:class-11-12-commerce', 'progression',
 'Continue to Class 11–12', NULL, '{"stream_code":"COMMERCE"}'::jsonb, 0.9,
 'needs_review', 'Stream scaffold added for Commerce and Arts study paths.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:00a374e97f0f9e1a871a', 'decision:choose-stream', 'stream:arts', 'alternative_route',
 'Select Arts', NULL, '{"stream_code":"ARTS"}'::jsonb, 0.9,
 'needs_review', 'Stream scaffold added for Commerce and Arts study paths.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:084b321f21206efc0294', 'stream:arts', 'stage:class-11-12-arts', 'progression',
 'Continue to Class 11–12', NULL, '{"stream_code":"ARTS"}'::jsonb, 0.9,
 'needs_review', 'Stream scaffold added for Commerce and Arts study paths.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b9a1de61f4d790fa23ff', 'stage:class-11-12-commerce', 'course:b-com-general-honours', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'b-com-general-honours', '{"stream_tag":"COMMERCE","rule_basis":"12th with Commerce or equivalent from a recognized board; university-specific cutoffs apply"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e03220d14bb7f9759701', 'course:b-com-general-honours', 'qualification:b-com-general-honours:bachelor-of-commerce-general-honours', 'qualification',
 'Completes / awards Bachelor of Commerce (General / Honours)', 'b-com-general-honours', '{"degree_text":"Bachelor of Commerce (General / Honours)","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b43102087af905a246f9', 'qualification:b-com-general-honours:bachelor-of-commerce-general-honours', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'b-com-general-honours', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a82558ebf2a4fe527000', 'exam:entry:cuet-ug', 'course:b-com-general-honours', 'listed_entrance_route',
 'Listed admission route to B.Com (General/Honours, with specialization options)', 'b-com-general-honours', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:94a99a47040b6fb7d861', 'qualification:b-com-general-honours:bachelor-of-commerce-general-honours', 'qualification:next:m-com', 'further_study',
 'M.Com', 'b-com-general-honours', '{"original_next_step_label":"M.Com","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e543c389c013d20395ee', 'qualification:b-com-general-honours:bachelor-of-commerce-general-honours', 'qualification:next:mba', 'further_study',
 'MBA', 'b-com-general-honours', '{"original_next_step_label":"MBA","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:703924084f3c438a15c3', 'qualification:b-com-general-honours:bachelor-of-commerce-general-honours', 'qualification:next:ca', 'further_study',
 'CA', 'b-com-general-honours', '{"original_next_step_label":"CA","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:22e59cec1b9d604af0bf', 'qualification:b-com-general-honours:bachelor-of-commerce-general-honours', 'qualification:next:cfa', 'further_study',
 'CFA', 'b-com-general-honours', '{"original_next_step_label":"CFA","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ea9a144076e5c28a0056', 'qualification:b-com-general-honours:bachelor-of-commerce-general-honours', 'career:next:accounting-audit-roles', 'career_outcome',
 'Accounting & audit roles', 'b-com-general-honours', '{"original_next_step_label":"Accounting & audit roles","original_index":4,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:380b3bce6b1ae70c884b', 'stage:class-11-12-commerce', 'course:chartered-accountancy-ca', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'chartered-accountancy-ca', '{"stream_tag":"COMMERCE","rule_basis":"Passed or appearing in 12th from a recognized board; direct entry exemptions exist for graduates"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:83586cd6198d08888fba', 'stage:class-11-12-arts', 'course:chartered-accountancy-ca', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'chartered-accountancy-ca', '{"stream_tag":"ARTS","rule_basis":"Passed or appearing in 12th from a recognized board; direct entry exemptions exist for graduates"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5d0d790a3122f2f98b4f', 'course:chartered-accountancy-ca', 'qualification:chartered-accountancy-ca:chartered-accountant-icai-qualification', 'qualification',
 'Completes / awards Chartered Accountant (ICAI qualification)', 'chartered-accountancy-ca', '{"degree_text":"Chartered Accountant (ICAI qualification)","duration":"3-5 years (including articleship)"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1d0dce78ab81b922f259', 'qualification:chartered-accountancy-ca:chartered-accountant-icai-qualification', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'chartered-accountancy-ca', '{"duration":"3-5 years (including articleship)"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:eaa4bbb5f5cf06a3d62d', 'exam:entry:ca-foundation', 'course:chartered-accountancy-ca', 'listed_entrance_route',
 'Listed admission route to Chartered Accountancy (CA)', 'chartered-accountancy-ca', '{"exam_label":"CA Foundation","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:67a6318caf377bd9e288', 'qualification:chartered-accountancy-ca:chartered-accountant-icai-qualification', 'career:next:statutory-audit', 'career_outcome',
 'Statutory audit', 'chartered-accountancy-ca', '{"original_next_step_label":"Statutory audit","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0cb48b77ee150ee762df', 'qualification:chartered-accountancy-ca:chartered-accountant-icai-qualification', 'career:next:tax-advisory', 'career_outcome',
 'Tax advisory', 'chartered-accountancy-ca', '{"original_next_step_label":"Tax advisory","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:99ce46297c270b452aef', 'qualification:chartered-accountancy-ca:chartered-accountant-icai-qualification', 'career:next:cfo-track', 'career_outcome',
 'CFO track', 'chartered-accountancy-ca', '{"original_next_step_label":"CFO track","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:01af4fb9f37b4f6d87d4', 'qualification:chartered-accountancy-ca:chartered-accountant-icai-qualification', 'professional_route:next:practice', 'professional_route',
 'Practice', 'chartered-accountancy-ca', '{"original_next_step_label":"Practice","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:183ae00cdb1d1763d344', 'stage:class-11-12-commerce', 'course:company-secretary-cs', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'company-secretary-cs', '{"stream_tag":"COMMERCE","rule_basis":"Passed or appearing in 10+2 (Commerce, Arts, or Science; Fine Arts excluded from CSEET)"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2d177867be24014b5d33', 'stage:class-11-12-arts', 'course:company-secretary-cs', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'company-secretary-cs', '{"stream_tag":"ARTS","rule_basis":"Passed or appearing in 10+2 (Commerce, Arts, or Science; Fine Arts excluded from CSEET)"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ff50f40b3d23bcd903fd', 'course:company-secretary-cs', 'qualification:company-secretary-cs:company-secretary-icsi-qualification', 'qualification',
 'Completes / awards Company Secretary (ICSI qualification)', 'company-secretary-cs', '{"degree_text":"Company Secretary (ICSI qualification)","duration":"2-4 years (including practical training)"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bb017676bede62bb3214', 'qualification:company-secretary-cs:company-secretary-icsi-qualification', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'company-secretary-cs', '{"duration":"2-4 years (including practical training)"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f454f0703a088c80f4b4', 'exam:entry:cseet', 'course:company-secretary-cs', 'listed_entrance_route',
 'Listed admission route to Company Secretary (CS)', 'company-secretary-cs', '{"exam_label":"CSEET","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:83e9cbe87d7f40efba29', 'qualification:company-secretary-cs:company-secretary-icsi-qualification', 'career:next:corporate-compliance', 'career_outcome',
 'Corporate compliance', 'company-secretary-cs', '{"original_next_step_label":"Corporate compliance","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a73d06377a63d0642d3e', 'qualification:company-secretary-cs:company-secretary-icsi-qualification', 'career:next:board-advisory', 'career_outcome',
 'Board advisory', 'company-secretary-cs', '{"original_next_step_label":"Board advisory","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1f5acc92047ffc68d2ec', 'qualification:company-secretary-cs:company-secretary-icsi-qualification', 'career:next:legal-governance', 'career_outcome',
 'Legal governance', 'company-secretary-cs', '{"original_next_step_label":"Legal governance","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bbea4a863aa25185295e', 'qualification:company-secretary-cs:company-secretary-icsi-qualification', 'qualification:next:llb', 'further_study',
 'LLB', 'company-secretary-cs', '{"original_next_step_label":"LLB","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:16a0398924593d186a33', 'stage:class-11-12-commerce', 'course:cost-management-accountancy-cma', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'cost-management-accountancy-cma', '{"stream_tag":"COMMERCE","rule_basis":"Passed 10+2 or equivalent from a recognized board; provisional admission rules apply"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:94e4537e27d4df1d619b', 'stage:class-11-12-arts', 'course:cost-management-accountancy-cma', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'cost-management-accountancy-cma', '{"stream_tag":"ARTS","rule_basis":"Passed 10+2 or equivalent from a recognized board; provisional admission rules apply"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8389e949451251309df2', 'course:cost-management-accountancy-cma', 'qualification:cost-management-accountancy-cma:cost-and-management-accountant-icmai-qualification', 'qualification',
 'Completes / awards Cost and Management Accountant (ICMAI qualification)', 'cost-management-accountancy-cma', '{"degree_text":"Cost and Management Accountant (ICMAI qualification)","duration":"3-4 years (including practical training)"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ee9e00c901aac14ced2a', 'qualification:cost-management-accountancy-cma:cost-and-management-accountant-icmai-qualification', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'cost-management-accountancy-cma', '{"duration":"3-4 years (including practical training)"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ba134b748c7f9e37425e', 'exam:entry:cma-foundation', 'course:cost-management-accountancy-cma', 'listed_entrance_route',
 'Listed admission route to Cost and Management Accountancy (CMA)', 'cost-management-accountancy-cma', '{"exam_label":"CMA Foundation","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:21094f34738e9b06e35b', 'qualification:cost-management-accountancy-cma:cost-and-management-accountant-icmai-qualification', 'career:next:cost-audit', 'career_outcome',
 'Cost audit', 'cost-management-accountancy-cma', '{"original_next_step_label":"Cost audit","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:967b8c0f61e4395513ec', 'qualification:cost-management-accountancy-cma:cost-and-management-accountant-icmai-qualification', 'career:next:fp-a', 'career_outcome',
 'FP&A', 'cost-management-accountancy-cma', '{"original_next_step_label":"FP&A","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1eb739c4137fc1c18d74', 'qualification:cost-management-accountancy-cma:cost-and-management-accountant-icmai-qualification', 'career:next:manufacturing-finance', 'career_outcome',
 'Manufacturing finance', 'cost-management-accountancy-cma', '{"original_next_step_label":"Manufacturing finance","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:08f1993cb8906269de42', 'qualification:cost-management-accountancy-cma:cost-and-management-accountant-icmai-qualification', 'career:next:advisory', 'career_outcome',
 'Advisory', 'cost-management-accountancy-cma', '{"original_next_step_label":"Advisory","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:faa4791eaa2778319ac5', 'stage:class-11-12-commerce', 'course:bba-bms-management', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'bba-bms-management', '{"stream_tag":"COMMERCE","rule_basis":"12th pass from a recognized board; subject and percentage cutoffs vary by institute"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d0be642b54146484c6d0', 'stage:class-11-12-arts', 'course:bba-bms-management', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'bba-bms-management', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board; subject and percentage cutoffs vary by institute"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:43d9a4a9f360d7e32867', 'course:bba-bms-management', 'qualification:bba-bms-management:bachelor-of-business-administration-management-studies', 'qualification',
 'Completes / awards Bachelor of Business Administration / Management Studies', 'bba-bms-management', '{"degree_text":"Bachelor of Business Administration / Management Studies","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:935ec1ea581670db260a', 'qualification:bba-bms-management:bachelor-of-business-administration-management-studies', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'bba-bms-management', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:bb6808f51dc8bb8b639a', 'exam:entry:cuet-ug', 'course:bba-bms-management', 'listed_entrance_route',
 'Listed admission route to BBA / BMS (Management & Operations)', 'bba-bms-management', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8e87f937f4d11b135803', 'exam:entry:npat', 'course:bba-bms-management', 'listed_entrance_route',
 'Listed admission route to BBA / BMS (Management & Operations)', 'bba-bms-management', '{"exam_label":"NPAT","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7fba1a02a8529372c1b6', 'exam:entry:set', 'course:bba-bms-management', 'listed_entrance_route',
 'Listed admission route to BBA / BMS (Management & Operations)', 'bba-bms-management', '{"exam_label":"SET","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e88b27f98134deef3232', 'qualification:bba-bms-management:bachelor-of-business-administration-management-studies', 'qualification:next:mba', 'further_study',
 'MBA', 'bba-bms-management', '{"original_next_step_label":"MBA","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a485351ec8bbbd32ac6f', 'qualification:bba-bms-management:bachelor-of-business-administration-management-studies', 'career:next:operations-analyst', 'career_outcome',
 'Operations analyst', 'bba-bms-management', '{"original_next_step_label":"Operations analyst","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:142a26516b769de11324', 'qualification:bba-bms-management:bachelor-of-business-administration-management-studies', 'career:next:product-management', 'career_outcome',
 'Product management', 'bba-bms-management', '{"original_next_step_label":"Product management","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3258b45f6a0dc2822105', 'qualification:bba-bms-management:bachelor-of-business-administration-management-studies', 'career:next:consulting', 'career_outcome',
 'Consulting', 'bba-bms-management', '{"original_next_step_label":"Consulting","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c72db9c179e4bb85c766', 'stage:class-11-12-commerce', 'course:integrated-programme-management-ipm', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'integrated-programme-management-ipm', '{"stream_tag":"COMMERCE","rule_basis":"10th and 12th pass with institute-specific minimum marks and age limits; no stream restriction"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2ad56ac8c25962ae1b98', 'stage:class-11-12-arts', 'course:integrated-programme-management-ipm', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'integrated-programme-management-ipm', '{"stream_tag":"ARTS","rule_basis":"10th and 12th pass with institute-specific minimum marks and age limits; no stream restriction"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:becc64f3a35ae3c6989d', 'course:integrated-programme-management-ipm', 'qualification:integrated-programme-management-ipm:integrated-bba-mba-ipm', 'qualification',
 'Completes / awards Integrated BBA + MBA (IPM)', 'integrated-programme-management-ipm', '{"degree_text":"Integrated BBA + MBA (IPM)","duration":"5 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3b259a53ddbb8fd1ef51', 'qualification:integrated-programme-management-ipm:integrated-bba-mba-ipm', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'integrated-programme-management-ipm', '{"duration":"5 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8d11889696c6fadee844', 'exam:entry:ipmat', 'course:integrated-programme-management-ipm', 'listed_entrance_route',
 'Listed admission route to Integrated Programme in Management (IPM)', 'integrated-programme-management-ipm', '{"exam_label":"IPMAT","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a23c6efabc01fc914d1b', 'exam:entry:jipmat', 'course:integrated-programme-management-ipm', 'listed_entrance_route',
 'Listed admission route to Integrated Programme in Management (IPM)', 'integrated-programme-management-ipm', '{"exam_label":"JIPMAT","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4c4ae1927481c8be1179', 'qualification:integrated-programme-management-ipm:integrated-bba-mba-ipm', 'career:next:management-consulting', 'career_outcome',
 'Management consulting', 'integrated-programme-management-ipm', '{"original_next_step_label":"Management consulting","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c20ab07c3c4f22a20b70', 'qualification:integrated-programme-management-ipm:integrated-bba-mba-ipm', 'career:next:corporate-strategy', 'career_outcome',
 'Corporate strategy', 'integrated-programme-management-ipm', '{"original_next_step_label":"Corporate strategy","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f73d8b8fb6a1837965ec', 'qualification:integrated-programme-management-ipm:integrated-bba-mba-ipm', 'career:next:investment-banking', 'career_outcome',
 'Investment banking', 'integrated-programme-management-ipm', '{"original_next_step_label":"Investment banking","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b0f5a7c7ffda738cd359', 'stage:class-11-12-commerce', 'course:economics-ug', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'economics-ug', '{"stream_tag":"COMMERCE","rule_basis":"12th pass from a recognized board; Mathematics is required by select Honours/B.Sc Economics programs"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a2ff7b68463defc53651', 'stage:class-11-12-arts', 'course:economics-ug', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'economics-ug', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board; Mathematics is required by select Honours/B.Sc Economics programs"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4eb9bb8771e5c10f0dd7', 'course:economics-ug', 'qualification:economics-ug:ba-b-sc-b-econ-in-economics', 'qualification',
 'Completes / awards BA / B.Sc / B.Econ in Economics', 'economics-ug', '{"degree_text":"BA / B.Sc / B.Econ in Economics","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:18784f8e19d85c9e1036', 'qualification:economics-ug:ba-b-sc-b-econ-in-economics', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'economics-ug', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:86d703a7eec8ac948f4d', 'exam:entry:cuet-ug', 'course:economics-ug', 'listed_entrance_route',
 'Listed admission route to Economics (BA / B.Sc / B.Econ)', 'economics-ug', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:20de2f6aca59eab31df9', 'qualification:economics-ug:ba-b-sc-b-econ-in-economics', 'qualification:next:ma-m-sc-economics', 'further_study',
 'MA/M.Sc Economics', 'economics-ug', '{"original_next_step_label":"MA/M.Sc Economics","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:742dc744e37091e54e44', 'qualification:economics-ug:ba-b-sc-b-econ-in-economics', 'career:next:policy-research', 'career_outcome',
 'Policy research', 'economics-ug', '{"original_next_step_label":"Policy research","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4b54e5c6f0728cc6dfe9', 'qualification:economics-ug:ba-b-sc-b-econ-in-economics', 'career:next:economic-consulting', 'career_outcome',
 'Economic consulting', 'economics-ug', '{"original_next_step_label":"Economic consulting","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6cfc4f4db48e49a91069', 'qualification:economics-ug:ba-b-sc-b-econ-in-economics', 'career:next:civil-services', 'career_outcome',
 'Civil services', 'economics-ug', '{"original_next_step_label":"Civil services","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:242a521c71d0a13885d5', 'stage:class-11-12-commerce', 'course:banking-finance-insurance', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'banking-finance-insurance', '{"stream_tag":"COMMERCE","rule_basis":"12th with Commerce or equivalent; no standalone national entrance exam separate from university admissions"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:100ba304cf10c14015c6', 'course:banking-finance-insurance', 'qualification:banking-finance-insurance:b-com-bba-in-banking-finance-insurance', 'qualification',
 'Completes / awards B.Com / BBA in Banking, Finance & Insurance', 'banking-finance-insurance', '{"degree_text":"B.Com / BBA in Banking, Finance & Insurance","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e7eac34434ac4b861dfd', 'qualification:banking-finance-insurance:b-com-bba-in-banking-finance-insurance', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'banking-finance-insurance', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3cf74448160ea48bdc78', 'exam:entry:cuet-ug', 'course:banking-finance-insurance', 'listed_entrance_route',
 'Listed admission route to Banking, Finance & Insurance Studies', 'banking-finance-insurance', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:20c3872932e9c7e4f421', 'qualification:banking-finance-insurance:b-com-bba-in-banking-finance-insurance', 'qualification:next:mba-finance', 'further_study',
 'MBA Finance', 'banking-finance-insurance', '{"original_next_step_label":"MBA Finance","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e384b27398c29b593337', 'qualification:banking-finance-insurance:b-com-bba-in-banking-finance-insurance', 'unclassified:next:banking-exams', 'unclassified_next_step',
 'Banking exams', 'banking-finance-insurance', '{"original_next_step_label":"Banking exams","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.4,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9271735791cbca08c7b9', 'qualification:banking-finance-insurance:b-com-bba-in-banking-finance-insurance', 'career:next:credit-risk', 'career_outcome',
 'Credit risk', 'banking-finance-insurance', '{"original_next_step_label":"Credit risk","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7ce980d79f13f73e09ab', 'qualification:banking-finance-insurance:b-com-bba-in-banking-finance-insurance', 'career:next:insurance-operations', 'career_outcome',
 'Insurance operations', 'banking-finance-insurance', '{"original_next_step_label":"Insurance operations","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8de2016a3c17c04b0d8d', 'stage:class-11-12-commerce', 'course:global-finance-certifications', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'global-finance-certifications', '{"stream_tag":"COMMERCE","rule_basis":"Direct entry after 12th requires five subjects including English and Maths/Accounts (65% in two, 50%+ in others); FIA fallback exists"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:86b9f8aeaa6b98b44c3a', 'course:global-finance-certifications', 'qualification:global-finance-certifications:acca-cfa-cpa-professional-credentials', 'qualification',
 'Completes / awards ACCA / CFA / CPA Professional Credentials', 'global-finance-certifications', '{"degree_text":"ACCA / CFA / CPA Professional Credentials","duration":"2-4 years (plus experience requirements)"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:834a542771ff6d268444', 'qualification:global-finance-certifications:acca-cfa-cpa-professional-credentials', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'global-finance-certifications', '{"duration":"2-4 years (plus experience requirements)"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2e06208ec71df324ab24', 'exam:entry:acca-qualification-exams', 'course:global-finance-certifications', 'listed_entrance_route',
 'Listed admission route to Global Finance & Accounting Tracks (ACCA/CFA/CPA)', 'global-finance-certifications', '{"exam_label":"ACCA Qualification Exams","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:69b41652eb37ef642a31', 'qualification:global-finance-certifications:acca-cfa-cpa-professional-credentials', 'career:next:global-audit', 'career_outcome',
 'Global audit', 'global-finance-certifications', '{"original_next_step_label":"Global audit","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8a02acc256ef6d9b41ae', 'qualification:global-finance-certifications:acca-cfa-cpa-professional-credentials', 'career:next:equity-research', 'career_outcome',
 'Equity research', 'global-finance-certifications', '{"original_next_step_label":"Equity research","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0d6a1092b75ceedc0350', 'qualification:global-finance-certifications:acca-cfa-cpa-professional-credentials', 'career:next:financial-reporting', 'career_outcome',
 'Financial reporting', 'global-finance-certifications', '{"original_next_step_label":"Financial reporting","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9613b5d02be22f939ed7', 'qualification:global-finance-certifications:acca-cfa-cpa-professional-credentials', 'career:next:advisory', 'career_outcome',
 'Advisory', 'global-finance-certifications', '{"original_next_step_label":"Advisory","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b9103183f94b011ffec7', 'stage:class-11-12-arts', 'course:ba-general-honours-humanities', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'ba-general-honours-humanities', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board; university cutoffs vary by discipline"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8c242cd777cfa9a04073', 'course:ba-general-honours-humanities', 'qualification:ba-general-honours-humanities:bachelor-of-arts-general-honours', 'qualification',
 'Completes / awards Bachelor of Arts (General / Honours)', 'ba-general-honours-humanities', '{"degree_text":"Bachelor of Arts (General / Honours)","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:061ac9ef87fdd6745560', 'qualification:ba-general-honours-humanities:bachelor-of-arts-general-honours', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'ba-general-honours-humanities', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6c5dcc2e149b01ba66e2', 'exam:entry:cuet-ug', 'course:ba-general-honours-humanities', 'listed_entrance_route',
 'Listed admission route to BA (General/Honours, Social Sciences & Humanities)', 'ba-general-honours-humanities', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3ea2b365d2c6508ece14', 'qualification:ba-general-honours-humanities:bachelor-of-arts-general-honours', 'qualification:next:ma', 'further_study',
 'MA', 'ba-general-honours-humanities', '{"original_next_step_label":"MA","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:be42191d64d8b41634c7', 'qualification:ba-general-honours-humanities:bachelor-of-arts-general-honours', 'career:next:civil-services', 'career_outcome',
 'Civil services', 'ba-general-honours-humanities', '{"original_next_step_label":"Civil services","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:88da87a4389768641f66', 'qualification:ba-general-honours-humanities:bachelor-of-arts-general-honours', 'career:next:research', 'career_outcome',
 'Research', 'ba-general-honours-humanities', '{"original_next_step_label":"Research","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:925df0e35f84c511437a', 'qualification:ba-general-honours-humanities:bachelor-of-arts-general-honours', 'career:next:content-policy', 'career_outcome',
 'Content & policy', 'ba-general-honours-humanities', '{"original_next_step_label":"Content & policy","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e6fec120541cbcb568c3', 'stage:class-11-12-arts', 'course:journalism-mass-communication', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'journalism-mass-communication', '{"stream_tag":"ARTS","rule_basis":"12th pass from any stream (Arts/Commerce eligible) from a recognized board"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f33756e7caa4e457d3df', 'stage:class-11-12-commerce', 'course:journalism-mass-communication', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'journalism-mass-communication', '{"stream_tag":"COMMERCE","rule_basis":"12th pass from any stream (Arts/Commerce eligible) from a recognized board"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ce046f425e127d669c33', 'course:journalism-mass-communication', 'qualification:journalism-mass-communication:bachelor-of-journalism-and-mass-communication-bjmc', 'qualification',
 'Completes / awards Bachelor of Journalism and Mass Communication (BJMC)', 'journalism-mass-communication', '{"degree_text":"Bachelor of Journalism and Mass Communication (BJMC)","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:ec854119a1057fb1265d', 'qualification:journalism-mass-communication:bachelor-of-journalism-and-mass-communication-bjmc', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'journalism-mass-communication', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:38437a20fa118b73a746', 'exam:entry:cuet-ug', 'course:journalism-mass-communication', 'listed_entrance_route',
 'Listed admission route to Journalism & Mass Communication', 'journalism-mass-communication', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f6331e200b11fe5f85a3', 'qualification:journalism-mass-communication:bachelor-of-journalism-and-mass-communication-bjmc', 'career:next:broadcast-print-reporting', 'career_outcome',
 'Broadcast/print reporting', 'journalism-mass-communication', '{"original_next_step_label":"Broadcast/print reporting","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c8b48d663de2fb571aff', 'qualification:journalism-mass-communication:bachelor-of-journalism-and-mass-communication-bjmc', 'career:next:strategic-communications', 'career_outcome',
 'Strategic communications', 'journalism-mass-communication', '{"original_next_step_label":"Strategic communications","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4b235fe4eefa3109a1aa', 'qualification:journalism-mass-communication:bachelor-of-journalism-and-mass-communication-bjmc', 'qualification:next:pg-journalism', 'further_study',
 'PG journalism', 'journalism-mass-communication', '{"original_next_step_label":"PG journalism","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:de55e99657a62b6a77b9', 'qualification:journalism-mass-communication:bachelor-of-journalism-and-mass-communication-bjmc', 'career:next:media-production', 'career_outcome',
 'Media production', 'journalism-mass-communication', '{"original_next_step_label":"Media production","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:065926cad627a7b938ce', 'stage:class-11-12-arts', 'course:public-policy-international-relations', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'public-policy-international-relations', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board; university-specific entrance or merit rules apply"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e7803edd03be79cd60b6', 'stage:class-11-12-commerce', 'course:public-policy-international-relations', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'public-policy-international-relations', '{"stream_tag":"COMMERCE","rule_basis":"12th pass from a recognized board; university-specific entrance or merit rules apply"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:298120fd0c019eb0bc24', 'course:public-policy-international-relations', 'qualification:public-policy-international-relations:ba-b-sc-in-public-policy-or-international-relations', 'qualification',
 'Completes / awards BA / B.Sc in Public Policy or International Relations', 'public-policy-international-relations', '{"degree_text":"BA / B.Sc in Public Policy or International Relations","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d0c24f29b62d24e339b8', 'qualification:public-policy-international-relations:ba-b-sc-in-public-policy-or-international-relations', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'public-policy-international-relations', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:de2b8075fd606bfe41cc', 'exam:entry:cuet-ug', 'course:public-policy-international-relations', 'listed_entrance_route',
 'Listed admission route to Public Policy & International Relations', 'public-policy-international-relations', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:193b36f6f10621aa53e9', 'qualification:public-policy-international-relations:ba-b-sc-in-public-policy-or-international-relations', 'qualification:next:master-of-public-policy', 'further_study',
 'Master of Public Policy', 'public-policy-international-relations', '{"original_next_step_label":"Master of Public Policy","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1d750a2700942f160816', 'qualification:public-policy-international-relations:ba-b-sc-in-public-policy-or-international-relations', 'career:next:think-tanks', 'career_outcome',
 'Think tanks', 'public-policy-international-relations', '{"original_next_step_label":"Think tanks","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:aad733df62cbc90d2655', 'qualification:public-policy-international-relations:ba-b-sc-in-public-policy-or-international-relations', 'career:next:diplomacy-ngos', 'career_outcome',
 'Diplomacy/NGOs', 'public-policy-international-relations', '{"original_next_step_label":"Diplomacy/NGOs","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2c707daadfc9a3b87880', 'qualification:public-policy-international-relations:ba-b-sc-in-public-policy-or-international-relations', 'career:next:legislative-research', 'career_outcome',
 'Legislative research', 'public-policy-international-relations', '{"original_next_step_label":"Legislative research","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6eb5175c07fd7a82b238', 'stage:class-11-12-arts', 'course:social-work-bsw', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'social-work-bsw', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board; interview/aptitude checks may apply at select institutes"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f6afca06d15a93ade43a', 'course:social-work-bsw', 'qualification:social-work-bsw:bachelor-of-social-work-bsw', 'qualification',
 'Completes / awards Bachelor of Social Work (BSW)', 'social-work-bsw', '{"degree_text":"Bachelor of Social Work (BSW)","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6d586a79ab07e7595fd7', 'qualification:social-work-bsw:bachelor-of-social-work-bsw', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'social-work-bsw', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:820b286dca60f02bda55', 'exam:entry:cuet-ug', 'course:social-work-bsw', 'listed_entrance_route',
 'Listed admission route to Social Work (BSW)', 'social-work-bsw', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2ac086a36fef5ab923c9', 'qualification:social-work-bsw:bachelor-of-social-work-bsw', 'qualification:next:msw', 'further_study',
 'MSW', 'social-work-bsw', '{"original_next_step_label":"MSW","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:476718f83e2ee35c2151', 'qualification:social-work-bsw:bachelor-of-social-work-bsw', 'career:next:community-development', 'career_outcome',
 'Community development', 'social-work-bsw', '{"original_next_step_label":"Community development","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:88348a6b6c4c5995709d', 'qualification:social-work-bsw:bachelor-of-social-work-bsw', 'career:next:csr-programs', 'career_outcome',
 'CSR programs', 'social-work-bsw', '{"original_next_step_label":"CSR programs","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:cf6f15993a645c21cf14', 'qualification:social-work-bsw:bachelor-of-social-work-bsw', 'career:next:policy-advocacy', 'career_outcome',
 'Policy advocacy', 'social-work-bsw', '{"original_next_step_label":"Policy advocacy","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:dcc0a5c3cbe7c5fd82b1', 'stage:class-11-12-arts', 'course:languages-linguistics-translation', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'languages-linguistics-translation', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board; language proficiency tests may apply"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9fc2a6018346e9e921ba', 'course:languages-linguistics-translation', 'qualification:languages-linguistics-translation:ba-hons-in-languages-linguistics', 'qualification',
 'Completes / awards BA (Hons) in Languages / Linguistics', 'languages-linguistics-translation', '{"degree_text":"BA (Hons) in Languages / Linguistics","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1a048341b57990910ef0', 'qualification:languages-linguistics-translation:ba-hons-in-languages-linguistics', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'languages-linguistics-translation', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:6d609b5787314b9bdde4', 'exam:entry:cuet-ug', 'course:languages-linguistics-translation', 'listed_entrance_route',
 'Listed admission route to Languages, Linguistics & Translation Studies', 'languages-linguistics-translation', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:da8b1e8db033d113ed74', 'qualification:languages-linguistics-translation:ba-hons-in-languages-linguistics', 'qualification:next:ma-linguistics', 'further_study',
 'MA Linguistics', 'languages-linguistics-translation', '{"original_next_step_label":"MA Linguistics","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0cd6a8448cb29e38acdf', 'qualification:languages-linguistics-translation:ba-hons-in-languages-linguistics', 'career:next:localization-translation', 'career_outcome',
 'Localization/Translation', 'languages-linguistics-translation', '{"original_next_step_label":"Localization/Translation","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c8db84a353762a6b54ad', 'qualification:languages-linguistics-translation:ba-hons-in-languages-linguistics', 'career:next:publishing', 'career_outcome',
 'Publishing', 'languages-linguistics-translation', '{"original_next_step_label":"Publishing","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a5bcf4d470158943d8f9', 'qualification:languages-linguistics-translation:ba-hons-in-languages-linguistics', 'career:next:interpretation', 'career_outcome',
 'Interpretation', 'languages-linguistics-translation', '{"original_next_step_label":"Interpretation","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:46bb9fd2bab1b766c97b', 'stage:class-11-12-arts', 'course:fine-performing-arts-bfa-bpa', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'fine-performing-arts-bfa-bpa', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board plus portfolio review or practical audition"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:fb496902c6f08b7e0d9c', 'course:fine-performing-arts-bfa-bpa', 'qualification:fine-performing-arts-bfa-bpa:bachelor-of-fine-arts-bfa-bachelor-of-performing-arts-bpa', 'qualification',
 'Completes / awards Bachelor of Fine Arts (BFA) / Bachelor of Performing Arts (BPA)', 'fine-performing-arts-bfa-bpa', '{"degree_text":"Bachelor of Fine Arts (BFA) / Bachelor of Performing Arts (BPA)","duration":"4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:5e250d31f227c313eead', 'qualification:fine-performing-arts-bfa-bpa:bachelor-of-fine-arts-bfa-bachelor-of-performing-arts-bpa', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'fine-performing-arts-bfa-bpa', '{"duration":"4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4cece0d2f3ebd041c429', 'exam:entry:cuet-ug', 'course:fine-performing-arts-bfa-bpa', 'listed_entrance_route',
 'Listed admission route to Fine & Performing Arts (BFA / BPA)', 'fine-performing-arts-bfa-bpa', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:646a38813f819f6e922f', 'qualification:fine-performing-arts-bfa-bpa:bachelor-of-fine-arts-bfa-bachelor-of-performing-arts-bpa', 'qualification:next:mfa-mpa', 'further_study',
 'MFA/MPA', 'fine-performing-arts-bfa-bpa', '{"original_next_step_label":"MFA/MPA","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:113ee6afedd1d8cb4f06', 'qualification:fine-performing-arts-bfa-bpa:bachelor-of-fine-arts-bfa-bachelor-of-performing-arts-bpa', 'career:next:studio-practice', 'career_outcome',
 'Studio practice', 'fine-performing-arts-bfa-bpa', '{"original_next_step_label":"Studio practice","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1897d0f536fb09a4018b', 'qualification:fine-performing-arts-bfa-bpa:bachelor-of-fine-arts-bfa-bachelor-of-performing-arts-bpa', 'career:next:stage-screen-arts', 'career_outcome',
 'Stage/screen arts', 'fine-performing-arts-bfa-bpa', '{"original_next_step_label":"Stage/screen arts","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9021d29a204210dbaf36', 'qualification:fine-performing-arts-bfa-bpa:bachelor-of-fine-arts-bfa-bachelor-of-performing-arts-bpa', 'career:next:curatorial-work', 'career_outcome',
 'Curatorial work', 'fine-performing-arts-bfa-bpa', '{"original_next_step_label":"Curatorial work","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d1690af84f48c6b4b224', 'stage:class-11-12-arts', 'course:integrated-teacher-education-itep', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'integrated-teacher-education-itep', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board under NCTE-recognized ITEP admission rules"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:378c7d1de8eb3e68fb39', 'stage:class-11-12-commerce', 'course:integrated-teacher-education-itep', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'integrated-teacher-education-itep', '{"stream_tag":"COMMERCE","rule_basis":"12th pass from a recognized board under NCTE-recognized ITEP admission rules"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:abd25eede4f4b2442e2c', 'course:integrated-teacher-education-itep', 'qualification:integrated-teacher-education-itep:integrated-teacher-education-programme-ba-b-ed-b-com-b-ed', 'qualification',
 'Completes / awards Integrated Teacher Education Programme (BA-B.Ed / B.Com-B.Ed)', 'integrated-teacher-education-itep', '{"degree_text":"Integrated Teacher Education Programme (BA-B.Ed / B.Com-B.Ed)","duration":"4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:09958331aa44770c0a9b', 'qualification:integrated-teacher-education-itep:integrated-teacher-education-programme-ba-b-ed-b-com-b-ed', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'integrated-teacher-education-itep', '{"duration":"4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0e77e08373c9e7619496', 'exam:entry:ncet', 'course:integrated-teacher-education-itep', 'listed_entrance_route',
 'Listed admission route to Integrated Teacher Education (BA-B.Ed / B.Com-B.Ed)', 'integrated-teacher-education-itep', '{"exam_label":"NCET","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:9d89e51d84814b0fd3b9', 'qualification:integrated-teacher-education-itep:integrated-teacher-education-programme-ba-b-ed-b-com-b-ed', 'career:next:school-teaching', 'career_outcome',
 'School teaching', 'integrated-teacher-education-itep', '{"original_next_step_label":"School teaching","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7e97cee383c77f960211', 'qualification:integrated-teacher-education-itep:integrated-teacher-education-programme-ba-b-ed-b-com-b-ed', 'qualification:next:m-ed', 'further_study',
 'M.Ed', 'integrated-teacher-education-itep', '{"original_next_step_label":"M.Ed","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2fa991c8258302cbf529', 'qualification:integrated-teacher-education-itep:integrated-teacher-education-programme-ba-b-ed-b-com-b-ed', 'career:next:curriculum-design', 'career_outcome',
 'Curriculum design', 'integrated-teacher-education-itep', '{"original_next_step_label":"Curriculum design","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:fd07d1f9a304ee7008b1', 'qualification:integrated-teacher-education-itep:integrated-teacher-education-programme-ba-b-ed-b-com-b-ed', 'career:next:education-administration', 'career_outcome',
 'Education administration', 'integrated-teacher-education-itep', '{"original_next_step_label":"Education administration","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:c6100ec6617fe877d378', 'stage:class-11-12-commerce', 'course:hospitality-tourism-management', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'hospitality-tourism-management', '{"stream_tag":"COMMERCE","rule_basis":"12th pass from a recognized board with English as a subject"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b5ce92e78d775ff043de', 'stage:class-11-12-arts', 'course:hospitality-tourism-management', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'hospitality-tourism-management', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board with English as a subject"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a241d8a0034130388949', 'course:hospitality-tourism-management', 'qualification:hospitality-tourism-management:bachelor-of-hotel-management-bhm-bttm', 'qualification',
 'Completes / awards Bachelor of Hotel Management (BHM) / BTTM', 'hospitality-tourism-management', '{"degree_text":"Bachelor of Hotel Management (BHM) / BTTM","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:544f9ec16aac2b241059', 'qualification:hospitality-tourism-management:bachelor-of-hotel-management-bhm-bttm', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'hospitality-tourism-management', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e23d0b0523341b8b3917', 'exam:entry:nchmct-jee', 'course:hospitality-tourism-management', 'listed_entrance_route',
 'Listed admission route to Hospitality & Tourism Management (BHM / BTTM)', 'hospitality-tourism-management', '{"exam_label":"NCHMCT JEE","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:202e27e8c994bddb5ced', 'qualification:hospitality-tourism-management:bachelor-of-hotel-management-bhm-bttm', 'career:next:hotel-operations', 'career_outcome',
 'Hotel operations', 'hospitality-tourism-management', '{"original_next_step_label":"Hotel operations","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1a7986bc84ed6db0ff62', 'qualification:hospitality-tourism-management:bachelor-of-hotel-management-bhm-bttm', 'career:next:tourism-boards', 'career_outcome',
 'Tourism boards', 'hospitality-tourism-management', '{"original_next_step_label":"Tourism boards","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:810142657b588ec29f67', 'qualification:hospitality-tourism-management:bachelor-of-hotel-management-bhm-bttm', 'career:next:hospitality-mba', 'career_outcome',
 'Hospitality MBA', 'hospitality-tourism-management', '{"original_next_step_label":"Hospitality MBA","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:88e8f1e50ced5fa8d278', 'qualification:hospitality-tourism-management:bachelor-of-hotel-management-bhm-bttm', 'career:next:event-management', 'career_outcome',
 'Event management', 'hospitality-tourism-management', '{"original_next_step_label":"Event management","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:66f41f2fc378cdf24215', 'stage:class-11-12-commerce', 'course:digital-marketing-brand-strategy', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'digital-marketing-brand-strategy', '{"stream_tag":"COMMERCE","rule_basis":"12th pass from a recognized board; offered via BBA/B.Com/BA marketing tracks"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3c04ef34af11c3c4a6a7', 'stage:class-11-12-arts', 'course:digital-marketing-brand-strategy', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'digital-marketing-brand-strategy', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board; offered via BBA/B.Com/BA marketing tracks"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e6985e455adc167bdf32', 'course:digital-marketing-brand-strategy', 'qualification:digital-marketing-brand-strategy:bba-b-com-ba-marketing-brand-strategy', 'qualification',
 'Completes / awards BBA / B.Com / BA (Marketing & Brand Strategy)', 'digital-marketing-brand-strategy', '{"degree_text":"BBA / B.Com / BA (Marketing & Brand Strategy)","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:54bd120520c50e557809', 'qualification:digital-marketing-brand-strategy:bba-b-com-ba-marketing-brand-strategy', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'digital-marketing-brand-strategy', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:159d338dfab4d5aef449', 'exam:entry:cuet-ug', 'course:digital-marketing-brand-strategy', 'listed_entrance_route',
 'Listed admission route to Digital Marketing & Brand Strategy', 'digital-marketing-brand-strategy', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e99a5f93a980a9e3d00b', 'qualification:digital-marketing-brand-strategy:bba-b-com-ba-marketing-brand-strategy', 'career:next:performance-marketing', 'career_outcome',
 'Performance marketing', 'digital-marketing-brand-strategy', '{"original_next_step_label":"Performance marketing","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e05a2f8b032116f5f3b9', 'qualification:digital-marketing-brand-strategy:bba-b-com-ba-marketing-brand-strategy', 'career:next:brand-management', 'career_outcome',
 'Brand management', 'digital-marketing-brand-strategy', '{"original_next_step_label":"Brand management","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:4be4f22dd7caea57945f', 'qualification:digital-marketing-brand-strategy:bba-b-com-ba-marketing-brand-strategy', 'qualification:next:mba-marketing', 'further_study',
 'MBA Marketing', 'digital-marketing-brand-strategy', '{"original_next_step_label":"MBA Marketing","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:8f20e380d9515fabeddc', 'qualification:digital-marketing-brand-strategy:bba-b-com-ba-marketing-brand-strategy', 'career:next:growth-consulting', 'career_outcome',
 'Growth consulting', 'digital-marketing-brand-strategy', '{"original_next_step_label":"Growth consulting","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e35aaf806fa891b71c90', 'stage:class-11-12-arts', 'course:library-information-science', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'library-information-science', '{"stream_tag":"ARTS","rule_basis":"Recognized qualifying qualification per university rules (commonly bachelor''s or integrated UG/PG tracks)"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:71a61afb6659886d1723', 'stage:class-11-12-commerce', 'course:library-information-science', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'library-information-science', '{"stream_tag":"COMMERCE","rule_basis":"Recognized qualifying qualification per university rules (commonly bachelor''s or integrated UG/PG tracks)"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:0c3e1ee54661899e5445', 'course:library-information-science', 'qualification:library-information-science:bachelor-of-library-and-information-science-blis', 'qualification',
 'Completes / awards Bachelor of Library and Information Science (BLIS)', 'library-information-science', '{"degree_text":"Bachelor of Library and Information Science (BLIS)","duration":"1-3 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b0b8647d810f64c4b1af', 'qualification:library-information-science:bachelor-of-library-and-information-science-blis', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'library-information-science', '{"duration":"1-3 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:12ad8517ec57c1aa9ab9', 'qualification:library-information-science:bachelor-of-library-and-information-science-blis', 'qualification:next:mlis', 'further_study',
 'MLIS', 'library-information-science', '{"original_next_step_label":"MLIS","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2274638d11bafacb1c36', 'qualification:library-information-science:bachelor-of-library-and-information-science-blis', 'career:next:archival-management', 'career_outcome',
 'Archival management', 'library-information-science', '{"original_next_step_label":"Archival management","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e90a48d1b3124313c1e1', 'qualification:library-information-science:bachelor-of-library-and-information-science-blis', 'career:next:digital-repositories', 'career_outcome',
 'Digital repositories', 'library-information-science', '{"original_next_step_label":"Digital repositories","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:d93caf3a73196a08de7c', 'qualification:library-information-science:bachelor-of-library-and-information-science-blis', 'career:next:research-librarianship', 'career_outcome',
 'Research librarianship', 'library-information-science', '{"original_next_step_label":"Research librarianship","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1ee38adbce78ac3e4412', 'stage:class-11-12-arts', 'course:archaeology-museology-heritage', 'eligible_for',
 'Potentially eligible — check course-specific rule', 'archaeology-museology-heritage', '{"stream_tag":"ARTS","rule_basis":"12th pass from a recognized board; specialization typically deepens at PG level"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.stream_tags and eligibility text.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:1a1ee7747bf1ce4d6cfe', 'course:archaeology-museology-heritage', 'qualification:archaeology-museology-heritage:ba-b-sc-in-archaeology-heritage-studies', 'qualification',
 'Completes / awards BA / B.Sc in Archaeology & Heritage Studies', 'archaeology-museology-heritage', '{"degree_text":"BA / B.Sc in Archaeology & Heritage Studies","duration":"3-4 years"}'::jsonb, 0.85,
 'needs_review', 'Taken directly from study_paths.degree field.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:24da5b83d57720431ff0', 'qualification:archaeology-museology-heritage:ba-b-sc-in-archaeology-heritage-studies', 'stage:undergraduate-degree', 'progression',
 'Bachelor’s / undergraduate qualification completed', 'archaeology-museology-heritage', '{"duration":"3-4 years"}'::jsonb, 0.75,
 'needs_review', 'Links completed qualification to the shared undergraduate milestone.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:92008a30982f656e1cf1', 'exam:entry:cuet-ug', 'course:archaeology-museology-heritage', 'listed_entrance_route',
 'Listed admission route to Archaeology, Museology & Heritage Studies', 'archaeology-museology-heritage', '{"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.7,
 'needs_review', 'Derived from study_paths.entrance_exams array.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:42b55e6951f5a909371e', 'qualification:archaeology-museology-heritage:ba-b-sc-in-archaeology-heritage-studies', 'qualification:next:ma-archaeology', 'further_study',
 'MA Archaeology', 'archaeology-museology-heritage', '{"original_next_step_label":"MA Archaeology","original_index":0,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e05844a1f59b60b98241', 'qualification:archaeology-museology-heritage:ba-b-sc-in-archaeology-heritage-studies', 'career:next:asi-museum-roles', 'career_outcome',
 'ASI/Museum roles', 'archaeology-museology-heritage', '{"original_next_step_label":"ASI/Museum roles","original_index":1,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b5ed4a59de4feea28970', 'qualification:archaeology-museology-heritage:ba-b-sc-in-archaeology-heritage-studies', 'career:next:conservation', 'career_outcome',
 'Conservation', 'archaeology-museology-heritage', '{"original_next_step_label":"Conservation","original_index":2,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f86900208bb0d07ff79b', 'qualification:archaeology-museology-heritage:ba-b-sc-in-archaeology-heritage-studies', 'career:next:heritage-policy', 'career_outcome',
 'Heritage policy', 'archaeology-museology-heritage', '{"original_next_step_label":"Heritage policy","original_index":3,"interpretation":"Possible next direction from the source record; not a guaranteed sequence.","from_node_role":"course_award"}'::jsonb, 0.75,
 'needs_review', 'Exact label copied from the source next_steps array; connection to this node is an inferred possible direction.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:2bd6c8df42fda47efabb', 'stage:class-11-12-commerce', 'exam:entry:cuet-ug', 'admission_exam_option',
 'Possible listed entrance exam: CUET-UG', NULL, '{"listed_for_courses":["b-com-general-honours","banking-finance-insurance","bba-bms-management","digital-marketing-brand-strategy","economics-ug","journalism-mass-communication","public-policy-international-relations"],"source_path_ids":["b-com-general-honours","banking-finance-insurance","bba-bms-management","digital-marketing-brand-strategy","economics-ug","journalism-mass-communication","public-policy-international-relations"],"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:414b8ae4a4ddeba5c7da', 'stage:class-11-12-commerce', 'exam:entry:ca-foundation', 'admission_exam_option',
 'Possible listed entrance exam: CA Foundation', NULL, '{"listed_for_courses":["chartered-accountancy-ca"],"source_path_ids":["chartered-accountancy-ca"],"exam_label":"CA Foundation","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:48e8120e31b03e56781b', 'stage:class-11-12-arts', 'exam:entry:ca-foundation', 'admission_exam_option',
 'Possible listed entrance exam: CA Foundation', NULL, '{"listed_for_courses":["chartered-accountancy-ca"],"source_path_ids":["chartered-accountancy-ca"],"exam_label":"CA Foundation","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:489276cdbfabf4c60e92', 'stage:class-11-12-commerce', 'exam:entry:cseet', 'admission_exam_option',
 'Possible listed entrance exam: CSEET', NULL, '{"listed_for_courses":["company-secretary-cs"],"source_path_ids":["company-secretary-cs"],"exam_label":"CSEET","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:feb99bba44101f141a5a', 'stage:class-11-12-arts', 'exam:entry:cseet', 'admission_exam_option',
 'Possible listed entrance exam: CSEET', NULL, '{"listed_for_courses":["company-secretary-cs"],"source_path_ids":["company-secretary-cs"],"exam_label":"CSEET","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:3865479d05a4eb8f5144', 'stage:class-11-12-commerce', 'exam:entry:cma-foundation', 'admission_exam_option',
 'Possible listed entrance exam: CMA Foundation', NULL, '{"listed_for_courses":["cost-management-accountancy-cma"],"source_path_ids":["cost-management-accountancy-cma"],"exam_label":"CMA Foundation","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:a35779d9c0523f3e4f76', 'stage:class-11-12-arts', 'exam:entry:cma-foundation', 'admission_exam_option',
 'Possible listed entrance exam: CMA Foundation', NULL, '{"listed_for_courses":["cost-management-accountancy-cma"],"source_path_ids":["cost-management-accountancy-cma"],"exam_label":"CMA Foundation","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:378d593bb941a3dd3af5', 'stage:class-11-12-arts', 'exam:entry:cuet-ug', 'admission_exam_option',
 'Possible listed entrance exam: CUET-UG', NULL, '{"listed_for_courses":["archaeology-museology-heritage","ba-general-honours-humanities","bba-bms-management","digital-marketing-brand-strategy","economics-ug","fine-performing-arts-bfa-bpa","journalism-mass-communication","languages-linguistics-translation","public-policy-international-relations","social-work-bsw"],"source_path_ids":["archaeology-museology-heritage","ba-general-honours-humanities","bba-bms-management","digital-marketing-brand-strategy","economics-ug","fine-performing-arts-bfa-bpa","journalism-mass-communication","languages-linguistics-translation","public-policy-international-relations","social-work-bsw"],"exam_label":"CUET-UG","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:200b8cd0d80682ad8b4a', 'stage:class-11-12-commerce', 'exam:entry:npat', 'admission_exam_option',
 'Possible listed entrance exam: NPAT', NULL, '{"listed_for_courses":["bba-bms-management"],"source_path_ids":["bba-bms-management"],"exam_label":"NPAT","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e24e79f32ce1b15182fb', 'stage:class-11-12-arts', 'exam:entry:npat', 'admission_exam_option',
 'Possible listed entrance exam: NPAT', NULL, '{"listed_for_courses":["bba-bms-management"],"source_path_ids":["bba-bms-management"],"exam_label":"NPAT","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:532eaf3955d99c5f4b9b', 'stage:class-11-12-commerce', 'exam:entry:set', 'admission_exam_option',
 'Possible listed entrance exam: SET', NULL, '{"listed_for_courses":["bba-bms-management"],"source_path_ids":["bba-bms-management"],"exam_label":"SET","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:dc8748e7d49f7cb9bdd4', 'stage:class-11-12-arts', 'exam:entry:set', 'admission_exam_option',
 'Possible listed entrance exam: SET', NULL, '{"listed_for_courses":["bba-bms-management"],"source_path_ids":["bba-bms-management"],"exam_label":"SET","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:caa42e9649a717dec837', 'stage:class-11-12-commerce', 'exam:entry:ipmat', 'admission_exam_option',
 'Possible listed entrance exam: IPMAT', NULL, '{"listed_for_courses":["integrated-programme-management-ipm"],"source_path_ids":["integrated-programme-management-ipm"],"exam_label":"IPMAT","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:08587a55f5d778b7241c', 'stage:class-11-12-arts', 'exam:entry:ipmat', 'admission_exam_option',
 'Possible listed entrance exam: IPMAT', NULL, '{"listed_for_courses":["integrated-programme-management-ipm"],"source_path_ids":["integrated-programme-management-ipm"],"exam_label":"IPMAT","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:e080e4b8625f77593a2a', 'stage:class-11-12-commerce', 'exam:entry:jipmat', 'admission_exam_option',
 'Possible listed entrance exam: JIPMAT', NULL, '{"listed_for_courses":["integrated-programme-management-ipm"],"source_path_ids":["integrated-programme-management-ipm"],"exam_label":"JIPMAT","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:386522fc13b0442cde2d', 'stage:class-11-12-arts', 'exam:entry:jipmat', 'admission_exam_option',
 'Possible listed entrance exam: JIPMAT', NULL, '{"listed_for_courses":["integrated-programme-management-ipm"],"source_path_ids":["integrated-programme-management-ipm"],"exam_label":"JIPMAT","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:daa53b7fc99f6cc06a1b', 'stage:class-11-12-commerce', 'exam:entry:acca-qualification-exams', 'admission_exam_option',
 'Possible listed entrance exam: ACCA Qualification Exams', NULL, '{"listed_for_courses":["global-finance-certifications"],"source_path_ids":["global-finance-certifications"],"exam_label":"ACCA Qualification Exams","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:7f83f44d32e5e2a2b297', 'stage:class-11-12-arts', 'exam:entry:ncet', 'admission_exam_option',
 'Possible listed entrance exam: NCET', NULL, '{"listed_for_courses":["integrated-teacher-education-itep"],"source_path_ids":["integrated-teacher-education-itep"],"exam_label":"NCET","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:71514c9275e40e7f9258', 'stage:class-11-12-commerce', 'exam:entry:ncet', 'admission_exam_option',
 'Possible listed entrance exam: NCET', NULL, '{"listed_for_courses":["integrated-teacher-education-itep"],"source_path_ids":["integrated-teacher-education-itep"],"exam_label":"NCET","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:f2d82418afce0d183741', 'stage:class-11-12-commerce', 'exam:entry:nchmct-jee', 'admission_exam_option',
 'Possible listed entrance exam: NCHMCT JEE', NULL, '{"listed_for_courses":["hospitality-tourism-management"],"source_path_ids":["hospitality-tourism-management"],"exam_label":"NCHMCT JEE","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

insert into public.pathway_edges
(id, source_node_id, target_node_id, relationship_type, display_label, source_path_id,
 conditions, confidence, verification_status, source_basis, is_published)
values
('edge:b11d151ea5d44e429745', 'stage:class-11-12-arts', 'exam:entry:nchmct-jee', 'admission_exam_option',
 'Possible listed entrance exam: NCHMCT JEE', NULL, '{"listed_for_courses":["hospitality-tourism-management"],"source_path_ids":["hospitality-tourism-management"],"exam_label":"NCHMCT JEE","mandatory_status":"not_established"}'::jsonb, 0.65,
 'needs_review', 'Aggregated from the entrance_exams arrays of the listed courses; this does not mean the exam is mandatory for every course or institution.', false)
on conflict (id) do nothing;

-- eligibility_rules
insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:b-com-general-honours:1', 'b-com-general-honours', '{"COMMERCE"}', '{}',
 false, false, NULL,
 '12th with Commerce or equivalent from a recognized board; university-specific cutoffs apply', '12th with Commerce or equivalent from a recognized board; university-specific cutoffs apply', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:chartered-accountancy-ca:1', 'chartered-accountancy-ca', '{"COMMERCE","ARTS"}', '{}',
 false, false, NULL,
 'Passed or appearing in 12th from a recognized board; direct entry exemptions exist for graduates', 'Passed or appearing in 12th from a recognized board; direct entry exemptions exist for graduates', '{"https://www.careers360.com/commerce/articles/ca-foundation-eligibility-criteria","https://www.pw.live/ca/exams/ca-eligibility"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:company-secretary-cs:1', 'company-secretary-cs', '{"COMMERCE","ARTS"}', '{}',
 false, false, NULL,
 'Passed or appearing in 10+2 (Commerce, Arts, or Science; Fine Arts excluded from CSEET)', 'Passed or appearing in 10+2 (Commerce, Arts, or Science; Fine Arts excluded from CSEET)', '{"https://www.careers360.com/commerce/articles/cseet-eligibility-criteria","https://galgotiasonline.edu.in/blog/cseet-company-secretary-entrance-exam/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:cost-management-accountancy-cma:1', 'cost-management-accountancy-cma', '{"COMMERCE","ARTS"}', '{}',
 false, false, NULL,
 'Passed 10+2 or equivalent from a recognized board; provisional admission rules apply', 'Passed 10+2 or equivalent from a recognized board; provisional admission rules apply', '{"https://icmai.in/ClntStudents/CourseEligibility","https://icmai.in/ClntStudents/Student_Admission"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:bba-bms-management:1', 'bba-bms-management', '{"COMMERCE","ARTS"}', '{}',
 false, false, NULL,
 '12th pass from a recognized board; subject and percentage cutoffs vary by institute', '12th pass from a recognized board; subject and percentage cutoffs vary by institute', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:integrated-programme-management-ipm:1', 'integrated-programme-management-ipm', '{"COMMERCE","ARTS"}', '{}',
 false, false, NULL,
 '10th and 12th pass with institute-specific minimum marks and age limits; no stream restriction', '10th and 12th pass with institute-specific minimum marks and age limits; no stream restriction', '{"https://iimidr.ac.in/wp-content/uploads/2026/01/AdmissionProcedure_IPM-2026-31_-Domestic-Applicants.pdf","https://www.iimrohtak.ac.in/ipm-admission.php"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:economics-ug:1', 'economics-ug', '{"COMMERCE","ARTS"}', '{}',
 NULL, false, NULL,
 'Mathematics is required by select Honours/B.Sc Economics programs; check university-specific criteria.', '12th pass from a recognized board; Mathematics is required by select Honours/B.Sc Economics programs', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:banking-finance-insurance:1', 'banking-finance-insurance', '{"COMMERCE"}', '{}',
 false, false, NULL,
 '12th with Commerce or equivalent; no standalone national entrance exam separate from university admissions', '12th with Commerce or equivalent; no standalone national entrance exam separate from university admissions', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:global-finance-certifications:1', 'global-finance-certifications', '{"COMMERCE"}', '{"English","Mathematics/Accounts"}',
 NULL, false, NULL,
 'Direct entry after 12th requires five subjects including English and Maths/Accounts (65% in two, 50%+ in others); FIA fallback exists.', 'Direct entry after 12th requires five subjects including English and Maths/Accounts (65% in two, 50%+ in others); FIA fallback exists', '{"https://www.learningt.com/blog/acca-after-12th/","https://fintram.com/acca-after-12th-commerce/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:ba-general-honours-humanities:1', 'ba-general-honours-humanities', '{"ARTS"}', '{}',
 false, false, NULL,
 '12th pass from a recognized board; university cutoffs vary by discipline', '12th pass from a recognized board; university cutoffs vary by discipline', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:journalism-mass-communication:1', 'journalism-mass-communication', '{"ARTS","COMMERCE"}', '{}',
 false, false, NULL,
 '12th pass from any stream (Arts/Commerce eligible) from a recognized board', '12th pass from any stream (Arts/Commerce eligible) from a recognized board', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:public-policy-international-relations:1', 'public-policy-international-relations', '{"ARTS","COMMERCE"}', '{}',
 false, false, NULL,
 '12th pass from a recognized board; university-specific entrance or merit rules apply', '12th pass from a recognized board; university-specific entrance or merit rules apply', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:social-work-bsw:1', 'social-work-bsw', '{"ARTS"}', '{}',
 false, false, NULL,
 '12th pass from a recognized board; interview/aptitude checks may apply at select institutes', '12th pass from a recognized board; interview/aptitude checks may apply at select institutes', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:languages-linguistics-translation:1', 'languages-linguistics-translation', '{"ARTS"}', '{}',
 false, false, NULL,
 '12th pass from a recognized board; language proficiency tests may apply', '12th pass from a recognized board; language proficiency tests may apply', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:fine-performing-arts-bfa-bpa:1', 'fine-performing-arts-bfa-bpa', '{"ARTS"}', '{}',
 false, false, NULL,
 '12th pass from a recognized board plus portfolio review or practical audition', '12th pass from a recognized board plus portfolio review or practical audition', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:integrated-teacher-education-itep:1', 'integrated-teacher-education-itep', '{"ARTS","COMMERCE"}', '{}',
 false, false, NULL,
 '12th pass from a recognized board under NCTE-recognized ITEP admission rules', '12th pass from a recognized board under NCTE-recognized ITEP admission rules', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:hospitality-tourism-management:1', 'hospitality-tourism-management', '{"COMMERCE","ARTS"}', '{"English"}',
 false, false, NULL,
 '12th pass from a recognized board with English as a subject.', '12th pass from a recognized board with English as a subject', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:digital-marketing-brand-strategy:1', 'digital-marketing-brand-strategy', '{"COMMERCE","ARTS"}', '{}',
 false, false, NULL,
 '12th pass from a recognized board; offered via BBA/B.Com/BA marketing tracks', '12th pass from a recognized board; offered via BBA/B.Com/BA marketing tracks', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:library-information-science:1', 'library-information-science', '{"ARTS","COMMERCE"}', '{}',
 false, false, NULL,
 'Recognized qualifying qualification per university rules (commonly bachelor''s or integrated UG/PG tracks).', 'Recognized qualifying qualification per university rules (commonly bachelor''s or integrated UG/PG tracks)', '{"https://cuet.nta.nic.in/"}',
 'class_12_or_ug', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

insert into public.eligibility_rules
(id, study_path_id, accepted_streams, required_subjects, requires_maths, requires_bio, min_percentage,
 additional_notes, source_eligibility_text, source_links, entry_stage, verification_status, confidence,
 route_label, is_active, is_published)
values
('eligibility:archaeology-museology-heritage:1', 'archaeology-museology-heritage', '{"ARTS"}', '{}',
 false, false, NULL,
 '12th pass from a recognized board; specialization typically deepens at PG level', '12th pass from a recognized board; specialization typically deepens at PG level', '{"https://cuet.nta.nic.in/"}',
 'class_12', 'needs_review', 0.7, NULL, true, false)
on conflict (id) do nothing;

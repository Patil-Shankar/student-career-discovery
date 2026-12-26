-- Standardize study_paths.source_links to complete https:// URLs across all 24 paths.
-- Replaces plain-text references:
--   'AISHE directory' -> 'https://aishe.gov.in/'
--   'AICTE'           -> 'https://www.aicte-india.org/'
-- Prefixes all 25 bare domains with 'https://'.
-- Idempotent and safe to re-run in the Supabase SQL Editor.

update public.study_paths
set source_links = array['https://actuariesindia.org']
where id = 'actuarial-science';

update public.study_paths
set source_links = array['https://icar.org.in']
where id = 'agriculture-bsc';

update public.study_paths
set source_links = array['https://aishe.gov.in/']
where id = 'allied-health-sciences';

update public.study_paths
set source_links = array['https://coa.gov.in', 'https://jeemain.nta.nic.in']
where id = 'architecture-barch';

update public.study_paths
set source_links = array['https://dgca.gov.in']
where id = 'aviation-pilot-training';

update public.study_paths
set source_links = array['https://ayush.gov.in']
where id = 'ayush-bams-bhms-bums';

update public.study_paths
set source_links = array['https://cuet.nta.nic.in']
where id = 'biotech-life-sciences-umbrella';

update public.study_paths
set source_links = array['https://isical.ac.in', 'https://cmi.ac.in']
where id = 'data-science-statistics-bstat';

update public.study_paths
set source_links = array['https://upsc.gov.in']
where id = 'defence-nda';

update public.study_paths
set source_links = array['https://neet.nta.nic.in']
where id = 'dentistry-bds';

update public.study_paths
set source_links = array['https://uceed.iitb.ac.in', 'https://admissions.nid.edu']
where id = 'design-bdes';

update public.study_paths
set source_links = array['https://jeemain.nta.nic.in', 'https://aishe.gov.in/']
where id = 'engineering-btech';

update public.study_paths
set source_links = array['https://nift.ac.in']
where id = 'fashion-technology-bftech';

update public.study_paths
set source_links = array['https://nfsu.ac.in']
where id = 'forensic-science-bsc';

update public.study_paths
set source_links = array['https://consortiumofnlus.ac.in']
where id = 'integrated-law-llb';

update public.study_paths
set source_links = array['https://dgt.gov.in']
where id = 'iti-bvoc-route';

update public.study_paths
set source_links = array['https://neet.nta.nic.in']
where id = 'medicine-mbbs';

update public.study_paths
set source_links = array['https://imu.edu.in']
where id = 'merchant-navy-marine';

update public.study_paths
set source_links = array['https://indiannursingcouncil.org']
where id = 'nursing-bsc';

update public.study_paths
set source_links = array['https://pci.nic.in']
where id = 'pharmacy-bpharm';

update public.study_paths
set source_links = array['https://www.aicte-india.org/']
where id = 'polytechnic-diploma';

update public.study_paths
set source_links = array['https://cuet.nta.nic.in']
where id = 'psychology-bsc-ba';

update public.study_paths
set source_links = array['https://cuet.nta.nic.in', 'https://aishe.gov.in/']
where id = 'pure-sciences-bsc';

update public.study_paths
set source_links = array['https://dahd.nic.in']
where id = 'veterinary-science-bvsc';

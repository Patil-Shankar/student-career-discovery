-- Batch 1: Append 18 approved "Modern & emerging interests" tags to matching study_paths.
-- Safe & idempotent: preserves existing tag order and removes duplicates if re-run.
-- Review and run manually in the Supabase SQL Editor.

-- actuarial-science
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['finance & investing']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'actuarial-science';

-- agriculture-bsc
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['environmental sustainability', 'entrepreneurship', 'animals & wildlife', 'food, farming & nature']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'agriculture-bsc';

-- allied-health-sciences
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['sports & fitness science']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'allied-health-sciences';

-- architecture-barch
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['environmental sustainability', 'product design & drawing']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'architecture-barch';

-- aviation-pilot-training
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['space & astronomy']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'aviation-pilot-training';

-- ayush-bams-bhms-bums
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['mental health & well-being', 'medicine & surgery']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'ayush-bams-bhms-bums';

-- biotech-life-sciences-umbrella
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['environmental sustainability', 'animals & wildlife', 'food, farming & nature']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'biotech-life-sciences-umbrella';

-- data-science-statistics-bstat
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['coding & programming', 'AI & machine learning', 'finance & investing']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'data-science-statistics-bstat';

-- defence-nda
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['public speaking & debate']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'defence-nda';

-- dentistry-bds
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['medicine & surgery']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'dentistry-bds';

-- design-bdes
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['gaming & interactive media', 'product design & drawing', 'writing & storytelling', 'entrepreneurship']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'design-bdes';

-- engineering-btech
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['coding & programming', 'AI & machine learning', 'robotics & electronics', 'cybersecurity', 'space & astronomy', 'gaming & interactive media', 'entrepreneurship']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'engineering-btech';

-- fashion-technology-bftech
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['product design & drawing', 'entrepreneurship']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'fashion-technology-bftech';

-- forensic-science-bsc
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['cybersecurity', 'crime & mystery solving']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'forensic-science-bsc';

-- integrated-law-llb
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['public speaking & debate', 'writing & storytelling', 'crime & mystery solving']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'integrated-law-llb';

-- iti-bvoc-route
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['robotics & electronics', 'entrepreneurship']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'iti-bvoc-route';

-- medicine-mbbs
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['mental health & well-being', 'medicine & surgery']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'medicine-mbbs';

-- nursing-bsc
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['mental health & well-being']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'nursing-bsc';

-- polytechnic-diploma
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['coding & programming', 'robotics & electronics']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'polytechnic-diploma';

-- psychology-bsc-ba
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['public speaking & debate', 'writing & storytelling', 'sports & fitness science', 'mental health & well-being']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'psychology-bsc-ba';

-- pure-sciences-bsc
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['coding & programming', 'AI & machine learning', 'space & astronomy', 'environmental sustainability']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'pure-sciences-bsc';

-- veterinary-science-bvsc
update public.study_paths
set interest_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(interest_tags || array['animals & wildlife', 'medicine & surgery', 'food, farming & nature']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id = 'veterinary-science-bvsc';

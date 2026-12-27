-- Normalize the 22 Title-Case duplicate interest_tags on Commerce/Arts paths to lowercase.
-- Intentionally leaves uppercase tags like 'UX', 'AI & machine learning', 'fast ROI',
-- and 'patent/IP law' completely untouched.
-- Idempotent: safe to run multiple times; preserves tag order and avoids duplicates.
-- Review and run manually in the Supabase SQL Editor.

update public.study_paths
set interest_tags = (
  select array_agg(norm_tag order by first_ord)
  from (
    select
      case tag
        when 'Argumentation' then 'argumentation'
        when 'Counseling' then 'counseling'
        when 'Drafting' then 'drafting'
        when 'Evidence' then 'evidence'
        when 'Field work' then 'field work'
        when 'Forecasting' then 'forecasting'
        when 'Insurance' then 'insurance'
        when 'Leadership' then 'leadership'
        when 'Math rigor' then 'math rigor'
        when 'Math-heavy' then 'math-heavy'
        when 'Policy' then 'policy'
        when 'Practice' then 'practice'
        when 'Problem solving' then 'problem solving'
        when 'Regulation' then 'regulation'
        when 'Research' then 'research'
        when 'Risk math' then 'risk math'
        when 'Service' then 'service'
        when 'Statistics' then 'statistics'
        when 'Systems' then 'systems'
        when 'Theory' then 'theory'
        when 'Travel' then 'travel'
        when 'Visual thinking' then 'visual thinking'
        else tag
      end as norm_tag,
      min(ord) as first_ord
    from unnest(interest_tags) with ordinality as u(tag, ord)
    group by 1
  ) dedup
)
where interest_tags && array[
  'Argumentation',
  'Counseling',
  'Drafting',
  'Evidence',
  'Field work',
  'Forecasting',
  'Insurance',
  'Leadership',
  'Math rigor',
  'Math-heavy',
  'Policy',
  'Practice',
  'Problem solving',
  'Regulation',
  'Research',
  'Risk math',
  'Service',
  'Statistics',
  'Systems',
  'Theory',
  'Travel',
  'Visual thinking'
];

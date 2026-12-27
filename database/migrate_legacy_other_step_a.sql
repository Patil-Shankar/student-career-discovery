-- ============================================================================
-- STEP A — Migrate the 7 legacy paths from stage:class-11-12-other to the real
-- stage:class-11-12-commerce and stage:class-11-12-arts nodes.
--
-- SAFE TO RUN FIRST: Does NOT delete any old edges or nodes.
-- Verify all 7 paths in the browser after running this, THEN run Step B.
-- Idempotent (uses WHERE NOT EXISTS and deduplicated array merges).
-- ============================================================================

-- 1. Insert 13 new eligible_for edges by copying metadata directly from each
--    path's existing stage:class-11-12-other -> course:* edge.
with mappings (source_path_id, new_source_node_id) as (
  values
    ('actuarial-science',         'stage:class-11-12-commerce'),
    ('psychology-bsc-ba',         'stage:class-11-12-commerce'),
    ('psychology-bsc-ba',         'stage:class-11-12-arts'),
    ('defence-nda',               'stage:class-11-12-commerce'),
    ('defence-nda',               'stage:class-11-12-arts'),
    ('design-bdes',               'stage:class-11-12-commerce'),
    ('design-bdes',               'stage:class-11-12-arts'),
    ('fashion-technology-bftech', 'stage:class-11-12-commerce'),
    ('fashion-technology-bftech', 'stage:class-11-12-arts'),
    ('integrated-law-llb',        'stage:class-11-12-commerce'),
    ('integrated-law-llb',        'stage:class-11-12-arts'),
    ('iti-bvoc-route',            'stage:class-11-12-commerce'),
    ('iti-bvoc-route',            'stage:class-11-12-arts')
)
insert into public.pathway_edges (
  id,
  source_node_id,
  target_node_id,
  relationship_type,
  display_label,
  source_path_id,
  conditions,
  confidence,
  verification_status,
  source_basis,
  is_published
)
select
  'edge:' || substr(md5(m.new_source_node_id || '|' || e.target_node_id || '|eligible_for|' || e.source_path_id), 1, 20),
  m.new_source_node_id,
  e.target_node_id,
  e.relationship_type,
  e.display_label,
  e.source_path_id,
  e.conditions,
  e.confidence,
  e.verification_status,
  e.source_basis,
  true
from mappings m
join public.pathway_edges e
  on e.source_path_id = m.source_path_id
 and e.source_node_id = 'stage:class-11-12-other'
 and e.relationship_type = 'eligible_for'
where not exists (
  select 1
  from public.pathway_edges existing
  where existing.source_node_id = m.new_source_node_id
    and existing.target_node_id = e.target_node_id
    and existing.relationship_type = 'eligible_for'
    and existing.source_path_id = e.source_path_id
);

-- 2. Insert 24 matching shared admission_exam_option edges (source_path_id IS NULL)
--    so Commerce and Arts branches display the exact same entrance exams as before.
with exam_mappings (new_source_node_id, target_node_id) as (
  values
    -- actuarial-science (commerce only)
    ('stage:class-11-12-commerce', 'exam:entry:acet-iai'),
    ('stage:class-11-12-commerce', 'exam:entry:ifoa-papers'),
    -- psychology-bsc-ba (cuet-ug handled in step 2b below since it already exists)
    ('stage:class-11-12-commerce', 'exam:entry:christ-university-tests'),
    ('stage:class-11-12-arts',     'exam:entry:christ-university-tests'),
    -- defence-nda
    ('stage:class-11-12-commerce', 'exam:entry:upsc-nda-and-na'),
    ('stage:class-11-12-arts',     'exam:entry:upsc-nda-and-na'),
    -- design-bdes
    ('stage:class-11-12-commerce', 'exam:entry:mitid-institute-tests'),
    ('stage:class-11-12-arts',     'exam:entry:mitid-institute-tests'),
    ('stage:class-11-12-commerce', 'exam:entry:nid-dat'),
    ('stage:class-11-12-arts',     'exam:entry:nid-dat'),
    ('stage:class-11-12-commerce', 'exam:entry:uceed'),
    ('stage:class-11-12-arts',     'exam:entry:uceed'),
    -- fashion-technology-bftech
    ('stage:class-11-12-commerce', 'exam:entry:nift-entrance-exam'),
    ('stage:class-11-12-arts',     'exam:entry:nift-entrance-exam'),
    -- integrated-law-llb
    ('stage:class-11-12-commerce', 'exam:entry:ailet'),
    ('stage:class-11-12-arts',     'exam:entry:ailet'),
    ('stage:class-11-12-commerce', 'exam:entry:clat'),
    ('stage:class-11-12-arts',     'exam:entry:clat'),
    ('stage:class-11-12-commerce', 'exam:entry:slat-mht-cet-law'),
    ('stage:class-11-12-arts',     'exam:entry:slat-mht-cet-law'),
    -- iti-bvoc-route
    ('stage:class-11-12-commerce', 'exam:entry:ncvt-state-iti'),
    ('stage:class-11-12-arts',     'exam:entry:ncvt-state-iti'),
    ('stage:class-11-12-commerce', 'exam:entry:university-nsqf-entry'),
    ('stage:class-11-12-arts',     'exam:entry:university-nsqf-entry')
)
insert into public.pathway_edges (
  id,
  source_node_id,
  target_node_id,
  relationship_type,
  display_label,
  source_path_id,
  conditions,
  confidence,
  verification_status,
  source_basis,
  is_published
)
select
  'edge:' || substr(md5(em.new_source_node_id || '|' || em.target_node_id || '|admission_exam_option|NULL'), 1, 20),
  em.new_source_node_id,
  em.target_node_id,
  e.relationship_type,
  e.display_label,
  null,
  e.conditions,
  e.confidence,
  e.verification_status,
  e.source_basis,
  true
from exam_mappings em
join public.pathway_edges e
  on e.source_node_id = 'stage:class-11-12-other'
 and e.target_node_id = em.target_node_id
 and e.relationship_type = 'admission_exam_option'
 and e.source_path_id is null
where not exists (
  select 1
  from public.pathway_edges existing
  where existing.source_node_id = em.new_source_node_id
    and existing.target_node_id = em.target_node_id
    and existing.relationship_type = 'admission_exam_option'
    and existing.source_path_id is null
);

-- 2b. Append 'psychology-bsc-ba' to conditions.source_path_ids and
--     conditions.listed_for_courses on existing Commerce/Arts CUET-UG edges.
update public.pathway_edges
set conditions = jsonb_set(
  jsonb_set(
    coalesce(conditions, '{}'::jsonb),
    '{source_path_ids}',
    (
      select jsonb_agg(distinct val order by val)
      from jsonb_array_elements_text(
        coalesce(conditions->'source_path_ids', '[]'::jsonb) || '["psychology-bsc-ba"]'::jsonb
      ) as val
    ),
    true
  ),
  '{listed_for_courses}',
  (
    select jsonb_agg(distinct val order by val)
    from jsonb_array_elements_text(
      coalesce(conditions->'listed_for_courses', '[]'::jsonb) || '["psychology-bsc-ba"]'::jsonb
    ) as val
  ),
  true
)
where source_node_id in ('stage:class-11-12-commerce', 'stage:class-11-12-arts')
  and target_node_id = 'exam:entry:cuet-ug'
  and relationship_type = 'admission_exam_option'
  and source_path_id is null;

-- 3. Update study_paths.stream_tags for the 5 paths whose accepted_streams is ['ANY']
--    (actuarial-science and psychology-bsc-ba already include COMMERCE / ARTS).
update public.study_paths
set stream_tags = (
  select array_agg(tag order by first_ord)
  from (
    select tag, min(ord) as first_ord
    from unnest(stream_tags || array['COMMERCE', 'ARTS']) with ordinality as u(tag, ord)
    group by tag
  ) dedup
)
where id in (
  'defence-nda',
  'design-bdes',
  'fashion-technology-bftech',
  'integrated-law-llb',
  'iti-bvoc-route'
);

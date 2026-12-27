-- ============================================================================
-- STEP B — Retire stage:class-11-12-other and stream:other.
--
-- WARNING: RUN THIS ONLY *AFTER* STEP A (migrate_legacy_other_step_a.sql)
-- HAS BEEN EXECUTED AND VERIFIED WORKING IN THE BROWSER FOR ALL 7 PATHS:
--   actuarial-science, psychology-bsc-ba, defence-nda, design-bdes,
--   fashion-technology-bftech, integrated-law-llb, iti-bvoc-route
--
-- Everything is wrapped in a transaction so you can inspect the row counts
-- before committing (or replace `commit;` with `rollback;` for a dry run).
-- ============================================================================

begin;

-- 1. Remove all edges referencing stage:class-11-12-other
--    (expected: 7 eligible_for + 15 admission_exam_option + 1 progression = 23 rows)
delete from public.pathway_edges
where source_node_id = 'stage:class-11-12-other'
   or target_node_id = 'stage:class-11-12-other';

-- 2. Remove remaining edges referencing stream:other
--    (expected: 1 alternative_route from decision:choose-stream)
delete from public.pathway_edges
where source_node_id = 'stream:other'
   or target_node_id = 'stream:other';

-- 3. Remove the retired placeholder nodes themselves
--    (expected: 2 rows)
delete from public.pathway_nodes
where id in ('stage:class-11-12-other', 'stream:other');

-- Verify zero leftovers before committing:
select id, source_node_id, target_node_id, relationship_type
from public.pathway_edges
where source_node_id in ('stage:class-11-12-other', 'stream:other')
   or target_node_id in ('stage:class-11-12-other', 'stream:other');

commit;

-- Supabase PostgreSQL schema for the Study & Career Pathway application (dataset v2).
-- Run once in a development Supabase project. Data is seeded separately.
create extension if not exists pgcrypto;

create table if not exists public.study_paths (
  id text primary key,
  name text not null,
  category text,
  original_stream text,
  stream_tags text[] not null default '{}',
  entrance_exams text[] not null default '{}',
  eligibility text,
  degree text,
  duration text,
  example_colleges text[] not null default '{}',
  next_steps text[] not null default '{}',
  earning_estimate text,
  interest_tags text[] not null default '{}',
  source_links text[] not null default '{}',
  collected_date date,
  verification_status text not null default 'needs_review'
    check (verification_status in ('needs_review','verified','rejected','inferred')),
  original_source_record jsonb not null default '{}'::jsonb,
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.pathway_nodes (
  id text primary key,
  label text not null,
  node_type text not null check (node_type in (
    'milestone','decision','stream','course','qualification','specialization',
    'career','exam','professional_route','unclassified'
  )),
  description text,
  study_path_id text references public.study_paths(id) on delete set null,
  category text,
  metadata jsonb not null default '{}'::jsonb,
  source_path_id text references public.study_paths(id) on delete set null,
  verification_status text not null default 'needs_review'
    check (verification_status in ('needs_review','source_supported','verified','inferred','unclassified','rejected')),
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  constraint pathway_nodes_one_course_node_per_path unique (study_path_id)
);

create table if not exists public.pathway_edges (
  id text primary key,
  source_node_id text not null references public.pathway_nodes(id) on delete cascade,
  target_node_id text not null references public.pathway_nodes(id) on delete cascade,
  relationship_type text not null check (relationship_type in (
    'progression','alternative_route','eligible_for','admission_exam_option',
    'listed_entrance_route','tagged_for_stream','qualification','further_study',
    'specialization','career_outcome','professional_route','unclassified_next_step'
  )),
  display_label text,
  source_path_id text references public.study_paths(id) on delete set null,
  conditions jsonb not null default '{}'::jsonb,
  confidence numeric(4,3) check (confidence >= 0 and confidence <= 1),
  verification_status text not null default 'needs_review'
    check (verification_status in ('needs_review','source_supported','verified','inferred','unclassified','rejected')),
  source_basis text,
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  constraint pathway_edges_no_self_loop check (source_node_id <> target_node_id),
  constraint pathway_edges_unique_relation unique (source_node_id,target_node_id,relationship_type,source_path_id)
);

create table if not exists public.eligibility_rules (
  id text primary key,
  study_path_id text not null references public.study_paths(id) on delete cascade,
  accepted_streams text[] not null default '{}',
  required_subjects text[] not null default '{}',
  requires_maths boolean,
  requires_bio boolean,
  min_percentage numeric check (min_percentage >= 0 and min_percentage <= 100),
  additional_notes text,
  source_eligibility_text text,
  source_links text[] not null default '{}',
  entry_stage text not null default 'class_12',
  verification_status text not null default 'needs_review'
    check (verification_status in ('needs_review','verified','rejected','inferred')),
  confidence numeric(4,3) check (confidence >= 0 and confidence <= 1),
  route_label text,
  is_active boolean not null default true,
  is_published boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.student_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  current_stage text,
  stream text,
  subjects text[] not null default '{}',
  interest_tags text[] not null default '{}',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_study_paths_stream_tags on public.study_paths using gin(stream_tags);
create index if not exists idx_study_paths_interest_tags on public.study_paths using gin(interest_tags);
create index if not exists idx_nodes_study_path_id on public.pathway_nodes(study_path_id);
create index if not exists idx_nodes_node_type on public.pathway_nodes(node_type);
create index if not exists idx_edges_source on public.pathway_edges(source_node_id);
create index if not exists idx_edges_target on public.pathway_edges(target_node_id);
create index if not exists idx_edges_source_path on public.pathway_edges(source_path_id);
create index if not exists idx_eligibility_study_path on public.eligibility_rules(study_path_id);
create index if not exists idx_eligibility_streams on public.eligibility_rules using gin(accepted_streams);

alter table public.study_paths enable row level security;
alter table public.pathway_nodes enable row level security;
alter table public.pathway_edges enable row level security;
alter table public.eligibility_rules enable row level security;
alter table public.student_profiles enable row level security;

grant select on public.study_paths, public.pathway_nodes, public.pathway_edges, public.eligibility_rules to anon, authenticated;
drop policy if exists "Public can read published study paths" on public.study_paths;
drop policy if exists "Public can read published pathway nodes" on public.pathway_nodes;
drop policy if exists "Public can read published pathway edges" on public.pathway_edges;
drop policy if exists "Public can read published eligibility rules" on public.eligibility_rules;
create policy "Public can read published study paths" on public.study_paths for select to anon, authenticated using (is_published = true);
create policy "Public can read published pathway nodes" on public.pathway_nodes for select to anon, authenticated using (is_published = true);
create policy "Public can read published pathway edges" on public.pathway_edges for select to anon, authenticated using (is_published = true);
create policy "Public can read published eligibility rules" on public.eligibility_rules for select to anon, authenticated using (is_published = true);

grant select, insert, update, delete on public.student_profiles to authenticated;
drop policy if exists "Students read own profile" on public.student_profiles;
drop policy if exists "Students insert own profile" on public.student_profiles;
drop policy if exists "Students update own profile" on public.student_profiles;
drop policy if exists "Students delete own profile" on public.student_profiles;
create policy "Students read own profile" on public.student_profiles for select to authenticated using (auth.uid() = user_id);
create policy "Students insert own profile" on public.student_profiles for insert to authenticated with check (auth.uid() = user_id);
create policy "Students update own profile" on public.student_profiles for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Students delete own profile" on public.student_profiles for delete to authenticated using (auth.uid() = user_id);

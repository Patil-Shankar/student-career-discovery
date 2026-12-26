# Architecture Overview

Student Career Discovery is a Vite + React web app that reads live science-stream (PCM/PCB) career pathway data directly from Supabase (read-only anon key, no custom backend server). Students start with an interest-first quiz, see ranked matches showing which stream each path requires, and explore any path as an interactive branching graph.

## Quick Reference

- **Matching / ranking logic:** [`lib/pathData.js`](lib/pathData.js) — function `matchPaths(streamTags, interestTags)`. It fetches matching `study_paths` rows from Supabase, computes each tag's frequency across the result set, scores overlaps with `1 / frequency` (so rare, specific tags outweigh broad ones like `research`), and returns the top 5 sorted by `matchScore`.
- **Database schema:** [`database/supabase_schema.sql`](database/supabase_schema.sql) — defines the tables, constraints, indexes, and read-only Row Level Security (RLS) policies for `study_paths`, `pathway_nodes`, `pathway_edges`, `eligibility_rules`, and the unused `student_profiles` table.
- **Quiz flow state:** [`src/App.jsx`](src/App.jsx) owns the app-wide flow state (`view`: `'quiz' | 'results' | 'tree'`, `interestTags`, `streamFilter`, `matches`, loading/error state, and `selectedPathId`), while [`src/components/InterestQuiz.jsx`](src/components/InterestQuiz.jsx) holds only the in-progress chip selections before the student submits.

## Major Files

### Data Layer (`lib/`)

- **`lib/supabase.js`** — Initializes and exports the shared Supabase browser client using `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`. It fails fast with a clear error message if either environment variable is missing.
- **`lib/pathData.js`** — Holds the three data-access functions used by the UI: `getAllPaths()`, `getPathGraph(pathId)`, and `matchPaths(streamTags, interestTags)`. `getPathGraph` pulls path-specific edges, shared scaffold edges (`source_path_id IS NULL`), all connected nodes, and the matching `study_paths` row; `matchPaths` performs frequency-weighted (`1 / frequency`) interest ranking and returns the top 5 matches.

### UI Components (`src/components/`)

- **`src/components/InterestQuiz.jsx`** — Renders the landing, interest-first intake screen with all 69 live interest tags grouped into 6 scannable categories and optional info tooltips on 23 specialized terms. Students can select any number of tags (with soft guidance to pick 3–6) and submit directly without pre-committing to PCM or PCB.
- **`src/components/MatchResults.jsx`** — Displays the ranked top 5 matching paths with each card's stream requirement badge (`Requires: PCM`, `Requires: PCB`, or `Open to PCM or PCB`), earning estimate, duration, and exact overlapping tag highlights. Includes an optional `Both (All paths)` / `PCM` / `PCB` filter bar that re-queries `matchPaths` for fresh top-5 results per stream.
- **`src/components/PathTree.jsx`** — Renders the interactive `@xyflow/react` pathway graph for a single study path, starting at `Class 10` and expanding step by step with a sibling-accordion model (inactive siblings collapse to compact cards while keeping their downstream state). Includes clickable breadcrumbs, Vertical/Horizontal layout toggle, stage guides, a one-time dismissible hint banner, and a slide-over detail drawer displaying node details, exam scope, display-layer template cleanup, and glossary expansions.
- **`src/components/PathCombobox.jsx`** — Provides the secondary `"Browse all paths"` searchable combobox tucked into the Path Explorer view. It lists all 24 paths alphabetically with full untruncated names, category subtitles, `PCM`/`PCB` pills, live text filtering, and keyboard navigation (`↑`/`↓`, `Enter`, `Esc`).

### Static Quiz & Lookup Data (`src/data/`)

- **`src/data/quizTags.js`** — Stores the 69 exact live `interest_tags` grouped into 6 UI categories, the `RESULTS_STREAM_FILTERS` (`both`, `pcm`, `pcb`) mapping, and display-only tooltip definitions (`INTEREST_TAG_TOOLTIPS`) for 23 specialized terms. Keeping tag strings verbatim guarantees exact matching against Supabase.

### Database Assets (`database/`)

- **`database/supabase_schema.sql`** — Defines the PostgreSQL schema in Supabase: `study_paths`, `pathway_nodes`, `pathway_edges`, `eligibility_rules`, and unused `student_profiles`. It also creates GIN/B-tree indexes and read-only RLS policies granting `SELECT` on published rows to `anon` and `authenticated`.
- **`database/supabase_seed_trimmed.sql`** — Contains the original idempotent seed `INSERT` statements for the 24 agreed science-stream paths, 176 pathway nodes, 417 pathway edges, and 25 eligibility rules. Treat it as a historical baseline snapshot; subsequent data refinements (such as merged/enriched tags and `PCM`/`PCB` stream tags) were applied directly in the live Supabase dashboard.

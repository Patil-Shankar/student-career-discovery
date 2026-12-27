import { supabase } from './supabase.js';

/**
 * Queries `study_paths` and returns the distinct, sorted list of stream tag
 * values currently present in the database (e.g. `['ARTS', 'COMMERCE', 'PCB', 'PCM']`).
 * Adding a new stream purely in Supabase requires zero UI code changes.
 *
 * Inputs: none.
 * Output: Promise resolving to `string[]`.
 */
export async function getAvailableStreams() {
  const { data, error } = await supabase
    .from('study_paths')
    .select('stream_tags');

  if (error) {
    throw error;
  }

  const streamSet = new Set();
  for (const row of data ?? []) {
    if (!Array.isArray(row?.stream_tags)) continue;
    for (const tag of row.stream_tags) {
      if (typeof tag === 'string' && tag.trim()) {
        streamSet.add(tag.trim());
      }
    }
  }

  return Array.from(streamSet).sort((a, b) => a.localeCompare(b));
}

/**
 * Fetches all rows from `study_paths`.
 *
 * Inputs: none.
 * Output: Promise resolving to an array of plain `study_paths` row objects.
 */
export async function getAllPaths() {
  const { data, error } = await supabase.from('study_paths').select('*');

  if (error) {
    throw error;
  }

  return data ?? [];
}

/**
 * Fetches all `pathway_nodes`, `pathway_edges`, and the `study_paths` row
 * connected to a study path.
 * Includes:
 *   - path-specific edges with `source_path_id = pathId`
 *   - shared scaffold edges (`source_path_id IS NULL`) connecting into the path:
 *       - `stage:class-10 -> decision:choose-stream -> stream:* -> stage:class-11-12-*`
 *       - `stage:class-11-12-*` (and `stage:class-10`) `-> exam:entry:*` (`admission_exam_option`)
 *   - all nodes linked via `study_path_id` / `source_path_id` or referenced by those edges.
 *   - the matching `study_paths` row as `path` (or `null` if not found).
 *
 * Inputs:
 *   - pathId (string): a `study_paths.id` value.
 * Output: Promise resolving to `{ nodes: Object[], edges: Object[], path: Object|null }`.
 */
export async function getPathGraph(pathId) {
  if (!pathId) {
    return { nodes: [], edges: [], path: null };
  }

  const [pathRowRes, pathEdgesRes, sharedEdgesRes, studyNodesRes, sourceNodesRes] =
    await Promise.all([
      supabase.from('study_paths').select('*').eq('id', pathId).maybeSingle(),
      supabase.from('pathway_edges').select('*').eq('source_path_id', pathId),
      supabase.from('pathway_edges').select('*').is('source_path_id', null),
      supabase.from('pathway_nodes').select('*').eq('study_path_id', pathId),
      supabase.from('pathway_nodes').select('*').eq('source_path_id', pathId),
    ]);

  if (pathRowRes.error) throw pathRowRes.error;
  if (pathEdgesRes.error) throw pathEdgesRes.error;
  if (sharedEdgesRes.error) throw sharedEdgesRes.error;
  if (studyNodesRes.error) throw studyNodesRes.error;
  if (sourceNodesRes.error) throw sourceNodesRes.error;

  const edgeMap = new Map();
  const nodeMap = new Map();
  const nodeIdSet = new Set();

  for (const node of [...(studyNodesRes.data ?? []), ...(sourceNodesRes.data ?? [])]) {
    nodeMap.set(node.id, node);
    nodeIdSet.add(node.id);
  }

  for (const edge of pathEdgesRes.data ?? []) {
    edgeMap.set(edge.id, edge);
    nodeIdSet.add(edge.source_node_id);
    nodeIdSet.add(edge.target_node_id);
  }

  const sharedEdges = sharedEdgesRes.data ?? [];

  // 1. Include shared stage -> exam admission_exam_option edges for this path
  for (const edge of sharedEdges) {
    if (edge.relationship_type !== 'admission_exam_option') continue;

    const sourceMatches = nodeIdSet.has(edge.source_node_id);
    const targetMatches = nodeIdSet.has(edge.target_node_id);
    const pathIds = edge?.conditions?.source_path_ids;
    const pathAllowed = !Array.isArray(pathIds) || pathIds.includes(pathId);

    if (sourceMatches && targetMatches && pathAllowed) {
      edgeMap.set(edge.id, edge);
    }
  }

  // 2. Walk backwards along the shared scaffold chain (stage:class-10 -> decision -> stream -> stage:class-11-12-*)
  const chainEdges = sharedEdges.filter(
    (edge) => edge.relationship_type !== 'admission_exam_option'
  );
  let added = true;
  while (added) {
    added = false;
    for (const edge of chainEdges) {
      if (edgeMap.has(edge.id)) continue;
      if (nodeIdSet.has(edge.target_node_id)) {
        edgeMap.set(edge.id, edge);
        nodeIdSet.add(edge.source_node_id);
        added = true;
      }
    }
  }

  // Fetch any referenced nodes not already loaded
  const missingNodeIds = Array.from(nodeIdSet).filter((id) => !nodeMap.has(id));
  if (missingNodeIds.length > 0) {
    const { data: missingNodes, error: missingNodesError } = await supabase
      .from('pathway_nodes')
      .select('*')
      .in('id', missingNodeIds);

    if (missingNodesError) throw missingNodesError;

    for (const node of missingNodes ?? []) {
      nodeMap.set(node.id, node);
    }
  }

  return {
    nodes: Array.from(nodeMap.values()),
    edges: Array.from(edgeMap.values()),
    path: pathRowRes.data ?? null,
  };
}

/**
 * Filters `study_paths` whose `stream_tags` overlap the given streams, ranks
 * them by frequency-weighted overlap of `interest_tags` (descending), and
 * returns the top 5 paths augmented with `matchedTagCount` and `matchScore`.
 *
 * Each tag's weight is `1 / frequency`, where `frequency` is the number of
 * paths in the fetched result set that contain that tag. Specific tags shared
 * by fewer paths naturally carry more weight than broad tags like `research`.
 *
 * `matchRatio` is normalized against `selectedTagsTotalWeight` (the sum of
 * weights of all unique tags the student picked) so adding more tags to a path
 * can only help its score and never dilute it.
 *
 * Inputs:
 *   - streamTags (string[]): stream tag(s) selected by the student.
 *   - interestTags (string[]): interest tag(s) selected by the student.
 * Output: Promise resolving to up to 5 plain `study_paths` objects, each
 *   augmented with `matchedTagCount`, `matchScore`, `matchRatio`, and `isStrongMatch`.
 */
function normalizeTagKey(tag) {
  return typeof tag === 'string' ? tag.trim().toLowerCase() : '';
}

export async function matchPaths(streamTags, interestTags = []) {
  if (!Array.isArray(streamTags) || streamTags.length === 0) {
    return [];
  }

  const { data, error } = await supabase
    .from('study_paths')
    .select('*')
    .overlaps('stream_tags', streamTags);

  if (error) {
    throw error;
  }

  const paths = data ?? [];
  // Normalize selected tags to lowercase for case-insensitive comparison
  const interestSet = new Set(
    (Array.isArray(interestTags) ? interestTags : [])
      .map(normalizeTagKey)
      .filter(Boolean)
  );

  // Compute document frequency (distinct paths containing each normalized tag)
  const tagFrequency = new Map();
  for (const path of paths) {
    const uniquePathTagKeys = new Set(
      (Array.isArray(path.interest_tags) ? path.interest_tags : [])
        .map(normalizeTagKey)
        .filter(Boolean)
    );
    for (const key of uniquePathTagKeys) {
      tagFrequency.set(key, (tagFrequency.get(key) ?? 0) + 1);
    }
  }

  // Maximum possible score if a path matched every tag the student selected
  let selectedTagsTotalWeight = 0;
  for (const key of interestSet) {
    const freq = tagFrequency.get(key) ?? 1;
    selectedTagsTotalWeight += 1 / freq;
  }

  return paths
    .map((path) => {
      const uniquePathTagKeys = Array.from(
        new Set(
          (Array.isArray(path.interest_tags) ? path.interest_tags : [])
            .map(normalizeTagKey)
            .filter(Boolean)
        )
      );
      const matchedTagKeys = uniquePathTagKeys.filter((key) =>
        interestSet.has(key)
      );
      const matchedTagCount = matchedTagKeys.length;
      const matchScore = matchedTagKeys.reduce((sum, key) => {
        const freq = tagFrequency.get(key) ?? 1;
        return sum + 1 / freq;
      }, 0);
      const matchRatio =
        selectedTagsTotalWeight > 0 ? matchScore / selectedTagsTotalWeight : 0;
      const isStrongMatch = matchRatio >= 0.5 && matchedTagCount >= 2;

      return { ...path, matchedTagCount, matchScore, matchRatio, isStrongMatch };
    })
    .sort(
      (a, b) =>
        b.matchScore - a.matchScore || b.matchedTagCount - a.matchedTagCount
    )
    .slice(0, 5);
}

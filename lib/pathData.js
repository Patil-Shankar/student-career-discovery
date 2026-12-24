import { supabase } from './supabase.js';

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
 * Fetches all `pathway_nodes` and `pathway_edges` rows connected to a study path.
 * Includes edges with `source_path_id = pathId` and any nodes linked directly
 * via `study_path_id` / `source_path_id` or referenced by those edges.
 *
 * Inputs:
 *   - pathId (string): a `study_paths.id` value.
 * Output: Promise resolving to `{ nodes: Object[], edges: Object[] }`.
 */
export async function getPathGraph(pathId) {
  if (!pathId) {
    return { nodes: [], edges: [] };
  }

  const { data: edgesData, error: edgesError } = await supabase
    .from('pathway_edges')
    .select('*')
    .eq('source_path_id', pathId);

  if (edgesError) {
    throw edgesError;
  }

  const edges = edgesData ?? [];
  const edgeNodeIds = Array.from(
    new Set(edges.flatMap((edge) => [edge.source_node_id, edge.target_node_id]))
  );

  const nodeQueries = [
    supabase.from('pathway_nodes').select('*').eq('study_path_id', pathId),
    supabase.from('pathway_nodes').select('*').eq('source_path_id', pathId),
  ];

  if (edgeNodeIds.length > 0) {
    nodeQueries.push(
      supabase.from('pathway_nodes').select('*').in('id', edgeNodeIds)
    );
  }

  const nodeResults = await Promise.all(nodeQueries);
  const nodeMap = new Map();

  for (const { data, error } of nodeResults) {
    if (error) {
      throw error;
    }
    for (const node of data ?? []) {
      nodeMap.set(node.id, node);
    }
  }

  return {
    nodes: Array.from(nodeMap.values()),
    edges,
  };
}

/**
 * Filters `study_paths` whose `stream_tags` overlap the given streams, ranks
 * them by count of overlapping `interest_tags` (descending), and returns the
 * top 5 paths with a `matchedTagCount` property on each.
 *
 * Inputs:
 *   - streamTags (string[]): stream tag(s) selected by the student.
 *   - interestTags (string[]): interest tag(s) selected by the student.
 * Output: Promise resolving to up to 5 plain `study_paths` objects, each
 *   augmented with `matchedTagCount` (number).
 */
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

  const interestSet = new Set(Array.isArray(interestTags) ? interestTags : []);

  return (data ?? [])
    .map((path) => {
      const pathInterests = Array.isArray(path.interest_tags)
        ? path.interest_tags
        : [];
      const matchedTagCount = pathInterests.filter((tag) =>
        interestSet.has(tag)
      ).length;

      return { ...path, matchedTagCount };
    })
    .sort((a, b) => b.matchedTagCount - a.matchedTagCount)
    .slice(0, 5);
}

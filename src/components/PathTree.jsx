import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import {
  Background,
  BackgroundVariant,
  Controls,
  MarkerType,
  ReactFlow,
  ReactFlowProvider,
  useReactFlow,
} from '@xyflow/react';
import '@xyflow/react/dist/style.css';
import { getPathGraph } from '../../lib/pathData.js';
import { getExamScope } from '../data/examScope.js';
import { findGlossaryEntries } from '../data/glossary.js';
import { normalizeSourceLinks } from '../utils/pathFormatters.js';
import { NodeIcon, pathTreeNodeTypes } from './PathTreeNodes.jsx';
import './PathTree.css';

// Streams shown in this MVP (PCM & PCB science combinations only).
// Expand this list to include additional streams later (e.g. 'OTHER').
export const INCLUDED_STREAMS = ['PCM', 'PCMC', 'PCMB', 'PCB'];

const NEXT_STEP_REL_TYPES = new Set([
  'further_study',
  'career_outcome',
  'professional_route',
  'specialization',
  'unclassified_next_step',
]);

const NEXT_STEP_META = {
  further_study: { label: 'Further study', tone: 'sage', icon: 'book' },
  career_outcome: { label: 'Career', tone: 'berry', icon: 'briefcase' },
  professional_route: { label: 'Professional route', tone: 'sienna', icon: 'route' },
  specialization: { label: 'Specialization', tone: 'plum', icon: 'sparkles' },
  unclassified_next_step: { label: 'Next option', tone: 'slate', icon: 'compass' },
};

// Mineral semantic palette (aligned with src/styles/tokens.css)
const TONE_HEX = {
  ink: '#18221f',
  teal: '#0f6a60',
  slate: '#3a4d5c',
  ochre: '#b86b0a',
  cobalt: '#1f4172',
  sage: '#2b6e44',
  berry: '#8e2e4e',
  sienna: '#a84a26',
  plum: '#523b82',
};

const STAGE_META = {
  0: { step: '01', label: 'Start', sublabel: 'After 10th', tone: 'ink', icon: 'flag' },
  1: { step: '02', label: 'Stream', sublabel: 'Pick subjects', tone: 'teal', icon: 'branch' },
  2: { step: '03', label: 'Class 11–12', sublabel: 'Eligibility', tone: 'slate', icon: 'book' },
  3: { step: '04', label: 'Exams', sublabel: 'Entry gates', tone: 'ochre', icon: 'ticket' },
  4: { step: '05', label: 'Course', sublabel: 'Degree path', tone: 'cobalt', icon: 'cap' },
  5: { step: '06', label: 'Award', sublabel: 'Qualification', tone: 'sage', icon: 'award' },
  6: { step: '07', label: 'Next steps', sublabel: 'Outcomes', tone: 'berry', icon: 'compass' },
};

const HINT_STORAGE_KEY = 'scd_path_tree_hint_dismissed';

const LAYER_WIDTH = {
  0: 250, // Class 10 pill
  1: 212, // Stream
  2: 244, // Class 11–12 stage
  3: 226, // Exam ticket
  4: 320, // Hero Course
  5: 256, // Qualification certificate
  6: 218, // Next steps
};

const COLLAPSED_WIDTH = {
  1: 132,
  2: 148,
  3: 140,
  4: 170,
  5: 152,
  6: 142,
};

const COL_GAP = 22;
const ROW_GAP = 72;
const LR_COL_GAP = 86;
const LR_ROW_GAP = 20;

const LEGEND_ITEMS = [
  { key: 'start', label: 'Start', tone: 'ink', swatch: 'pill' },
  { key: 'stream', label: 'Stream', tone: 'teal', swatch: 'bar' },
  { key: 'stage', label: 'Class 11–12', tone: 'slate', swatch: 'card' },
  { key: 'exam', label: 'Exam gate', tone: 'ochre', swatch: 'ticket' },
  { key: 'course', label: 'Course', tone: 'cobalt', swatch: 'hero' },
  { key: 'award', label: 'Qualification', tone: 'sage', swatch: 'cert' },
  { key: 'next', label: 'Career / Next', tone: 'berry', swatch: 'dot' },
];

function summarizeEligibility(edge) {
  const routes = edge?.conditions?.eligibility_routes;
  if (!Array.isArray(routes) || routes.length === 0) return null;

  const subjects = new Set();
  const routeLabels = new Set();

  for (const route of routes) {
    if (Array.isArray(route.required_subjects)) {
      route.required_subjects.forEach((s) => s && subjects.add(s));
    }
    if (route.route_label) {
      routeLabels.add(route.route_label);
    }
  }

  return {
    subjects: Array.from(subjects),
    routeLabels: Array.from(routeLabels),
  };
}

function estimateNodeSize(data, layer) {
  if (data.collapsed) {
    return { width: COLLAPSED_WIDTH[layer] ?? 144, height: 46 };
  }

  const width = LAYER_WIDTH[layer] ?? 210;
  let height = 98;
  if (layer === 0) height = 90;
  if (layer === 2 && data.eligibility?.subjects?.length > 0) height += 30;
  if (layer === 3 && data.examConditions?.mandatory_status) height += 28;
  if (layer === 4) {
    height = 148;
    if (data.studyPath?.earning_estimate) height += 50;
  }
  if (layer === 5 && (data.duration || data.milestoneLabel)) height += 28;
  if (layer === 6) height = 104;
  return { width, height };
}

function buildGraphIndex(nodes, edges) {
  const nodeById = new Map();
  const outgoingByNode = new Map();

  for (const node of nodes) {
    nodeById.set(node.id, node);
  }

  for (const edge of edges) {
    if (!outgoingByNode.has(edge.source_node_id)) {
      outgoingByNode.set(edge.source_node_id, []);
    }
    outgoingByNode.get(edge.source_node_id).push(edge);
  }

  const getOutgoing = (nodeId, relTypes) => {
    const list = outgoingByNode.get(nodeId) ?? [];
    const allowed = relTypes
      ? Array.isArray(relTypes)
        ? relTypes
        : [relTypes]
      : null;

    return list
      .filter((edge) => !allowed || allowed.includes(edge.relationship_type))
      .map((edge) => ({ edge, node: nodeById.get(edge.target_node_id) }))
      .filter((item) => Boolean(item.node));
  };

  return { nodeById, outgoingByNode, getOutgoing };
}

function getChildrenForNode(node, index, class10Node, primaryCourse) {
  if (!node) return [];
  const { getOutgoing } = index;
  const includedSet = new Set(INCLUDED_STREAMS.map((c) => c.toUpperCase()));

  if (node.id === class10Node.id) {
    const decisions = getOutgoing(node.id, 'progression').filter(
      ({ node: target }) => target.node_type === 'decision'
    );

    const streamChildren = decisions
      .flatMap(({ node: decisionNode }) =>
        getOutgoing(decisionNode.id, 'alternative_route')
      )
      .filter(({ node: target }) => {
        if (target.node_type !== 'stream') return false;
        const code = target.metadata?.stream_code?.toUpperCase();
        return code && includedSet.has(code);
      })
      .sort((a, b) => {
        const orderA = INCLUDED_STREAMS.indexOf(
          a.node.metadata?.stream_code?.toUpperCase()
        );
        const orderB = INCLUDED_STREAMS.indexOf(
          b.node.metadata?.stream_code?.toUpperCase()
        );
        return orderA - orderB;
      })
      .map(({ node: streamNode, edge }) => ({
        edgeId: `virtual:${node.id}->${streamNode.id}`,
        sourceId: node.id,
        targetNode: streamNode,
        edge,
        tone: 'teal',
        dashed: false,
        label: null,
      }));

    const directExamChildren = getOutgoing(node.id, 'admission_exam_option')
      .filter(({ node: target }) => target.node_type === 'exam')
      .map(({ node: examNode, edge }) => ({
        edgeId: edge.id,
        sourceId: node.id,
        targetNode: examNode,
        edge,
        tone: 'ochre',
        dashed: true,
        label: 'Direct 10th',
      }));

    const directCourseChildren =
      directExamChildren.length === 0
        ? getOutgoing(node.id, 'alternative_route')
            .filter(({ node: target }) => target.node_type === 'course')
            .map(({ node: courseNode, edge }) => ({
              edgeId: edge.id,
              sourceId: node.id,
              targetNode: courseNode,
              edge,
              tone: 'cobalt',
              dashed: true,
              label: 'Direct 10th',
            }))
        : [];

    return [...streamChildren, ...directExamChildren, ...directCourseChildren];
  }

  if (node.node_type === 'stream') {
    return getOutgoing(node.id, 'progression')
      .filter(({ node: target }) => target.node_type === 'milestone')
      .map(({ node: stageNode, edge }) => ({
        edgeId: edge.id,
        sourceId: node.id,
        targetNode: stageNode,
        edge,
        tone: 'slate',
        dashed: false,
        label: null,
      }));
  }

  if (node.node_type === 'milestone') {
    const exams = getOutgoing(node.id, 'admission_exam_option')
      .filter(({ node: target }) => target.node_type === 'exam')
      .map(({ node: examNode, edge }) => ({
        edgeId: edge.id,
        sourceId: node.id,
        targetNode: examNode,
        edge,
        tone: 'ochre',
        dashed: false,
        label: null,
      }));

    if (exams.length > 0) return exams;

    return getOutgoing(node.id, 'eligible_for')
      .filter(({ node: target }) => target.node_type === 'course')
      .map(({ node: courseNode, edge }) => ({
        edgeId: edge.id,
        sourceId: node.id,
        targetNode: courseNode,
        edge,
        tone: 'cobalt',
        dashed: false,
        label: null,
      }));
  }

  if (node.node_type === 'exam') {
    return getOutgoing(node.id, 'listed_entrance_route')
      .filter(
        ({ node: target }) =>
          target.node_type === 'course' &&
          (!primaryCourse || target.id === primaryCourse.id)
      )
      .map(({ node: courseNode, edge }) => ({
        edgeId: edge.id,
        sourceId: node.id,
        targetNode: courseNode,
        edge,
        tone: 'cobalt',
        dashed: false,
        label: null,
      }));
  }

  if (node.node_type === 'course') {
    const quals = getOutgoing(node.id, 'qualification')
      .filter(({ node: target }) => target.node_type === 'qualification')
      .map(({ node: qualNode, edge }) => ({
        edgeId: edge.id,
        sourceId: node.id,
        targetNode: qualNode,
        edge,
        tone: 'sage',
        dashed: false,
        label: null,
      }));

    if (quals.length > 0) return quals;

    return getOutgoing(node.id, Array.from(NEXT_STEP_REL_TYPES))
      .sort((a, b) => {
        const idxA =
          typeof a.edge?.conditions?.original_index === 'number'
            ? a.edge.conditions.original_index
            : 999;
        const idxB =
          typeof b.edge?.conditions?.original_index === 'number'
            ? b.edge.conditions.original_index
            : 999;
        return idxA - idxB;
      })
      .map(({ node: nextNode, edge }) => {
        const meta =
          NEXT_STEP_META[edge.relationship_type] ??
          NEXT_STEP_META.unclassified_next_step;
        return {
          edgeId: edge.id,
          sourceId: node.id,
          targetNode: nextNode,
          edge,
          tone: meta.tone,
          dashed: false,
          label: null,
        };
      });
  }

  if (node.node_type === 'qualification') {
    return getOutgoing(node.id, Array.from(NEXT_STEP_REL_TYPES))
      .sort((a, b) => {
        const idxA =
          typeof a.edge?.conditions?.original_index === 'number'
            ? a.edge.conditions.original_index
            : 999;
        const idxB =
          typeof b.edge?.conditions?.original_index === 'number'
            ? b.edge.conditions.original_index
            : 999;
        return idxA - idxB;
      })
      .map(({ node: nextNode, edge }) => {
        const meta =
          NEXT_STEP_META[edge.relationship_type] ??
          NEXT_STEP_META.unclassified_next_step;
        return {
          edgeId: edge.id,
          sourceId: node.id,
          targetNode: nextNode,
          edge,
          tone: meta.tone,
          dashed: false,
          label: null,
        };
      });
  }

  return [];
}

function getLayerForNode(node, class10Id, nextNodeIds) {
  if (node.id === class10Id) return 0;
  if (node.node_type === 'stream') return 1;
  if (node.node_type === 'milestone') return 2;
  if (node.node_type === 'exam') return 3;
  if (node.node_type === 'course') return 4;
  if (nextNodeIds.has(node.id)) return 6;
  if (node.node_type === 'qualification') return 5;
  return 6;
}

function getToneAndIcon(node, class10Id, nextRelByNodeId) {
  if (node.id === class10Id) return { tone: 'ink', icon: 'flag' };
  if (node.node_type === 'stream') return { tone: 'teal', icon: 'branch' };
  if (node.node_type === 'milestone') return { tone: 'slate', icon: 'book' };
  if (node.node_type === 'exam') return { tone: 'ochre', icon: 'ticket' };
  if (node.node_type === 'course') return { tone: 'cobalt', icon: 'cap' };
  if (nextRelByNodeId.has(node.id)) {
    const meta =
      NEXT_STEP_META[nextRelByNodeId.get(node.id)] ??
      NEXT_STEP_META.unclassified_next_step;
    return { tone: meta.tone, icon: meta.icon };
  }
  if (node.node_type === 'qualification') return { tone: 'sage', icon: 'award' };
  return { tone: 'slate', icon: 'compass' };
}

function buildRfElements({
  class10Node,
  primaryCourse,
  studyPath,
  index,
  revealedParents,
  activeByParent,
  direction,
  inspectedNodeId,
  onInspectNode,
}) {
  const visibleNodeMap = new Map();
  const visibleEdgeList = [];
  const collapsedNodeIds = new Set();
  const parentByVisibleNodeId = new Map();
  const nextRelByNodeId = new Map();
  const nextOrderByNodeId = new Map();
  const nextNodeIds = new Set();
  const breadcrumbItems = [];

  visibleNodeMap.set(class10Node.id, class10Node);
  breadcrumbItems.push({
    id: class10Node.id,
    label: class10Node.label,
    tone: 'ink',
  });

  // Walk along the active sibling chain; keep inactive siblings collapsed & compact
  let currentId = class10Node.id;
  const visited = new Set([class10Node.id]);
  let frontierParentId = null;

  while (currentId && revealedParents.has(currentId)) {
    const currentNode = visibleNodeMap.get(currentId);
    if (!currentNode) break;

    const children = getChildrenForNode(
      currentNode,
      index,
      class10Node,
      primaryCourse
    );
    if (children.length === 0) break;

    const activeChildId = activeByParent[currentId] ?? null;
    const activeChildExists = activeChildId
      ? children.some((c) => c.targetNode.id === activeChildId)
      : false;

    if (!activeChildExists) {
      frontierParentId = currentId;
    }

    for (const child of children) {
      const targetId = child.targetNode.id;
      const isActive = activeChildExists && targetId === activeChildId;
      const isCollapsed = activeChildExists && targetId !== activeChildId;

      visibleNodeMap.set(targetId, child.targetNode);
      parentByVisibleNodeId.set(targetId, currentId);

      if (isCollapsed) {
        collapsedNodeIds.add(targetId);
      } else {
        collapsedNodeIds.delete(targetId);
      }

      if (NEXT_STEP_REL_TYPES.has(child.edge?.relationship_type)) {
        nextNodeIds.add(targetId);
        nextRelByNodeId.set(targetId, child.edge.relationship_type);
        nextOrderByNodeId.set(
          targetId,
          typeof child.edge?.conditions?.original_index === 'number'
            ? child.edge.conditions.original_index
            : 999
        );
      }

      visibleEdgeList.push({
        ...child,
        isActive,
        isCollapsed,
        isFrontier: !activeChildExists,
      });
    }

    if (!activeChildExists || visited.has(activeChildId)) break;

    const nextNode = visibleNodeMap.get(activeChildId);
    visited.add(activeChildId);
    const { tone } = getToneAndIcon(nextNode, class10Node.id, nextRelByNodeId);
    breadcrumbItems.push({
      id: activeChildId,
      label: nextNode.label,
      tone,
    });

    currentId = activeChildId;
  }

  const visibleIncoming = new Map();
  for (const edgeInfo of visibleEdgeList) {
    if (!visibleIncoming.has(edgeInfo.targetNode.id)) {
      visibleIncoming.set(edgeInfo.targetNode.id, []);
    }
    visibleIncoming.get(edgeInfo.targetNode.id).push(edgeInfo);
  }

  const layers = new Map();
  const rfDataById = new Map();
  const detailById = new Map();

  for (const [id, node] of visibleNodeMap.entries()) {
    const layer = getLayerForNode(node, class10Node.id, nextNodeIds);
    if (!layers.has(layer)) layers.set(layer, []);
    layers.get(layer).push(node);

    const isCollapsed = collapsedNodeIds.has(id);
    const children = getChildrenForNode(
      node,
      index,
      class10Node,
      primaryCourse
    );
    const isNext = nextNodeIds.has(id);
    const expandable = children.length > 0;
    const isOnActivePath = breadcrumbItems.some((b) => b.id === id);
    const isRevealed =
      revealedParents.has(id) &&
      (id === class10Node.id || !isCollapsed) &&
      isOnActivePath;
    const hasTarget = id !== class10Node.id;
    const hasSource = !isCollapsed && expandable && isRevealed;

    const { tone, icon } = getToneAndIcon(node, class10Node.id, nextRelByNodeId);
    const nextMeta = isNext
      ? NEXT_STEP_META[nextRelByNodeId.get(id)] ??
        NEXT_STEP_META.unclassified_next_step
      : null;

    // Collect rich verbatim detail payload for the slide-over drawer
    let detailPayload = {
      id,
      node,
      tone,
      icon,
      kicker: STAGE_META[layer]?.label ?? 'Details',
      kind: 'milestone',
      studyPath: null,
      eligibility: null,
      eligibilityLabel: null,
      examEdgeLabel: null,
      examConditions: null,
      examCourseCount: 0,
      duration: null,
      milestoneLabel: null,
      edgeNote: null,
    };

    if (layer === 0) {
      detailPayload = { ...detailPayload, kind: 'milestone', kicker: 'Starting point' };
    } else if (layer === 1) {
      detailPayload = { ...detailPayload, kind: 'stream', kicker: 'Science stream' };
    } else if (layer === 2) {
      const eligEdge =
        index
          .getOutgoing(node.id, 'eligible_for')
          .find(({ node: t }) => t.id === primaryCourse.id)?.edge ?? null;
      detailPayload = {
        ...detailPayload,
        kind: 'stage',
        kicker: node.metadata?.stream_code
          ? `${node.metadata.stream_code} Track`
          : 'Class 11–12',
        eligibility: summarizeEligibility(eligEdge),
        eligibilityLabel: eligEdge?.display_label ?? null,
      };
    } else if (layer === 3) {
      const firstExamEdge = (visibleIncoming.get(id) ?? [])[0]?.edge ?? null;
      const outgoingRouteEdge =
        index
          .getOutgoing(id, 'listed_entrance_route')
          .find(({ node: t }) => t.id === primaryCourse.id)?.edge ?? null;
      const listedCourses = Array.isArray(
        firstExamEdge?.conditions?.listed_for_courses
      )
        ? firstExamEdge.conditions.listed_for_courses
        : [];
      detailPayload = {
        ...detailPayload,
        kind: 'exam',
        kicker: 'Entrance exam gate',
        examEdgeLabel:
          firstExamEdge?.display_label ||
          outgoingRouteEdge?.display_label ||
          null,
        examConditions: {
          ...(firstExamEdge?.conditions ?? {}),
          ...(outgoingRouteEdge?.conditions ?? {}),
          exam_stage: node.metadata?.exam_stage ?? null,
        },
        examCourseCount: listedCourses.length,
      };
    } else if (layer === 4) {
      const matchedStudyPath =
        node.node_type === 'course' &&
        studyPath &&
        (!node.study_path_id || node.study_path_id === studyPath.id)
          ? studyPath
          : null;
      detailPayload = {
        ...detailPayload,
        kind: 'course',
        kicker: node.category || 'Course',
        studyPath: matchedStudyPath,
      };
    } else if (layer === 5) {
      const incomingQualEdge = (visibleIncoming.get(id) ?? [])[0]?.edge ?? null;
      const milestoneNode =
        index.getOutgoing(id, 'progression')[0]?.node ?? null;
      detailPayload = {
        ...detailPayload,
        kind: 'qualification',
        kicker: 'Qualification award',
        duration: incomingQualEdge?.conditions?.duration ?? null,
        milestoneLabel: milestoneNode?.label ?? null,
      };
    } else {
      const incomingEdge = (visibleIncoming.get(id) ?? [])[0]?.edge ?? null;
      detailPayload = {
        ...detailPayload,
        kind: 'next',
        kicker: nextMeta?.label ?? 'Next step',
        edgeNote: incomingEdge?.conditions?.interpretation ?? null,
      };
    }

    detailById.set(id, detailPayload);

    rfDataById.set(id, {
      ...detailPayload,
      direction,
      hasTarget,
      hasSource,
      collapsed: isCollapsed,
      expandable: isCollapsed ? true : expandable,
      expanded: isCollapsed ? false : isRevealed,
      focused:
        isNext &&
        parentByVisibleNodeId.get(id) &&
        activeByParent[parentByVisibleNodeId.get(id)] === id,
      inspected: inspectedNodeId === id,
      childCount: children.length,
      isPulse: layer === 0 && !isRevealed,
      parentId: parentByVisibleNodeId.get(id) ?? null,
      onInspect: onInspectNode,
    });
  }

  // Layout nodes + stage guide labels for both Vertical (TB) and Horizontal (LR)
  const sortedLayerKeys = Array.from(layers.keys()).sort((a, b) => a - b);
  const activeLayer =
    frontierParentId && visibleNodeMap.has(frontierParentId)
      ? getLayerForNode(
          visibleNodeMap.get(frontierParentId),
          class10Node.id,
          nextNodeIds
        ) + 1
      : sortedLayerKeys[sortedLayerKeys.length - 1] ?? 0;

  const posById = new Map();
  const layerBounds = [];

  if (direction === 'LR') {
    let currentX = 0;
    for (const layer of sortedLayerKeys) {
      const layerNodes = layers.get(layer);
      layerNodes.sort((a, b) => {
        if (layer === 1) {
          const orderA = INCLUDED_STREAMS.indexOf(
            a.metadata?.stream_code?.toUpperCase()
          );
          const orderB = INCLUDED_STREAMS.indexOf(
            b.metadata?.stream_code?.toUpperCase()
          );
          if (orderA !== orderB) return orderA - orderB;
        }
        if (layer === 6) {
          return (
            (nextOrderByNodeId.get(a.id) ?? 999) -
            (nextOrderByNodeId.get(b.id) ?? 999)
          );
        }
        return a.label.localeCompare(b.label);
      });

      const sizes = layerNodes.map((n) =>
        estimateNodeSize(rfDataById.get(n.id), layer)
      );
      const colWidth = Math.max(...sizes.map((s) => s.width));
      const totalHeight =
        sizes.reduce((sum, s) => sum + s.height, 0) +
        Math.max(0, layerNodes.length - 1) * LR_ROW_GAP;

      let y = -totalHeight / 2;
      layerNodes.forEach((n, idx) => {
        const size = sizes[idx];
        posById.set(n.id, {
          x: currentX + Math.round((colWidth - size.width) / 2),
          y,
          width: size.width,
        });
        y += size.height + LR_ROW_GAP;
      });

      layerBounds.push({ layer, start: currentX, size: colWidth });
      currentX += colWidth + LR_COL_GAP;
    }
  } else {
    let currentY = 0;
    for (const layer of sortedLayerKeys) {
      const layerNodes = layers.get(layer);
      layerNodes.sort((a, b) => {
        if (layer === 1) {
          const orderA = INCLUDED_STREAMS.indexOf(
            a.metadata?.stream_code?.toUpperCase()
          );
          const orderB = INCLUDED_STREAMS.indexOf(
            b.metadata?.stream_code?.toUpperCase()
          );
          if (orderA !== orderB) return orderA - orderB;
        }
        if (layer === 6) {
          return (
            (nextOrderByNodeId.get(a.id) ?? 999) -
            (nextOrderByNodeId.get(b.id) ?? 999)
          );
        }
        return a.label.localeCompare(b.label);
      });

      const sizes = layerNodes.map((n) =>
        estimateNodeSize(rfDataById.get(n.id), layer)
      );
      const totalWidth =
        sizes.reduce((sum, s) => sum + s.width, 0) +
        Math.max(0, layerNodes.length - 1) * COL_GAP;
      const maxRowHeight = Math.max(...sizes.map((s) => s.height));

      let x = -totalWidth / 2;
      layerNodes.forEach((n, idx) => {
        const size = sizes[idx];
        const yOffset = rfDataById.get(n.id).collapsed
          ? Math.round((maxRowHeight - size.height) / 2)
          : 0;
        posById.set(n.id, { x, y: currentY + yOffset, width: size.width });
        x += size.width + COL_GAP;
      });

      layerBounds.push({ layer, start: currentY, size: maxRowHeight });
      currentY += maxRowHeight + ROW_GAP;
    }
  }

  const rfNodes = [];

  // Add subtle stage row / column guide labels that pan & zoom smoothly with the graph
  const minX =
    direction === 'TB'
      ? Math.min(...Array.from(posById.values()).map((p) => p.x))
      : 0;
  const minY =
    direction === 'LR'
      ? Math.min(...Array.from(posById.values()).map((p) => p.y))
      : 0;

  for (const { layer, start, size } of layerBounds) {
    const meta = STAGE_META[layer];
    if (!meta) continue;

    const position =
      direction === 'LR'
        ? { x: start + Math.round(size / 2) - 68, y: minY - 68 }
        : { x: minX - 156, y: start + Math.round(size / 2) - 22 };

    rfNodes.push({
      id: `guide:layer:${layer}`,
      type: 'stageGuide',
      position,
      style: { width: 136 },
      data: {
        ...meta,
        active: layer === activeLayer,
        direction,
      },
      draggable: false,
      selectable: false,
      focusable: false,
      className: 'rf-guide-wrapper',
    });
  }

  for (const [id] of visibleNodeMap.entries()) {
    const pos = posById.get(id);
    rfNodes.push({
      id,
      type: 'pathwayNode',
      position: { x: pos.x, y: pos.y },
      style: { width: pos.width },
      data: rfDataById.get(id),
      draggable: false,
      selectable: true,
    });
  }

  const rfEdges = visibleEdgeList.map((edgeInfo) => {
    const activeColor = TONE_HEX[edgeInfo.tone] ?? '#475569';
    const strokeColor = edgeInfo.isCollapsed ? '#cfc6b6' : activeColor;
    const isDashed = edgeInfo.dashed || edgeInfo.isCollapsed;
    const shouldAnimate =
      !edgeInfo.isCollapsed &&
      edgeInfo.isFrontier &&
      !nextNodeIds.has(edgeInfo.targetNode.id);

    return {
      id: edgeInfo.edgeId,
      source: edgeInfo.sourceId,
      target: edgeInfo.targetNode.id,
      type: 'smoothstep',
      animated: shouldAnimate,
      label: !edgeInfo.isCollapsed && edgeInfo.label ? edgeInfo.label : undefined,
      labelStyle:
        !edgeInfo.isCollapsed && edgeInfo.label
          ? { fill: activeColor, fontSize: 10, fontWeight: 700 }
          : undefined,
      labelBgStyle:
        !edgeInfo.isCollapsed && edgeInfo.label
          ? { fill: '#ffffff', fillOpacity: 0.94 }
          : undefined,
      labelBgPadding:
        !edgeInfo.isCollapsed && edgeInfo.label ? [6, 3] : undefined,
      labelBgBorderRadius:
        !edgeInfo.isCollapsed && edgeInfo.label ? 6 : undefined,
      style: {
        stroke: strokeColor,
        strokeWidth: edgeInfo.isCollapsed ? 1.4 : edgeInfo.isActive ? 2.6 : 2,
        strokeDasharray: isDashed
          ? edgeInfo.isCollapsed
            ? '4 4'
            : '6 4'
          : undefined,
      },
      markerEnd: {
        type: MarkerType.ArrowClosed,
        color: strokeColor,
        width: edgeInfo.isCollapsed ? 11 : 15,
        height: edgeInfo.isCollapsed ? 11 : 15,
      },
    };
  });

  const breadcrumbs = breadcrumbItems.map((item, idx) => ({
    ...item,
    isLast: idx === breadcrumbItems.length - 1,
  }));

  return {
    rfNodes,
    rfEdges,
    breadcrumbs,
    detailById,
    visibleCount: visibleNodeMap.size,
  };
}

function formatConditionValue(value) {
  if (typeof value !== 'string') return String(value);
  return value.replace(/_/g, ' ');
}

function normalizeTemplateKey(text) {
  return text.trim().replace(/[’‘]/g, "'").replace(/\s+/g, ' ').toLowerCase();
}

const NODE_DESCRIPTION_SUBSTITUTIONS = {
  'next-step label preserved from the original next_steps array.':
    'One possible direction after this stage — details are still being compiled.',
  'entrance/admission option listed in the source record; not established as mandatory for every institution.':
    'Listed as an entry option — exact requirements vary by institution.',
  "qualification / award wording taken from this study path's degree field.":
    null,
};

const EDGE_INTERPRETATION_SUBSTITUTIONS = {
  'possible next direction from the source record; not a guaranteed sequence.':
    'This is one path forward, not the only one — sequencing can vary.',
};

function formatDisplayDescription(text) {
  if (!text || typeof text !== 'string') return null;
  const key = normalizeTemplateKey(text);
  if (Object.prototype.hasOwnProperty.call(NODE_DESCRIPTION_SUBSTITUTIONS, key)) {
    return NODE_DESCRIPTION_SUBSTITUTIONS[key];
  }
  return text;
}

function formatDisplayInterpretation(text) {
  if (!text || typeof text !== 'string') return null;
  const key = normalizeTemplateKey(text);
  if (Object.prototype.hasOwnProperty.call(EDGE_INTERPRETATION_SUBSTITUTIONS, key)) {
    return EDGE_INTERPRETATION_SUBSTITUTIONS[key];
  }
  return text;
}

function DetailDrawer({ detail, onClose }) {
  if (!detail) return null;
  const {
    node,
    tone,
    icon,
    kicker,
    kind,
    studyPath,
    eligibility,
    eligibilityLabel,
    examEdgeLabel,
    examConditions,
    examCourseCount,
    duration,
    milestoneLabel,
    edgeNote,
  } = detail;

  const colleges = Array.isArray(studyPath?.example_colleges)
    ? studyPath.example_colleges.filter(Boolean)
    : [];
  const streamTags = Array.isArray(studyPath?.stream_tags)
    ? studyPath.stream_tags
    : Array.isArray(node?.metadata?.stream_tags)
      ? node.metadata.stream_tags
      : [];
  const degreeText =
    studyPath?.degree || node?.metadata?.degree_text || null;
  const durationText =
    studyPath?.duration || node?.metadata?.duration || duration || null;
  const earningEstimate = studyPath?.earning_estimate || null;
  const sourceLinks = normalizeSourceLinks(studyPath?.source_links);
  const displayDescription = formatDisplayDescription(node.description);
  const displayEdgeNote = formatDisplayInterpretation(edgeNote);
  const examScope = kind === 'exam' ? getExamScope(node.label) : null;
  const glossaryEntries = findGlossaryEntries(
    [node.label, examConditions?.original_entrance_exam_label]
      .filter(Boolean)
      .join(' ')
  );

  return (
    <>
      <div
        className="pt-drawer-backdrop"
        onClick={onClose}
        aria-hidden="true"
      />
      <aside
        className={`pt-drawer pt-tone-${tone}`}
        role="dialog"
        aria-modal="false"
        aria-label={`Details for ${node.label}`}
      >
        <div className="pt-drawer-handle" aria-hidden="true" />
        <div className="pt-drawer-head">
          <div className="pt-drawer-title-wrap">
            <span className="pt-drawer-kicker">
              <span className="pt-drawer-icon">
                <NodeIcon name={icon} size={14} strokeWidth={2.2} />
              </span>
              {kicker}
            </span>
            <h3 className="pt-drawer-title">{node.label}</h3>
          </div>
          <button
            type="button"
            className="pt-drawer-close"
            onClick={onClose}
            aria-label="Close details panel"
          >
            ✕
          </button>
        </div>

        <div className="pt-drawer-body">
          {/* Course earning estimate highlighted at top */}
          {kind === 'course' && earningEstimate && (
            <div className="pt-drawer-earning">
              <span className="pt-drawer-section-label">Earning estimate</span>
              <span className="pt-drawer-earning-val">{earningEstimate}</span>
            </div>
          )}

          {/* Node description (display-layer cleanup for known import templates only) */}
          {displayDescription && (
            <section className="pt-drawer-section">
              <span className="pt-drawer-section-label">Description</span>
              <p className="pt-drawer-text">{displayDescription}</p>
            </section>
          )}

          {/* Static glossary expansions when label/exam name contains a listed term */}
          {glossaryEntries.length > 0 && (
            <section className="pt-drawer-section">
              <span className="pt-drawer-section-label">Terms explained</span>
              <dl className="pt-glossary-list">
                {glossaryEntries.map(({ term, definition }) => (
                  <div key={term} className="pt-glossary-item">
                    <dt className="pt-glossary-term">{term}</dt>
                    <dd className="pt-glossary-def">{definition}</dd>
                  </div>
                ))}
              </dl>
            </section>
          )}

          {displayEdgeNote && (
            <section className="pt-drawer-section">
              <span className="pt-drawer-section-label">Pathway note</span>
              <p className="pt-drawer-text">{displayEdgeNote}</p>
            </section>
          )}

          {/* Stage eligibility */}
          {kind === 'stage' && eligibility && (
            <section className="pt-drawer-section">
              <span className="pt-drawer-section-label">Eligibility details</span>
              {eligibilityLabel && (
                <p className="pt-drawer-text pt-drawer-text-strong">
                  {eligibilityLabel}
                </p>
              )}
              {eligibility.subjects.length > 0 && (
                <div className="pt-drawer-chips">
                  {eligibility.subjects.map((s) => (
                    <span key={s} className="rf-pill">
                      {s}
                    </span>
                  ))}
                </div>
              )}
              {eligibility.routeLabels.length > 0 && (
                <div className="pt-drawer-chips">
                  {eligibility.routeLabels.map((lbl) => (
                    <span key={lbl} className="rf-pill rf-pill-soft">
                      Route: {lbl}
                    </span>
                  ))}
                </div>
              )}
            </section>
          )}

          {/* Exam scope (National / Mixed / Varies by state or institute) */}
          {examScope && (
            <section className="pt-drawer-section">
              <span className="pt-drawer-section-label">Scope</span>
              <p className={`pt-scope-box is-${examScope.variant}`}>
                {examScope.label}
              </p>
            </section>
          )}

          {/* Exam edge details */}
          {kind === 'exam' && (examEdgeLabel || examConditions) && (
            <section className="pt-drawer-section">
              <span className="pt-drawer-section-label">Admission route details</span>
              {examEdgeLabel && (
                <p className="pt-drawer-text pt-drawer-text-strong">
                  {examEdgeLabel}
                </p>
              )}
              <div className="pt-drawer-chips">
                {examConditions?.mandatory_status && (
                  <span className="rf-pill">
                    Mandatory: {formatConditionValue(examConditions.mandatory_status)}
                  </span>
                )}
                {examCourseCount > 1 && (
                  <span className="rf-pill rf-pill-soft">
                    Listed for {examCourseCount} courses
                  </span>
                )}
                {examConditions?.exam_stage && (
                  <span className="rf-pill rf-pill-soft">
                    Stage: {formatConditionValue(examConditions.exam_stage)}
                  </span>
                )}
              </div>
            </section>
          )}

          {/* Course full metadata */}
          {kind === 'course' && (
            <>
              {(degreeText || durationText) && (
                <section className="pt-drawer-grid">
                  {degreeText && (
                    <div className="pt-drawer-stat">
                      <span className="pt-drawer-section-label">Degree</span>
                      <span className="pt-drawer-stat-val">{degreeText}</span>
                    </div>
                  )}
                  {durationText && (
                    <div className="pt-drawer-stat">
                      <span className="pt-drawer-section-label">Duration</span>
                      <span className="pt-drawer-stat-val">{durationText}</span>
                    </div>
                  )}
                </section>
              )}

              {studyPath?.eligibility && (
                <section className="pt-drawer-section">
                  <span className="pt-drawer-section-label">Eligibility</span>
                  <p className="pt-drawer-text">{studyPath.eligibility}</p>
                </section>
              )}

              {colleges.length > 0 && (
                <section className="pt-drawer-section">
                  <span className="pt-drawer-section-label">Example colleges</span>
                  <div className="pt-drawer-chips">
                    {colleges.map((c) => (
                      <span key={c} className="rf-pill rf-pill-soft">
                        {c}
                      </span>
                    ))}
                  </div>
                </section>
              )}

              {streamTags.length > 0 && (
                <section className="pt-drawer-section">
                  <span className="pt-drawer-section-label">Eligible streams</span>
                  <div className="pt-drawer-chips">
                    {streamTags.map((tag) => (
                      <span key={tag} className="rf-pill">
                        {tag}
                      </span>
                    ))}
                  </div>
                </section>
              )}

              {sourceLinks.length > 0 && (
                <section className="pt-drawer-section">
                  <span className="pt-drawer-section-label">Sources</span>
                  <ul className="pt-source-list">
                    {sourceLinks.map((src) => (
                      <li key={src.label}>
                        {src.href ? (
                          <a
                            className="pt-source-link"
                            href={src.href}
                            target="_blank"
                            rel="noopener noreferrer"
                          >
                            <span>{src.label}</span>
                            <span aria-hidden="true">↗</span>
                          </a>
                        ) : (
                          <span className="pt-source-text">{src.label}</span>
                        )}
                      </li>
                    ))}
                  </ul>
                </section>
              )}
            </>
          )}

          {/* Qualification metadata */}
          {kind === 'qualification' && (durationText || milestoneLabel) && (
            <section className="pt-drawer-section">
              <span className="pt-drawer-section-label">Award info</span>
              <div className="pt-drawer-chips">
                {durationText && <span className="rf-pill">{durationText}</span>}
                {milestoneLabel && (
                  <span className="rf-pill rf-pill-soft">{milestoneLabel}</span>
                )}
              </div>
            </section>
          )}
        </div>
      </aside>
    </>
  );
}

function LoadingSkeleton() {
  return (
    <section
      className="pt-root"
      aria-busy="true"
      aria-live="polite"
      aria-label="Loading study pathway graph"
    >
      <div className="pt-header">
        <div className="pt-skel pt-skel-title" />
        <div className="pt-skel pt-skel-btn" />
      </div>
      <div className="pt-canvas-shell pt-loading-shell">
        <div className="pt-loading-card">
          <div className="pt-skel pt-skel-badge" />
          <div className="pt-skel pt-skel-heading" />
          <div className="pt-skel pt-skel-line" />
        </div>
        <p className="pt-loading-caption">
          <span className="pt-spinner" aria-hidden="true" />
          Loading pathway graph from database...
        </p>
      </div>
    </section>
  );
}

function PathTreeCanvas({ pathId }) {
  const [graph, setGraph] = useState({ nodes: [], edges: [], path: null });
  const [loading, setLoading] = useState(Boolean(pathId));
  const [error, setError] = useState(null);
  const [retryCount, setRetryCount] = useState(0);

  const [revealedParents, setRevealedParents] = useState(() => new Set());
  const [activeByParent, setActiveByParent] = useState({});
  const [direction, setDirection] = useState('TB');
  const [inspectedNodeId, setInspectedNodeId] = useState(null);
  const [showHintBanner, setShowHintBanner] = useState(() => {
    try {
      return window.localStorage.getItem(HINT_STORAGE_KEY) !== 'true';
    } catch {
      return true;
    }
  });

  const handleDismissHint = useCallback(() => {
    setShowHintBanner(false);
    try {
      window.localStorage.setItem(HINT_STORAGE_KEY, 'true');
    } catch {
      // Ignore storage errors (private browsing / restricted storage)
    }
  }, []);

  const { fitView } = useReactFlow();
  const prevViewKeyRef = useRef('');

  useEffect(() => {
    setRevealedParents(new Set());
    setActiveByParent({});
    setInspectedNodeId(null);
    prevViewKeyRef.current = '';

    if (!pathId) {
      setGraph({ nodes: [], edges: [], path: null });
      setError(null);
      setLoading(false);
      return;
    }

    let cancelled = false;
    setLoading(true);
    setError(null);

    getPathGraph(pathId)
      .then((result) => {
        if (cancelled) return;
        setGraph({
          nodes: Array.isArray(result?.nodes) ? result.nodes : [],
          edges: Array.isArray(result?.edges) ? result.edges : [],
          path: result?.path ?? null,
        });
      })
      .catch((err) => {
        if (cancelled) return;
        setError(
          err?.message ||
            'Could not load this pathway right now. Please try again.'
        );
      })
      .finally(() => {
        if (!cancelled) setLoading(false);
      });

    return () => {
      cancelled = true;
    };
  }, [pathId, retryCount]);

  // Close drawer on Escape
  useEffect(() => {
    if (!inspectedNodeId) return;
    const onKeyDown = (e) => {
      if (e.key === 'Escape') setInspectedNodeId(null);
    };
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  }, [inspectedNodeId]);

  const handleInspectNode = useCallback((nodeId) => {
    setInspectedNodeId((prev) => (prev === nodeId ? null : nodeId));
  }, []);

  const graphMeta = useMemo(() => {
    const index = buildGraphIndex(graph.nodes, graph.edges);
    const primaryCourse =
      graph.nodes.find(
        (n) =>
          n.node_type === 'course' &&
          (n.study_path_id === pathId || n.source_path_id === pathId)
      ) ??
      graph.nodes.find((n) => n.node_type === 'course') ??
      null;

    const class10Node =
      index.nodeById.get('stage:class-10') ??
      graph.nodes.find((n) => n.node_type === 'milestone') ??
      null;

    if (!class10Node || !primaryCourse) return null;
    return { index, class10Node, primaryCourse };
  }, [graph.nodes, graph.edges, pathId]);

  const elements = useMemo(() => {
    if (!graphMeta) {
      return {
        rfNodes: [],
        rfEdges: [],
        breadcrumbs: [],
        detailById: new Map(),
        visibleCount: 0,
      };
    }
    return buildRfElements({
      class10Node: graphMeta.class10Node,
      primaryCourse: graphMeta.primaryCourse,
      studyPath: graph.path,
      index: graphMeta.index,
      revealedParents,
      activeByParent,
      direction,
      inspectedNodeId,
      onInspectNode: handleInspectNode,
    });
  }, [
    graphMeta,
    graph.path,
    revealedParents,
    activeByParent,
    direction,
    inspectedNodeId,
    handleInspectNode,
  ]);

  const runFitView = useCallback(
    (maxZoom = 1.0) => {
      const prefersReduced =
        typeof window !== 'undefined' &&
        window.matchMedia?.('(prefers-reduced-motion: reduce)').matches;
      fitView({
        padding: 0.2,
        minZoom: 0.56,
        maxZoom,
        duration: prefersReduced ? 0 : 400,
      });
    },
    [fitView]
  );

  const viewKey = `${direction}::${elements.breadcrumbs
    .map((b) => b.id)
    .join('|')}::${elements.visibleCount}`;
  useEffect(() => {
    if (!graphMeta || loading) return;
    if (viewKey !== prevViewKeyRef.current) {
      const isInitial = prevViewKeyRef.current === '';
      prevViewKeyRef.current = viewKey;
      const timer = setTimeout(() => {
        runFitView(isInitial ? 1.05 : 0.98);
      }, 60);
      return () => clearTimeout(timer);
    }
  }, [viewKey, graphMeta, loading, runFitView]);

  const handleNodeClick = useCallback(
    (_event, rfNode) => {
      if (!rfNode || rfNode.type === 'stageGuide' || !graphMeta) return;
      const nodeId = rfNode.id;
      const parentId = rfNode.data?.parentId ?? null;
      const nodeObj = graphMeta.index.nodeById.get(nodeId);
      const children = getChildrenForNode(
        nodeObj,
        graphMeta.index,
        graphMeta.class10Node,
        graphMeta.primaryCourse
      );

      if (parentId) {
        setActiveByParent((prev) => {
          if (prev[parentId] === nodeId) return prev;
          return { ...prev, [parentId]: nodeId };
        });
      }

      if (children.length > 0) {
        setRevealedParents((prev) => {
          if (prev.has(nodeId)) return prev;
          const next = new Set(prev);
          next.add(nodeId);
          return next;
        });
      } else {
        // Leaf nodes (next steps) open their details drawer directly on tap
        setInspectedNodeId(nodeId);
      }
    },
    [graphMeta]
  );

  const handleBreadcrumbClick = useCallback(
    (targetId) => {
      const idx = elements.breadcrumbs.findIndex((b) => b.id === targetId);
      if (idx === -1 || idx === elements.breadcrumbs.length - 1) return;

      const idsToCollapse = elements.breadcrumbs.slice(idx).map((b) => b.id);
      setRevealedParents((prev) => {
        const next = new Set(prev);
        for (const id of idsToCollapse) next.delete(id);
        return next;
      });
      setActiveByParent((prev) => {
        const next = { ...prev };
        for (const id of idsToCollapse) delete next[id];
        return next;
      });
      setInspectedNodeId(null);
    },
    [elements.breadcrumbs]
  );

  const handleReset = useCallback(() => {
    setRevealedParents(new Set());
    setActiveByParent({});
    setInspectedNodeId(null);
  }, []);

  if (!pathId) {
    return (
      <section className="pt-root">
        <div className="pt-state-card">
          <h3 className="pt-state-title">Choose a path to explore</h3>
          <p className="pt-state-text">
            Select a study path to unlock its interactive pathway graph from
            Class 10 onward.
          </p>
        </div>
      </section>
    );
  }

  if (loading) {
    return <LoadingSkeleton />;
  }

  if (error) {
    return (
      <section className="pt-root" role="alert">
        <div className="pt-state-card pt-state-error">
          <h3 className="pt-state-title">Unable to load pathway</h3>
          <p className="pt-state-text">{error}</p>
          <button
            type="button"
            className="pt-btn-primary"
            onClick={() => setRetryCount((c) => c + 1)}
          >
            Try again
          </button>
        </div>
      </section>
    );
  }

  if (!graphMeta) {
    return (
      <section className="pt-root">
        <div className="pt-state-card">
          <h3 className="pt-state-title">No pathway data found</h3>
          <p className="pt-state-text">
            We couldn&apos;t find complete graph nodes for this study path yet.
          </p>
        </div>
      </section>
    );
  }

  const title = graph.path?.name || graphMeta.primaryCourse.label;
  const category =
    graph.path?.category || graphMeta.primaryCourse.category || 'Science Pathway';
  const hasExpanded = revealedParents.size > 0;
  const inspectedDetail = inspectedNodeId
    ? elements.detailById.get(inspectedNodeId) ?? null
    : null;

  return (
    <section
      className="pt-root"
      aria-label={`Interactive pathway graph for ${title}`}
    >
      <header className="pt-header">
        <div className="pt-header-copy">
          <span className="pt-eyebrow">{category}</span>
          <h2 className="pt-title">{title}</h2>
          <p className="pt-subtitle">
            Tap any card to unlock the next step, or tap <strong>i</strong> for
            colleges, eligibility, and sources.
          </p>
        </div>

        <div className="pt-actions">
          <div className="pt-segmented" role="group" aria-label="Graph layout direction">
            <button
              type="button"
              className={`pt-seg-btn ${direction === 'TB' ? 'is-active' : ''}`}
              onClick={() => setDirection('TB')}
              aria-pressed={direction === 'TB'}
            >
              Vertical
            </button>
            <button
              type="button"
              className={`pt-seg-btn ${direction === 'LR' ? 'is-active' : ''}`}
              onClick={() => setDirection('LR')}
              aria-pressed={direction === 'LR'}
            >
              Horizontal
            </button>
          </div>
          <button
            type="button"
            className="pt-btn-ghost"
            onClick={() => runFitView(1.0)}
          >
            Fit view
          </button>
          {hasExpanded && (
            <button
              type="button"
              className="pt-btn-ghost"
              onClick={handleReset}
            >
              Start over
            </button>
          )}
        </div>
      </header>

      <nav className="pt-breadcrumbs" aria-label="Active pathway breadcrumb">
        <ol className="pt-breadcrumb-list">
          {elements.breadcrumbs.map((crumb, idx) => (
            <li key={crumb.id} className="pt-breadcrumb-item">
              {idx > 0 && (
                <span className="pt-breadcrumb-sep" aria-hidden="true">
                  ›
                </span>
              )}
              {crumb.isLast ? (
                <span
                  className={`pt-breadcrumb-current pt-tone-${crumb.tone}`}
                  aria-current="page"
                >
                  {crumb.label}
                </span>
              ) : (
                <button
                  type="button"
                  className="pt-breadcrumb-link"
                  onClick={() => handleBreadcrumbClick(crumb.id)}
                  title={`Jump back to ${crumb.label}`}
                >
                  {crumb.label}
                </button>
              )}
            </li>
          ))}
        </ol>
      </nav>

      {showHintBanner && (
        <div className="pt-hint-banner" role="status">
          <span className="pt-hint-text">
            Tap any card to unlock the next step. Colors show the type of stage.
          </span>
          <button
            type="button"
            className="pt-hint-dismiss"
            onClick={handleDismissHint}
          >
            Got it
          </button>
        </div>
      )}

      <div className="pt-legend" aria-label="Node shape and color legend">
        {LEGEND_ITEMS.map((item) => (
          <span key={item.key} className={`pt-legend-item pt-tone-${item.tone}`}>
            <span className={`pt-legend-swatch swatch-${item.swatch}`} />
            {item.label}
          </span>
        ))}
      </div>

      <div className="pt-canvas-shell">
        <ReactFlow
          nodes={elements.rfNodes}
          edges={elements.rfEdges}
          nodeTypes={pathTreeNodeTypes}
          onNodeClick={handleNodeClick}
          fitView
          fitViewOptions={{ padding: 0.2, minZoom: 0.56, maxZoom: 1.05 }}
          minZoom={0.32}
          maxZoom={1.6}
          nodesDraggable={false}
          nodesConnectable={false}
          elementsSelectable={true}
          zoomOnScroll={true}
          panOnDrag={true}
          proOptions={{ hideAttribution: true }}
        >
          <Background
            variant={BackgroundVariant.Dots}
            gap={24}
            size={1.25}
            color="#d8d0c2"
          />
          <Controls showInteractive={false} position="bottom-left" />
        </ReactFlow>

        <DetailDrawer
          detail={inspectedDetail}
          onClose={() => setInspectedNodeId(null)}
        />
      </div>
    </section>
  );
}

export default function PathTree({ pathId }) {
  return (
    <ReactFlowProvider>
      <PathTreeCanvas pathId={pathId} />
    </ReactFlowProvider>
  );
}

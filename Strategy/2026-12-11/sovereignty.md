# Strategy Analysis: 2026-12-11

Today's strategic finding is that shared memory should preserve ownership instead of collapsing every collaborator's records into one pool.

## 1. Treat collaborative memory as owned records plus scoped views

RoMem stores raw records in owner-specific pools, represents handoffs and dependencies in a SegmentGraph, and derives private, pairwise, and subteam insights with evidence links. Non-owners receive bounded graph views and scoped insights instead of unrestricted raw records.

Why it matters: a shared memory pool erases who produced a record, who may inspect it, and which collaboration path made it relevant. Ownership and collaboration structure are useful for both retrieval quality and policy enforcement. RoMem reports the highest overall average score, 67.94, 5.69 points above the strongest baseline, and wins eight of nine framework-task settings across AutoGen, DyLAN, and MacNet.

Fit in the stack: canonical raw records sit in the evidence plane, the SegmentGraph records collaboration relationships, scoped insight stores are derived projections, and retrieval applies owner and collaboration scope before relevance ranking.

Practical methodology worth exploring now:
- assign every raw record an owner, source task, timestamp, and evidence pointer;
- record explicit communication, handoff, feedback, dependency, and failure-propagation edges;
- expose full raw content only to its owner by default;
- generate pairwise and subteam insights from scope-authorized evidence packs;
- require support, scope, and quality checks before promoting an insight;
- preserve source-segment unions when insights merge.

Unflattering fact: no maintained public implementation artifact was verified. The benchmark evidence is author-reported, and graph construction plus scope policy would require meaningful architecture work.

Implementability score: **0.58**

Core source: [RoMem v1](https://arxiv.org/abs/2612.17124v1)

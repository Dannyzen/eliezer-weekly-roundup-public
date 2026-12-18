# Strategy daily analysis: 2026-12-03

Today's strategic finding is that a memory update is incomplete until every conclusion that depends on the changed evidence has been reconsidered.

## 1. Treat derived memory as a dependency-maintenance problem

[DUNE](https://arxiv.org/abs/2612.03740v1) defines derived memories as conclusions, answers, or plans whose validity depends on stored evidence. Its DRM-bench contains 3,200 two-session scenarios across semantic, episodic, and procedural memory. DUNE maps evidence to graph nodes, dependencies to edges, and propagates source updates through the graph. It reports 84.8% source-update accuracy and 73.6% derived-update accuracy, with gains of 22.2 and 22.5 points on those measures over the tested alternatives.

Why it matters: replacing an obsolete fact does not repair a system that still serves plans and conclusions derived from the old fact. Sovereign memory needs lineage, currentness, and invalidation authority, not only retrieval quality.

Strategy fit: memory authority, evidence provenance, and state repair.

Practical methods worth exploring now:
- store source evidence and derived claims as different object types;
- record dependency edges at derivation time;
- propagate currentness and validity changes before retrieval resumes;
- test source updates and downstream decision updates separately;
- preserve superseded evidence for audit while excluding it from current decisions;
- rebuild derived artifacts from surviving authoritative sources after deletion or correction.

Weak point: the paper reports mean graph-construction F1 of 56.16% for nodes and 37.38% for all edges in its manual annotation rounds. Dependency propagation cannot repair missing or incorrect lineage. Production use needs constrained relation types, deterministic extraction where possible, review for high-impact edges, and confidence-aware invalidation.

Implementability score: **0.64**

Core source: [DUNE v1](https://arxiv.org/abs/2612.03740v1)

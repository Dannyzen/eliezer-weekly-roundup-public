# Strategy Daily Sovereignty: 2026-12-20

Capability continuity depends on explicit qualification authority. Archived code and a successful endpoint are insufficient when applicability, provenance, and intermediate generations can drift.

## 1. Transfer capability through executable qualification contracts

TENET binds each transferable program to a typed six-tuple record, separates computational identity from qualification authority with independent hashes, and gates deployment selection and rollback. Across 1,358,528 simulated robot-arm replays, per-handover continuity gating reduced mid-lineage losses from 419 to 7 across 3,770 tasks that passed at both endpoints.

Why it matters: version history proves that code existed. It does not prove that a selected version remains qualified for the current operating conditions or that every handoff preserved the required behavior.

Strategy fit: capability release, provenance, rollback, and delegated authority.

Implementable now:
- define a typed capability contract with code identity, qualification identity, operating scope, verifier set, dependency versions, and rollback target;
- keep artifact hashes separate from qualification receipts;
- validate every handoff and candidate version, not only lineage endpoints;
- refuse dispatch when operating cues fall outside the qualified scope;
- invalidate derived qualification when source, verifier, environment, or dependency identities change.

Weakest point: the paper provides an extensive simulation study and ancillary material, but no public implementation repository was linked from the arXiv page during this scan. The control pattern is implementable; the reported results remain paper evidence.

Implementability score: **0.57**

Core source: [Executable contracts and version selection v1](https://arxiv.org/abs/2612.29296v1)

## 2. Partial readiness must remain least privilege

Typed preparation state lets a runtime expose source files before dependencies and type checking finish. That speeds useful inspection, but it also creates a policy boundary: source-ready permits reading and planning, while dependency-ready or type-safe status must gate commands that import, build, test, or publish.

Why it matters: partial readiness becomes unsafe when the runtime treats all progress as one authorization bit.

Strategy fit: runtime admission and effect mediation.

Implementable now:
- map every operation to explicit prerequisite capabilities;
- make failed and cancelled capabilities deny dependent operations by default;
- separate informational access from execution and publication authority;
- retain capability-state transitions in the session receipt.

Implementability score: **0.86**

Core source: [agentproto December 19 release](https://github.com/agentproto/ts/releases/tag/release/2026-12-19)

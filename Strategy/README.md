# Strategy

The December 20 daily addendum treats capability as a qualified release object: identity, operating scope, verifier evidence, and rollback remain explicit across handoffs.

## Latest daily findings

### Transfer capability through executable qualification contracts

Summary: TENET separates program identity from qualification authority and validates continuity at every handoff rather than only at lineage endpoints.

Analysis: [Executable qualification contracts](2026-12-20/sovereignty.md#1-transfer-capability-through-executable-qualification-contracts)

Core source: [TENET](https://arxiv.org/abs/2612.29296v1)

Implementable now:
- type code identity, qualification identity, scope, verifiers, dependencies, and rollback
- invalidate qualification when any bound identity changes
- refuse out-of-scope dispatch

Implementability score: **0.57**

### Keep partial readiness least privilege

Summary: source-ready access can permit inspection while dependency, type-check, execution, and publication capabilities remain separately gated.

Analysis: [Partial readiness](2026-12-20/sovereignty.md#2-partial-readiness-must-remain-least-privilege)

Core source: [agentproto December 19 release](https://github.com/agentproto/ts/releases/tag/release/2026-12-19)

Implementable now:
- map operations to prerequisite capabilities
- deny dependent operations after failure or cancellation
- retain capability-state transitions in the session receipt

Implementability score: **0.86**

## Latest weekly findings

### Convert grants into consumable execution leases

Summary: preserve the complete raw call set, verify a typed chain from an explicit grant to one canonical action, reserve capability state, and stop unknown-effect retries.

Analysis: [Consumable execution leases](2026-12-18/sovereignty.md#1-convert-explicit-grants-into-consumable-execution-leases)

Core sources: [CapProof](https://arxiv.org/abs/2612.28569v1), [CallDiff](https://arxiv.org/abs/2612.17987v1)

Implementable now:
- canonical action schemas
- append-only authority ledgers
- one-action sink-checked leases
- effect reconciliation before retry

Implementability score: **0.67**

### Compile least privilege from prerequisites and cumulative state

Summary: semantic tool relevance is insufficient. Compile prerequisite-complete low-risk tool sets and carry spent authority across executor handoffs.

Analysis: [Least-privilege action compilation](2026-12-18/sovereignty.md#2-compile-least-privilege-from-prerequisites-and-cumulative-state)

Core sources: [ClosurePlan](https://arxiv.org/abs/2612.24421v1), [Delegation state](https://arxiv.org/abs/2612.18401v1)

Implementable now:
- typed tool prerequisites, effects, and risk classes
- AND-OR closure before model exposure
- workflow-wide budgets and provenance labels

Implementability score: **0.69**

### Separate request narrative from security judgment

Summary: adversarial issue narratives can suppress review. Run an artifact-centered security pass before the request-aware product review.

Analysis: [Issue-blind security review](2026-12-18/sovereignty.md#3-separate-the-request-narrative-from-security-judgment)

Core source: [AgentTrickster](https://arxiv.org/abs/2612.26660v1)

Implementable now:
- patch-only security review
- independent changed-behavior analysis
- static, regression, exploit-oriented, and human checks

Implementability score: **0.83**

### Parallel work needs validated publication

Summary: isolated workers can be merged safely only when deterministic operations replay against accepted state and changed model inputs invalidate reuse. External effects remain the hard boundary.

Analysis: [Validated publication](2026-12-18/sovereignty.md#4-parallel-work-needs-a-validated-publication-protocol)

Core source: [TMerge](https://arxiv.org/abs/2612.14219v1)

Implementable now:
- isolated workspaces and transaction logs
- deterministic replay against the accepted base
- exact input comparison before model-output reuse
- external effects excluded until reconciliation exists

Implementability score: **0.48**

## Weekly synthesis

[Read the full Friday synthesis](../roundups/2026-12-18.md)

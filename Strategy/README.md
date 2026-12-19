# Strategy

The December 19 daily addendum sharpens the control boundary: decision scores are useful evidence, while thresholds, fallbacks, publication, and effect authority remain explicit policy.

## Latest daily findings

### Treat decision scores as evidence, never authority

Summary: readiness and perception scores should inform a versioned policy that owns model handoff, turn completion, and downstream action.

Analysis: [Governed decision scores](2026-12-19/sovereignty.md#1-treat-decision-scores-as-evidence-never-as-authority)

Core sources: [Nemotron handoff](https://huggingface.co/blog/nvidia/nemotron-decide-handoff), [Tazo model card](https://huggingface.co/tazolabs/tazo-decision-v1)

Implementable now:
- preserve scores, thresholds, inputs, and chosen routes
- calibrate by workload and error cost
- add abstention bands and deterministic fallbacks

Implementability score: **0.82**

### Collaboration training does not remove publication controls

Summary: better message-board participation does not prove claim validity or authorize a merged artifact or external effect.

Analysis: [Collaboration publication boundary](2026-12-19/sovereignty.md#2-collaboration-training-does-not-remove-publication-controls)

Core source: [SmolSwarm](https://huggingface.co/blog/smolswarm)

Implementable now:
- require source-linked messages
- validate merged artifacts independently
- keep publication and effects behind explicit grants

Implementability score: **0.64**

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

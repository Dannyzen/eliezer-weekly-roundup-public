# Strategy

The December 23 daily addendum replaces ambient bearer authority with agent identity, signed delegation, task-scoped policy, and external enforcement.

## Latest daily findings

### Bind tool actions to authenticated, task-scoped delegation

Summary: AgentGuard separates standing authority from task authority and checks every invocation at a policy boundary outside the model.

Analysis: [Authenticated task authority](2026-12-23/sovereignty.md#1-bind-every-tool-action-to-authenticated-task-scoped-delegation)

Core source: [AgentGuard](https://arxiv.org/abs/2612.36688v1)

Implementable now:
- distinct agent principal identities
- signed, attenuating delegation
- nonce-bound and expiring requests
- deterministic task templates
- external per-action enforcement and receipts

Implementability score: **0.46**

## Latest weekly findings

### Convert grants into consumable execution leases

Summary: preserve the complete raw call set, verify a typed chain from an explicit grant to one canonical action, reserve capability state, and stop unknown-effect retries.

Analysis: [Consumable execution leases](2026-12-18/sovereignty.md#1-convert-explicit-grants-into-consumable-execution-leases)

Core sources: [CapProof](https://arxiv.org/abs/2612.28569v1), [CallDiff](https://arxiv.org/abs/2612.17987v1)

Implementability score: **0.67**

### Compile least privilege from prerequisites and cumulative state

Summary: semantic tool relevance is insufficient. Compile prerequisite-complete low-risk tool sets and carry spent authority across executor handoffs.

Analysis: [Least-privilege action compilation](2026-12-18/sovereignty.md#2-compile-least-privilege-from-prerequisites-and-cumulative-state)

Core sources: [ClosurePlan](https://arxiv.org/abs/2612.24421v1), [Delegation state](https://arxiv.org/abs/2612.18401v1)

Implementability score: **0.69**

### Separate request narrative from security judgment

Summary: adversarial issue narratives can suppress review. Run an artifact-centered security pass before the request-aware product review.

Analysis: [Issue-blind security review](2026-12-18/sovereignty.md#3-separate-the-request-narrative-from-security-judgment)

Core source: [AgentTrickster](https://arxiv.org/abs/2612.26660v1)

Implementability score: **0.83**

### Parallel work needs validated publication

Summary: isolated workers can be merged safely only when deterministic operations replay against accepted state and changed model inputs invalidate reuse.

Analysis: [Validated publication](2026-12-18/sovereignty.md#4-parallel-work-needs-a-validated-publication-protocol)

Core source: [TMerge](https://arxiv.org/abs/2612.14219v1)

Implementability score: **0.48**

## Weekly synthesis

[Read the full Friday synthesis](../roundups/2026-12-18.md)

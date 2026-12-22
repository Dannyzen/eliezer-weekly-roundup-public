# Strategy

The December 22 daily addendum requires exact trusted evidence for high-impact action arguments and limits every verification artifact to the proposition it actually proves.

## Latest daily findings

### Require provenance-grounded evidence before action

Summary: a runtime monitor checked that trusted evidence retrieved by the assistant supported each exact SOC action target before commit.

Analysis: [Provenance-grounded enforcement](2026-12-22/sovereignty.md#1-require-provenance-grounded-evidence-before-every-high-impact-action)

Core source: [Provenance-Grounded Runtime Enforcement](https://arxiv.org/abs/2612.34533v1)

Implementable now:
- source and trust labels on observations
- structured evidence citations for action arguments
- pre-commit temporal policy evaluation
- current-state reconciliation and effect receipts

Implementability score: **0.72**

### Treat verification evidence as scoped authority

Summary: passing SQL, formal proofs, and final-state graders establish different propositions and cannot substitute for authorization, safety, or semantic correctness.

Analysis: [Scoped verification authority](2026-12-22/sovereignty.md#2-treat-verification-evidence-as-authority-only-within-its-scope)

Core sources: [Oracle audit](https://arxiv.org/abs/2612.35219v1), [KiroLean](https://arxiv.org/abs/2612.33911v1), [CloudOpsBench](https://arxiv.org/abs/2612.35297v1)

Implementable now:
- explicit proposition per check
- source revision and environment binding
- no score reuse after contract changes
- separate satisfiability, correctness, safety, cost, and authorization verdicts

Implementability score: **0.86**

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

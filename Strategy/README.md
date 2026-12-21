# Strategy

The December 21 daily addendum closes composition gaps: low-authority consumers for agent-written files, grant-backed diffs for policy updates, and explicit noninteractive authority for cron.

## Latest daily findings

### Confine consumers of agent-written files

Summary: project-directory confinement does not protect the later developer process that executes generated modules, build scripts, or hooks with ambient authority.

Analysis: [Write-then-execute control](2026-12-21/sovereignty.md#1-confine-the-consumer-of-agent-written-files)

Core source: [Written Under Policy, Executed Later](https://arxiv.org/abs/2612.30297v1)

Implementable now:
- preserve write provenance
- sandbox build, test, hook, and preview consumers
- promote ambient-authority artifacts through a separate release gate

Implementability score: **0.84**

### Diff policy updates against trusted grants

Summary: compare decisions before and after every policy mutation and reject newly allowed requests that lack a trusted grant.

Analysis: [Authorization drift](2026-12-21/sovereignty.md#2-diff-every-policy-update-against-trusted-grants)

Core source: [AuthDiff](https://arxiv.org/abs/2612.29904v1)

Implementable now:
- maintain a boundary request corpus
- replay after each policy update
- bind every expansion to a grant and receipt

Implementability score: **0.76**

### Give unattended runs a noninteractive authority contract

Summary: nested scheduled work should inherit immediate refusal for actions that require an unavailable human approval.

Analysis: [Unattended authority](2026-12-21/sovereignty.md#3-give-unattended-runs-a-noninteractive-authority-contract)

Core source: [AgentOS 2026.12.20.post1](https://github.com/use-agent-os/agent-os/releases/tag/v2026.12.20.post1)

Implementable now:
- bind interaction mode at root admission
- inherit it through children
- surface denial and sign-in blockers

Implementability score: **0.95**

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

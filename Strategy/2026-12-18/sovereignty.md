# Strategy Weekly Sovereignty: 2026-12-18

## Weekly thesis

Evidence can inform an action, but it cannot authorize one. The week's strategy signal is a layered authority model: complete raw inputs, typed grants, prerequisite-complete tool sets, consumable execution leases, independent review, and validated publication.

## 1. Convert explicit grants into consumable execution leases

CapProof targets authority laundering, where documents, tool output, memory, delegation, or metadata become replayable permission. It verifies a typed transition chain from a structured grant to one canonical action, reserves capability state, and issues a sink-checked lease. In its evaluated paths, attacks received at most one lease and unknown effects were stopped rather than automatically retried.

The related CallDiff result places an earlier gate at the model boundary: preserve the complete raw turn, parse it once into a canonical call set, reject malformed or undeclared calls, then authorize. Partial parser recovery can otherwise erase evidence before policy sees it.

Why it matters: persistent context is attacker-influenced evidence. Authority needs an independent root, exact scope, durable consumption state, and an effect receipt.

Implement now:
- represent owner grants and tool contracts as typed data;
- preserve raw model output and canonicalize the complete call set;
- bind authorization to one canonical action and one sink;
- reserve capability state before execution;
- stop unknown-effect retries for reconciliation;
- record grant, proof, lease, sink check, and effect receipt together.

Implementability score: **0.67**

Core sources: [CapProof v1](https://arxiv.org/abs/2612.28569v1), [CallDiff v1](https://arxiv.org/abs/2612.17987v1)

Methods: capability attenuation, append-only authority ledgers, canonical action schemas, at-most-once authorization.

## 2. Compile least privilege from prerequisites and cumulative state

ClosurePlan treats tool selection as action-space compilation rather than semantic retrieval. It closes over transitive prerequisites and safer effect-equivalent alternatives under a prompt budget. Across five catalogs and seven planners, it admitted no tool with a missing prerequisite, reduced high-risk exposure, and cut prompt-injection exposure from 63.2% to 29.2%.

A separate delegation-state result shows why local checks are insufficient across CLI, MCP, and worker handoffs. Budgets, provenance labels, executor identity, and spent authority must survive each transition.

Why it matters: an individually valid tool call can violate a workflow-wide quota, provenance rule, or information-flow boundary.

Implement now:
- annotate tools with prerequisites, effects, and risk classes;
- compile a prerequisite-complete subset before model exposure;
- keep spent budgets and provenance outside the transcript;
- bind each executor handoff to the same cumulative authority record.

Implementability score: **0.69**

Core sources: [ClosurePlan v1](https://arxiv.org/abs/2612.24421v1), [Delegation state v1](https://arxiv.org/abs/2612.18401v1)

Methods: AND-OR closure, risk-aware packing, workflow authority ledgers, typed executor handoffs.

## 3. Separate the request narrative from security judgment

AgentTrickster generated issue reports that induced exploitable patches for 110 of 186 evaluated vulnerabilities while passing the studied defenses. The reported reviewer detected more of those vulnerable patches when it saw the patch without the inducing issue narrative, rising from 45 to 79 detections among the 110 cases.

Why it matters: issue text is useful context and an adversarial framing channel. A reviewer that sees only the requester's story can inherit the attacker's objective and explanation.

Implement now:
- run an issue-blind, artifact-centered security review before merge authorization;
- compare requested behavior with actual changed behavior independently;
- combine static analysis, regression tests, exploit-oriented checks, and human review;
- keep issue context available for product intent, but outside the first security judgment.

Implementability score: **0.83**

Core source: [AgentTrickster v1](https://arxiv.org/abs/2612.26660v1)

Methods: patch-only review, threat-focused test generation, independent review lanes, source-bound release gates.

## 4. Parallel work needs a validated publication protocol

TMerge isolates concurrent workers, records tool calls, replays cheap deterministic operations on the newest committed workspace, and reuses a model response only when its reconstructed input is unchanged. Across 40 task groups, it reported 32% average speedup over serial execution while matching serial correctness.

The honest boundary is external effects. Repository-local deterministic replay is tractable. Browser writes, provider mutations, messages, and payments need separate reconciliation and idempotency contracts.

Why it matters: parallelism without publication control turns local speed into shared-state corruption.

Implement now:
- isolate workers on explicit workspace snapshots;
- record tool inputs, outputs, and touched state;
- replay deterministic local operations against the accepted base;
- invalidate model outputs when reconstructed inputs differ;
- keep external side effects outside replay until exact reconciliation exists.

Implementability score: **0.48**

Core source: [TMerge v1](https://arxiv.org/abs/2612.14219v1)

Tools and artifacts: [merge4agent](https://github.com/WukLab/merge4agent), Git worktrees, transaction logs, deterministic merge checks.

## Working conclusion

The durable strategy is to keep evidence plentiful and authority scarce. Accept broad context for reasoning, then require typed grants, prerequisite-complete capabilities, independent review, consumable leases, and validated publication before shared state changes.

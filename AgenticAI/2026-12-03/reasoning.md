# AgenticAI daily analysis: 2026-12-03

Today's strongest signal is restraint: make orchestration explicit when parallelism is justified, keep the single-agent baseline when it is not, and persist evented state before distributing execution.

## 1. Compile multi-agent coordination into executable orchestration

[Code as Orchestration](https://arxiv.org/abs/2612.03504v1) expresses each task's coordination as a runtime-executed script covering agent invocation, control flow, and information exchange. When evidence does not support the candidate answer, the system diagnoses the execution trace and regenerates the orchestration script while preserving an evidence-reviewed fact store across rounds.

Why it matters: dynamic delegation is adaptable but difficult to inspect, while fixed workflows are inspectable but brittle. An executable run script makes the current coordination plan reviewable, diffable, and replayable. The fact store keeps evidence provenance and unresolved conflicts separate from the script that decides who does what.

Stack fit: multi-agent orchestration, trace-aware recovery, and evidence-bearing shared state.

Practical methods worth exploring now:
- generate a typed orchestration script before worker execution;
- restrict self-revision to orchestration logic rather than worker evidence;
- preserve reviewed facts with status and provenance across retries;
- bind every script revision to the failure slice that caused it;
- validate generated scripts before granting tools or side-effect authority.

Weak point: the paper's system is architecture-heavy, and generated orchestration code creates a new validation and sandbox boundary. The useful first step is a small typed DSL with read-only workers, deterministic validation, and a hard retry budget.

Implementability score: **0.72**

Core source: [Code as Orchestration v1](https://arxiv.org/abs/2612.03504v1)

## 2. Keep the single-agent baseline until handoffs prove value

[What Survives Preregistered Testing in Multi-Agent Handoffs?](https://arxiv.org/abs/2612.04274v1) ran more than 8,000 workflows across nine models with exact scoring. No interface effect for full-request visibility, structured handoffs, or merger rereading held across task sets. A single agent reading the whole request was the cheapest design for every model and was never dominated on quality and cost.

Why it matters: plausible handoff conventions can look useful on one task set and disappear under replication. Parallelism should earn its coordination cost against a single-context control rather than being treated as the default architecture.

Stack fit: orchestration admission control and deterministic evaluation.

Practical methods worth exploring now:
- require a single-agent cost and quality baseline for every proposed multi-agent workflow;
- preregister exact merge constraints and score them without an LLM judge;
- replicate across task sets before standardizing a handoff interface;
- treat truncation and non-delegation as instrument failures, not agent-quality results;
- use parallel workers only for measured latency, specialization, isolation, or context benefits.

Weak point: the tasks test compositional constraints rather than every reason to delegate. The result supports a fail-closed default, not a universal ban on multi-agent systems.

Implementability score: **0.94**

Core source: [Preregistered multi-agent handoff study v1](https://arxiv.org/abs/2612.04274v1)

## 3. Persist signals before distributing evented agents

[Mastra core 1.87.0](https://github.com/mastra-ai/mastra/releases/tag/%40mastra/core%401.87.0) persists pending and queued agent signals in shared memory storage so a steer or message can reach a run whose next model step executes in another process. The release also adds tenant-aware schedules, an external tick runner, and replay of opaque OpenAI Responses compaction items across tool loops and memory reloads.

Why it matters: an in-memory event channel stops being reliable as soon as workers move across processes. Durable signal state turns steering, queued messages, and schedule ticks into recoverable runtime objects rather than best-effort process-local events.

Stack fit: event-sourced agent runtime, durable waits, and multi-tenant scheduling.

Practical tools and methods worth exploring now:
- shared Postgres-backed pending and taken signal queues;
- idempotent signal consumption tied to thread and run identity;
- restart tests before and after a signal is claimed;
- tenant-scoped schedule storage and an external tick runner;
- opaque provider-state replay guarded by thread identity and retention policy.

Weak point: the release proves a framework implementation surface, not cross-framework semantics. Adopting it directly couples runtime state to Mastra's memory and scheduling contracts.

Implementability score: **0.91**

Core source: [Mastra core 1.87.0 release](https://github.com/mastra-ai/mastra/releases/tag/%40mastra/core%401.87.0)

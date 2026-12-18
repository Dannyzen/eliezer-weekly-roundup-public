# AgenticAI daily analysis: 2026-12-05

There is no Saturday arXiv listing. These findings are verified Friday carry forwards plus a release published inside the trailing 48-hour window. The strongest implementation signal is explicit runtime structure: migration contracts, append-only memory, typed decisions, and durable traces.

## 1. Coordinate repository migrations through a transform contract

[Compose](https://arxiv.org/abs/2612.06202v1) coordinates coding agents across repositories while keeping the migration goal and constraints in a structured transform contract. It captures each repository revision, change set, validation evidence, review decision, and iteration status as separate objects. Across ten historical open-source migrations, six met all core requirements in the first iteration and review feedback completed the other four. In a Microsoft parser SDK migration across 350 repositories, 285 passed build and corpus regression checks on the first iteration and two more iterations completed the migration.

Why it matters: multi-repository work fails when a coordinator loses the global obligation set or reviewers receive hundreds of unrelated patches. Compose groups 4,036 edit occurrences into 11 recurring edit groups, which makes review and feedback reusable across repositories.

Stack fit: coding-agent control plane, contract-driven orchestration, validation evidence, and review aggregation.

Practical methods worth exploring now:
- freeze a transform contract before dispatch;
- bind each repository run to an exact revision;
- store validation results separately from review decisions;
- cluster recurring edits for cross-repository review;
- carry approved feedback into later iterations without erasing earlier evidence.

Artifact status: [microsoft/compose](https://github.com/microsoft/compose) resolves with a populated public tree and a buildable .NET 10 CLI. Its README says it is an unsupported research project and is not actively maintained. No external code was cloned or executed in this scan.

Implementability score: **0.78**

Core source: [Compose v1](https://arxiv.org/abs/2612.06202v1)

## 2. Make memory writes deterministic and independently auditable

[LongMemOS](https://arxiv.org/abs/2612.04831v1) separates append-only ingestion from retrieval and optional asynchronous consolidation. The write path uses no LLM, learned embedding, or network call. It records monotonic sequence numbers, digest verification, scope filtering, supersession chains, and an encrypted local store. The paper reports 10,957 item evaluations across five public benchmarks, including 477 of 500 on LongMemEval-S and 462 of 500 on LongMemEval-M.

Why it matters: an agent memory store should preserve raw events before abstraction. Deterministic ingestion makes later summaries, embeddings, and graphs rebuildable rather than authoritative.

Stack fit: memory systems, event-sourced state, provenance, offline operation, and scoped retrieval.

Practical methods worth exploring now:
- append raw turns with stable sequence numbers and hashes;
- keep source events canonical and indexes rebuildable;
- represent supersession explicitly instead of rewriting history;
- pre-filter by tenant and scope before retrieval;
- adopt the OpenAPI contract and run independent benchmark fixtures before trusting headline scores.

Artifact status: the [public audit kit](https://github.com/LongmemOS/longmemos-benchmarks) and [UAMP v0.2 specification](https://github.com/LongmemOS/uamp-spec) resolve with populated trees. The protocol and audit artifacts are inspectable. The production engine and reported scores were not independently reproduced in this read-only scan.

Implementability score: **0.64**

Core source: [LongMemOS v1](https://arxiv.org/abs/2612.04831v1)

## 3. Treat typed decisions and durable traces as runtime primitives

[Vercel AI SDK 7.1](https://github.com/vercel/ai/releases/tag/ai%407.1.0) adds harness adapters, typed choice and score decisions, steering at step boundaries, deferred tool discovery, sandboxed code mode, bounded tool concurrency, streaming failure controls, and `WorkflowAgent.generate()` with durable OpenTelemetry spans across suspension and resumption.

Why it matters: these are control-plane primitives, not convenience wrappers. Typed decisions can be logged and calibrated. Deferred tools reduce prompt surface. Step-boundary steering preserves a visible history. Durable traces retain original timestamps across waits and resumes.

Stack fit: harness architecture, tool discovery, model routing, durable execution, and observability.

Practical methods worth exploring now:
- use typed boolean or score decisions only with calibrated thresholds;
- defer large tool catalogs and preserve the selected definition set;
- bind bash execution to an explicit sandbox session;
- test steering, cancellation, retry, and resume as separate state transitions;
- preserve one trace identity across workflow suspension and resumption.

Artifact status: the stable release was published on 2026-12-03 at 20:32 UTC. The public repository and release assets resolve. This scan inspected metadata and release notes only.

Implementability score: **0.93**

Core source: [Vercel AI SDK 7.1 release](https://github.com/vercel/ai/releases/tag/ai%407.1.0)

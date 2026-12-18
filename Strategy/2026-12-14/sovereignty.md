# Strategy Daily Sovereignty: 2026-12-14

Scope note: arXiv's Monday, December 14 listing is the first batch since Friday. Both papers below were submitted Friday, December 11 and first listed Monday. Their PDFs and HTML were inspected as documents. No external source was cloned, installed, built, imported, or executed.

## 1. Authorize the complete emitted tool-call turn

CallDiff identifies a parser-boundary failure before policy evaluation. Serving parsers can drop undeclared or malformed calls while forwarding an allowed companion, so a whole-turn authorization gate never sees the complete proposal it claims to approve.

The paper audits 42 SGLang 0.5.23 detector classes and an 11-parser matrix. Fixed-byte replay isolates parser-hop loss in 24 of 24 SGLang records and zero of 24 vLLM records. Token-boundary fuzzing finds 1,023 divergences across 1,356 SGLang streams. In malformed and duplicate-key cases, selected parsers fail open on up to 10 of 12 tests, while the proposed total fail-closed recognizer records zero fail-open commits across those 12 cases, preserves four of four benign writes, and stays invariant across 16 of 16 streaming cases.

Why it matters: authorization cannot be stronger than the recognizer feeding it. A policy engine that sees only filtered calls can approve an incomplete representation of the model's proposed transaction.

Fit in the stack: the raw-output recognizer below tool authorization and above model serving.

Implementable now:
- capture raw model bytes before tool filtering;
- parse the full turn with one total recognizer;
- reject the whole turn on unknown declarations, malformed blocks, duplicate keys, or stream and non-stream disagreement;
- authorize only the canonical complete call set;
- bind raw digest, parsed call set, policy decision, and effects in one receipt;
- fuzz token boundaries and compare streaming with fixed-byte replay.

Artifact status: paper and HTML inspected. No public implementation repository was confirmed in this run.

Evidence caveat: this is a single-author preprint centered on specific parser versions and a SQLite transaction harness. Independent replication across providers and current parser releases is still needed.

Implementability score: **0.72**

Core source: [CallDiff v1](https://arxiv.org/abs/2612.17987v1)

## 2. Carry cumulative authority state across CLI and MCP boundaries

How Much Delegation State Must Language Model Agents Carry asks what must survive when an agent moves between local CLI execution and remote MCP services. Per-call operating-system and token checks can each pass while the combined workflow violates a user quota or lets untrusted input influence an effect.

The monitor carries cumulative quota use and labels on private or untrusted inputs while applying each executor's own permissions only during its call. For four independent recipient quotas, the minimum distinguishable handoff state grows from 5 states with no post-return steps to 41 with one and 626 with four. The authors confirm predicted partitions in 728 uniform-quota and 7,680 restricted-return configurations. In replays of 97 AgentDojo tasks, permanently retaining each executor's restrictions blocked both schedules on 28 tasks, while scoping restrictions to each call preserved both schedules on all 28.

Why it matters: neither endpoint authorization nor a prose summary can represent cumulative authority. Cross-tool workflows need deterministic state for what has already been spent, what data influenced the action, and what future effects remain allowed.

Fit in the stack: the execution-control ledger carried across local and remote executor handoffs.

Implementable now:
- assign one workflow identity across CLI and MCP calls;
- track per-recipient budgets and cumulative use outside the model transcript;
- attach private and untrusted provenance labels to inputs and derived objects;
- apply executor-local permissions only during that executor's call;
- evaluate the proposed effect against cumulative workflow state;
- retain handoff-state and effect receipts for replay.

Artifact status: the paper says a replication package contains code and records, but no public package URL was confirmed from the primary pages in this run. Treat the artifact as claimed only.

Evidence caveat: the formal state growth assumes independent recipient quotas and no access to earlier records. Real policies may compress differently, but a trusted ledger remains necessary.

Implementability score: **0.58**

Core source: [Delegation State Across CLI and MCP Calls v1](https://arxiv.org/abs/2612.18401v1)

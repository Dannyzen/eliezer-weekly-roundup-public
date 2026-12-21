# AgenticAI

The December 21 daily addendum uses narrow mechanisms: exact sparse retrieval for rare memory identifiers and a fail-closed interaction contract for unattended work.

## Latest daily findings

### Add exact sparse retrieval to conversational memory

Summary: rare-token postings can recover source sessions that embedding-only retrieval blurs, without retrieval training or query-time GPU use.

Analysis: [IMPRINT retrieval](2026-12-21/reasoning.md#1-add-exact-sparse-retrieval-to-conversational-memory)

Core source: [IMPRINT](https://arxiv.org/abs/2612.30095v1)

Implementable now:
- maintain IDF-weighted token-to-session postings
- fuse sparse and dense candidates
- test rare identifiers separately from paraphrase recall

Implementability score: **0.81**

### Fail closed when unattended approval is impossible

Summary: scheduled runs should refuse unreachable approvals immediately across nested workers and expose active work and identity blockers in one operator surface.

Analysis: [Unattended approval contract](2026-12-21/reasoning.md#2-make-unattended-approval-behavior-fail-closed-and-visible)

Core source: [AgentOS 2026.12.20.post1](https://github.com/use-agent-os/agent-os/releases/tag/v2026.12.20.post1)

Implementable now:
- type runs as attended or unattended
- inherit the interaction contract through children
- emit explicit denial and blocker receipts

Implementability score: **0.95**

## Latest weekly findings

### Runtime stability needs direct contracts

Summary: detect harness progress, grade delivered browser content, and admit inference sessions below calibrated all-miss capacity.

Analysis: [Runtime stability contracts](2026-12-18/reasoning.md#1-runtime-stability-needs-progress-delivery-and-capacity-contracts)

Core sources: [Self-Induced Livelock](https://arxiv.org/abs/2612.29384v1), [LexBench-Web-Fetch](https://arxiv.org/abs/2612.28703v1), [Prefix-Cache Thrashing](https://arxiv.org/abs/2612.29390v1)

Implementable now:
- typed progress events and compaction-epoch guards
- Webstone plus private content-delivery acceptance tasks
- all-miss throughput calibration and per-pool session caps

Implementability score: **0.95**

### Memory integrity begins before retrieval

Summary: prove host-event occurrence and support-gated admission before tuning retrieval or claiming lossless memory.

Analysis: [Memory integrity](2026-12-18/reasoning.md#2-memory-integrity-begins-before-retrieval)

Core sources: [Memory Occurrence Integrity](https://arxiv.org/abs/2612.25039v1), [ADMIT](https://arxiv.org/abs/2612.18217v1)

Implementable now:
- occurrence identities and lifecycle fixtures
- bidirectional transcript-store reconciliation
- separate tentative output and reusable memory types
- evidence-bound memory-write receipts

Implementability score: **0.87**

### Reusable capability should carry regression evidence

Summary: compiled tools should retain verified source instances, replay suites, applicability conditions, deterministic predicates, and primitive fallbacks.

Analysis: [Proof-carrying capability](2026-12-18/reasoning.md#3-reusable-capability-should-carry-its-regression-evidence)

Core sources: [ExperienceCompiler](https://arxiv.org/abs/2612.22033v1), [Programmatic Inference](https://huggingface.co/blog/ibm-research/programmatic-inference)

Implementable now:
- immutable verified instances
- replay-on-revision gates
- Mellea-style typed requirements and bounded repair
- predicate outcomes retained in traces

Implementability score: **0.62**

### Specialization must beat a simpler control

Summary: use bounded decision calls, equal-budget multi-agent baselines, and separate skill routing, adherence, and verification measures.

Analysis: [Controlled specialization](2026-12-18/reasoning.md#4-specialization-earns-its-place-through-controlled-evidence)

Core sources: [GitHub decision models](https://github.blog/changelog/2026-12-12-decision-models-in-github-copilot-cli-and-sdk/), [Hugging Face swarm evaluation](https://huggingface.co/blog/training-swarms-part-2), [Skill usefulness evaluation](https://arxiv.org/abs/2612.26833v1)

Implementable now:
- shadow routing evaluations
- solo, vote, hidden-message, and visible-message ladders
- per-skill procedure and requirement coverage traces

Implementability score: **0.74**

## Weekly synthesis

[Read the full Friday synthesis](../roundups/2026-12-18.md)

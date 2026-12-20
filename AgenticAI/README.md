# AgenticAI

The December 20 daily addendum favors architectural restraint: optimize one agent first, value memory by downstream decisions, and expose runtime preparation as typed capability state.

## Latest daily findings

### Optimize one agent before multiplying it

Summary: modern backbones matched or beat the tested multi-agent systems under comparable test-time compute, often with lower cost and latency.

Analysis: [Single-agent control](2026-12-20/reasoning.md#1-optimize-one-agent-before-adding-more-agents)

Core source: [controlled SAS and MAS comparison](https://arxiv.org/abs/2612.28759v1)

Implementable now:
- keep a compute-matched single-agent baseline
- measure success, cost, latency, duplication, and integration failures
- admit subagents only for measured mechanism-level gains

Implementability score: **0.92**

### Value memory by downstream decisions

Summary: trajectory-grounded valuation estimates whether delivered memory changes downstream utility and reports evidence sufficiency.

Analysis: [Decision-value memory](2026-12-20/reasoning.md#2-value-memory-by-downstream-decision-contribution)

Core source: [Value-aware Memory](https://arxiv.org/abs/2612.29081v1)

Implementable now:
- link memory delivery to the next action and verifier result
- estimate value inside bounded workflow families
- retain reliability beside learned value

Implementability score: **0.64**

### Expose preparation as typed capability state

Summary: source checkout, dependencies, and type checking can progress independently while commands wait for the exact capability they require.

Analysis: [Typed preparation state](2026-12-20/reasoning.md#3-expose-preparation-as-typed-capability-state)

Core source: [agentproto December 19 release](https://github.com/agentproto/ts/releases/tag/release/2026-12-19)

Implementable now:
- model readiness per capability
- bind commands to explicit prerequisites
- preserve failure and cancellation receipts

Implementability score: **0.88**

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

# AgenticAI

The December 19 daily addendum shows a move toward bounded control specialization: train against the real harness, score narrow decisions, and measure collaboration separately from solo ability.

## Latest daily findings

### Harness adapters should optimize cost per solved task

Summary: one Qwen4 adapter spans three Pi reasoning levels and is evaluated by task success plus output tokens per solved attempt.

Analysis: [Harness-conditioned post-training](2026-12-19/reasoning.md#1-train-the-model-inside-the-harness-and-grade-cost-per-solved-task)

Core sources: [article](https://huggingface.co/blog/qwen4-harness-adapters), [model card](https://huggingface.co/harness-hub/Qwen4-35B-A3B-pi-adapted)

Implementable now:
- score cost per solved task by effort level
- evaluate checkpoints inside the production harness
- shadow the released adapter against the base model

Implementability score: **0.72**

### Dedicated decision models make control measurable

Summary: Nemotron handoff readiness and Tazo audio decisions produce bounded scores for model routing and voice-agent control.

Analysis: [Dedicated decision models](2026-12-19/reasoning.md#2-put-narrow-control-decisions-into-dedicated-scoring-models)

Core sources: [Nemotron handoff](https://huggingface.co/blog/nvidia/nemotron-decide-handoff), [Tazo audio decision model](https://huggingface.co/blog/tazolabs/introducing-tazo-decision-v1-an-open-audio-decisio)

Implementable now:
- shadow readiness scores beside current routes
- calibrate thresholds on representative workloads
- use abstention bands and safe fallbacks

Implementability score: **0.70**

### Collaboration behavior needs its own training and controls

Summary: SmolSwarm improves team performance through collaboration-specific self-distillation, while ordinary solo fine-tuning harms team behavior in the reported comparison.

Analysis: [Collaboration self-distillation](2026-12-19/reasoning.md#3-train-collaboration-behavior-then-keep-the-equal-budget-control)

Core source: [SmolSwarm](https://huggingface.co/blog/smolswarm)

Implementable now:
- preserve equal-budget solo and voting controls
- measure silent agents and message use
- train from source-linked or deterministically graded collaboration

Implementability score: **0.46**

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

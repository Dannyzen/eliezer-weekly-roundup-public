# AgenticAI

The December 23 daily addendum treats changing user intent, memory conflicts, and interacting requirements as first-class harness state.

## Latest daily findings

### Test dynamic users, not cooperative scripts

Summary: seven human-grounded user dynamics reduced task success by 7.97 to 14.95 points, while 71.0% to 91.8% of successful runs still contained local failures.

Analysis: [Dynamic user-state evaluation](2026-12-23/reasoning.md#1-evaluate-tool-agents-against-users-who-revise-verify-and-withhold-approval)

Core source: [Human-Grounded User Dynamics](https://arxiv.org/abs/2612.36176v1)

Implementable now:
- explicit user-state fields
- scripted constraint revision and verification requests
- turn-level checks separate from final outcomes
- τ²-bench as the public harness base

Implementability score: **0.86**

### Repair memory conflicts on write

Summary: BeliefGraph detects cross-topic conflicts before retrieval, applies a team contract, and records durable resolution separately from serving and answering.

Analysis: [Write-time conflict repair](2026-12-23/reasoning.md#2-repair-memory-conflicts-when-facts-are-written)

Core source: [BeliefGraph](https://arxiv.org/abs/2612.36217v1)

Implementable now:
- current-state plus append-only evidence
- explicit dependency tags
- deterministic same-author supersession
- human review for multi-author disagreement

Implementability score: **0.64**

### Verify interactions between requirements

Summary: DeepSWE-Pro found that patches can pass individual behavior checks while violating constraints shared across those behaviors.

Analysis: [Interdependent requirement verification](2026-12-23/reasoning.md#3-test-interacting-requirements-not-only-isolated-behaviors)

Core source: [DeepSWE-Pro](https://arxiv.org/abs/2612.37611v1)

Implementable now:
- requirement dependency graphs
- joint consistency and atomicity verifiers
- requirement-level and strict-task scores
- trajectory-based failure localization

Implementability score: **0.78**

## Latest weekly findings

### Runtime stability needs direct contracts

Summary: detect harness progress, grade delivered browser content, and admit inference sessions below calibrated all-miss capacity.

Analysis: [Runtime stability contracts](2026-12-18/reasoning.md#1-runtime-stability-needs-progress-delivery-and-capacity-contracts)

Core sources: [Self-Induced Livelock](https://arxiv.org/abs/2612.29384v1), [LexBench-Web-Fetch](https://arxiv.org/abs/2612.28703v1), [Prefix-Cache Thrashing](https://arxiv.org/abs/2612.29390v1)

Implementability score: **0.95**

### Memory integrity begins before retrieval

Summary: prove host-event occurrence and support-gated admission before tuning retrieval or claiming lossless memory.

Analysis: [Memory integrity](2026-12-18/reasoning.md#2-memory-integrity-begins-before-retrieval)

Core sources: [Memory Occurrence Integrity](https://arxiv.org/abs/2612.25039v1), [ADMIT](https://arxiv.org/abs/2612.18217v1)

Implementability score: **0.87**

### Reusable capability should carry regression evidence

Summary: compiled tools should retain verified source instances, replay suites, applicability conditions, deterministic predicates, and primitive fallbacks.

Analysis: [Proof-carrying capability](2026-12-18/reasoning.md#3-reusable-capability-should-carry-its-regression-evidence)

Core sources: [ExperienceCompiler](https://arxiv.org/abs/2612.22033v1), [Programmatic Inference](https://huggingface.co/blog/ibm-research/programmatic-inference)

Implementability score: **0.62**

### Specialization must beat a simpler control

Summary: use bounded decision calls, equal-budget multi-agent baselines, and separate skill routing, adherence, and verification measures.

Analysis: [Controlled specialization](2026-12-18/reasoning.md#4-specialization-earns-its-place-through-controlled-evidence)

Core sources: [GitHub decision models](https://github.blog/changelog/2026-12-12-decision-models-in-github-copilot-cli-and-sdk/), [Hugging Face swarm evaluation](https://huggingface.co/blog/training-swarms-part-2), [Skill usefulness evaluation](https://arxiv.org/abs/2612.26833v1)

Implementability score: **0.74**

## Weekly synthesis

[Read the full Friday synthesis](../roundups/2026-12-18.md)

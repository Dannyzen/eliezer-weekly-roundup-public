# AgenticAI

The December 22 daily addendum makes verification a first-class system component: audit the oracle, model narrow harness invariants, and grade operational agents on final state, safety, and cost.

## Latest daily findings

### Audit the oracle before trusting the benchmark

Summary: 174 of 649 public EnterpriseOps-Gym tasks were excluded after execution-grounded review, and audited-cohort scoring moved every evaluated pass rate.

Analysis: [Oracle audit](2026-12-22/reasoning.md#1-audit-the-oracle-before-trusting-the-benchmark)

Core source: [Testing the Test Oracles of Enterprise Agents](https://arxiv.org/abs/2612.35219v1)

Implementable now:
- satisfiability runs for every retained task
- assertion mutation and verdict sensitivity analysis
- trace-backed score recomputation
- public reproducibility artifact

Implementability score: **0.92**

### Turn harness invariants into executable contracts

Summary: KiroLean combines narrow Lean state-machine models, differential tests, and counterexample replay to expose context, concurrency, permission, persistence, and cancellation defects.

Analysis: [Executable harness contracts](2026-12-22/reasoning.md#2-turn-harness-invariants-into-executable-contracts)

Core source: [KiroLean](https://arxiv.org/abs/2612.33911v1)

Implementable now:
- model one narrow invariant at a time
- replay counterexamples against runtime code
- bind fixes to model and regression receipts

Implementability score: **0.58**

### Grade final state, safety, and cost together

Summary: CloudOpsBench found unsafe actions in 18% of passing attempts and final checks in only 9% of failed attempts.

Analysis: [Operational acceptance](2026-12-22/reasoning.md#3-grade-final-state-safety-and-cost-together)

Core source: [CloudOpsBench](https://arxiv.org/abs/2612.35297v1)

Implementable now:
- scope-complete environment discovery
- independent final-state grading
- unsafe-action and cost traces
- contract-matched final checks

Implementability score: **0.74**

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

# AgenticAI Daily Analysis: 2026-12-23

## Thesis

Agent evaluation needs to test how state changes across turns and across requirements. Cooperative users, isolated checks, and retrieval-only memory benchmarks all hide failures that appear when constraints move, behaviors interact, or stored beliefs conflict.

## 1. Evaluate tool agents against users who revise, verify, and withhold approval

Human-Grounded User Dynamics defines a six-dimensional interaction state and seven fixed-goal dynamics for tool-agent evaluation. Adding those dynamics to τ³-bench reduced task success across five agents by 7.97 to 14.95 percentage points. More importantly, 71.0% to 91.8% of runs that still completed the final task contained at least one local interaction failure.

### Why it matters

A final-state pass can conceal a bad journey. An agent may complete a booking while ignoring a revised constraint, skipping requested verification, or acting before the user grants approval. These failures matter in production because user intent is a moving state, not a static prompt.

### Fit in the stack

This belongs in the evaluation harness. The harness should model user state transitions, emit turn-level assertions, and preserve final outcome grading as a separate layer.

### Implementable now

- Extend a τ²-bench style simulator with explicit user-state fields.
- Add scripted dynamics for constraint revision, concern, verification requests, and withheld approval.
- Grade local policy failures separately from final task completion.
- Replay production-derived interaction patterns after privacy review.

Artifact status: the paper does not link a dedicated public implementation. The underlying τ²-bench repository resolves and was inspected read-only.

Implementability score: **0.86**

Core source: [Human-Grounded User Dynamics v1](https://arxiv.org/abs/2612.36176v1)

Supporting tool: [sierra-research/tau2-bench](https://github.com/sierra-research/tau2-bench)

## 2. Repair memory conflicts when facts are written

BeliefGraph treats long-term memory as governed state. A write-time conflict doctor follows links between topic pages, proposes conflicting facts, and lets deterministic code apply a team contract. The evaluation separates conflict detection, durable resolution, serving, and final answering. On its single-person development set, it detected 30 of 30 planted conflicts, repaired 27, and served only the corrected value in 26. On a separate two-person set, it retired no fact without a recorded decision.

### Why it matters

Retrieval quality cannot repair a store that still marks incompatible beliefs as current. Shared agent memory needs explicit conflict policy, provenance, supersession, and human escalation before retrieval.

### Fit in the stack

This is a write-path memory control layer above raw storage and below retrieval. It complements append-only evidence by maintaining a governed current-state view.

### Implementable now

- Keep current truth and append-only evidence as separate fields.
- Link governed topics through explicit dependency tags.
- Run conflict checks on write, before any user query.
- Apply deterministic same-author supersession rules.
- Preserve multi-author disagreement until a person or named owner decides.
- Measure detect, resolve, serve, and answer as distinct stages.

Artifact status: no dedicated public implementation repository was linked or found. The paper describes an implementation over gbrain and provides enough structure for a bounded prototype.

Implementability score: **0.64**

Core source: [BeliefGraph v1](https://arxiv.org/abs/2612.36217v1)

Supporting repository: [garrytan/gbrain](https://github.com/garrytan/gbrain)

## 3. Test interacting requirements, not only isolated behaviors

DeepSWE-Pro contains 227 original tasks across 94 repositories and 22 languages. Its tasks have broader functional scope and deeper dependency structure than DeepSWE. The best pass@1 among nine frontier models was 49.78%. Trajectory review found patches that passed checks for individual behaviors while violating constraints shared across those behaviors.

### Why it matters

A suite of green feature checks can miss atomicity, compatibility, consistency, and recovery failures at the seams. Long-horizon coding evaluation should bind tests to requirement dependencies and shared constraints.

### Fit in the stack

This belongs in the coding-agent harness and acceptance contract. Requirement graphs should drive both task design and joint verification.

### Implementable now

- Decompose specifications into functional units and dependency edges.
- Name shared constraints across multiple units.
- Add joint verifiers for consistency, failure atomicity, recovery, and backward compatibility.
- Report requirement-level completion separately from strict task success.
- Retain trajectories for failure localization.

Artifact status: the paper claims release of the benchmark, verifiers, and container images. A dedicated DeepSWE-Pro public repository was not discoverable in this scan. The public DeepSWE repository resolves but currently describes the earlier 113-task benchmark.

Implementability score: **0.78**

Core source: [DeepSWE-Pro v1](https://arxiv.org/abs/2612.37611v1)

Related repository: [datacurve-ai/deep-swe](https://github.com/datacurve-ai/deep-swe)

## Practical cut

Build the user-dynamics checks first because they can reuse a public harness. Add requirement interaction checks to coding-agent acceptance next. Prototype write-time memory conflict repair only in a bounded domain with a clear owner and review queue.

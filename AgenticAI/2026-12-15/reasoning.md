# AgenticAI Daily Analysis: 2026-12-15

## Thesis

The strongest implementation signal is compilation with evidence: reusable tools should stay linked to verified executions, discovery should follow unmet execution dependencies, and generated programs should carry executable checks.

## 1. Compile experience into tools linked to regression instances

ExperienceCompiler stores each solved request with its initial state, executable trace, and verified final state, then compiles related instances into parameterized tools. Every revision is replayed against the instances behind that tool, and applicability conditions come from the same evidence.

Why it matters: prose memory loses executable detail, while a synthesized tool without linked examples can silently break old callers or run outside its proven scope. The paper reports more than 50 percentage points of improvement from verified code over prose summaries in cross-model transfer. Compiled tools matched raw-code accuracy with 38.5% to 72.5% fewer completion tokens. Incremental revision reproduced all 47 linked GLM-5.3 instances, versus 30 for matched-budget recompilation.

Stack fit: experience memory, skill compilation, regression testing, and runtime applicability routing.

Implementable now:
- store request, starting state, trace, verifier, and accepted final state as one immutable instance;
- compile only clusters with resettable, replayable environments;
- replay every linked instance before publishing a revision;
- derive applicability cues from the linked instance set;
- route outside-scope requests back to primitive tools;
- separate completion-token savings from total library-building cost.

Artifact status: the paper links a repository and dataset, but both returned 404 during this run. The project page is public and states that code and data links will remain absent until public access is confirmed.

Implementability score: **0.62**

Core source: [ExperienceCompiler v1](https://arxiv.org/abs/2612.22033v1)

Project page: [Grounding Agent Experience in Verified Instances](https://our0boros.party/projects/experiencecompiler/)

## 2. Let execution dependencies choose the next tool target

ActiveTool identifies a gap between exposing an unmet prerequisite and letting that prerequisite govern acquisition. When models saw the prerequisite frontier but retained target discretion, they selected an on-frontier capability in at most 20% of decisions. Explicit instruction reached 77%. Replacing model-discretionary target selection with a dependency model raised PlanBench-XL completion from 8.3% to 56.7%, while the full ToolDerive system reached 70.7% versus 17.3% for BRIA.

Why it matters: semantic similarity is weak when the missing tool produces an intermediate value whose description is distant from the user goal. Tool retrieval should begin from the stalled typed execution state.

Stack fit: capability discovery, tool routing, and execution planning.

Implementable now:
- expose typed inputs and outputs for every admitted tool;
- detect the exact unmet input when execution stalls;
- retrieve a producer for that input instead of paraphrasing the original request;
- log target selection separately from query rendering and retrieval success;
- cap retrieval attempts and return a typed unresolved dependency;
- test target adherence before full task completion.

Artifact status: no public implementation artifact was confirmed. The method is paper-backed.

Implementability score: **0.68**

Core source: [ActiveTool v1](https://arxiv.org/abs/2612.22756v1)

## 3. Generate self-verifying programs for constrained requests

IBM Research's Programmatic Inference uses a program generator to turn a request into a Python program containing model calls, executable checks, and repair logic. A separate executor runs the model calls. The demonstration uses Granite 4.1 and the open-source Mellea library.

Why it matters: many failures are mechanically checkable, such as length limits, ordering, arithmetic consistency, required fields, and cross-section agreement. Encoding these checks in a generated program keeps deterministic validation outside the model's prose judgment.

Stack fit: structured prompting, deterministic verification, repair loops, and harness architecture.

Implementable now:
- generate typed programs only inside a restricted library and execution surface;
- distinguish deterministic predicates from semantic model-graded requirements;
- bound repair attempts and record every failed predicate;
- compare direct prompting, sampled alternatives, and check-guided repair on the same tasks;
- retain generated program, model calls, predicate outcomes, and final result as one trace.

Evidence caveat: the publication is an IBM and Hugging Face technology demonstration. Its benchmark results are first-party evidence. Mellea is public, Apache-2.0, and was inspected read-only; no external code was executed.

Implementability score: **0.88**

Core source: [Programmatic Inference](https://huggingface.co/blog/ibm-research/programmatic-inference)

Repository: [generative-computing/mellea](https://github.com/generative-computing/mellea)

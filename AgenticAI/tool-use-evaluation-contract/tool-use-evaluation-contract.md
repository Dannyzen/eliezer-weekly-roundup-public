# Tool-Use Evaluation Contract

Last updated: 2026-12-02

Primary layer: AgenticAI / evaluation and harness architecture

Implementability score: **0.84**

## Overview

MultiVerse is the strongest agent-systems finding of the week because it turns tool-use evaluation from a single success score into a contract over the whole execution system. The benchmark evaluates the same tasks across 12 models, a bare loop, and four end-user harnesses, including Hermes. It scores four settings: single-turn task completion, behavioral instructions, multi-turn clarification, and clarification combined with behavioral instructions.

The paper reports 71,280 scored attempts across 396 validation tasks, five harnesses, and three runs. The tasks simulate 35 services and 809 tools in deterministic, resettable environments. The strongest model and harness pair reached 70.0% mean success. No harness was consistently best. End-user harnesses averaged 0.05 percentage points below the bare harness, while individual model, harness, and setting combinations produced material gains and losses.

The durable conclusion is direct:

> An agent result is trustworthy only when the evaluator can distinguish world-state correctness, behavioral compliance, clarification quality, harness effects, stochastic variation, and infrastructure failure.

This won the week over training-free delegation, Freehand, CUGA, and AWS Greenlight. Those findings each improve one layer: cost, harness minimalism, harness configuration, or policy assurance. MultiVerse provides the measurement surface needed to decide whether any of those interventions actually helped.

## Core innovation

MultiVerse combines six evaluation dimensions that are usually separated or omitted.

### 1. Verify service state independently of the final answer

The evaluator checks the simulated services after execution. A fluent response cannot hide a missing or incorrect side effect. This is the right default for email, calendar, CRM, billing, file, and workflow agents.

### 2. Grade behavioral instructions separately from task completion

In the instruction-bearing settings, 30.6% of failed attempts met the outcome requirements while violating instructions about how the task should be carried out. Completion and compliance are separate release gates.

### 3. Make clarification a scored capability

Some tasks require information held only by the user. In the multi-turn setting, 29.5% of attempts ended after one turn without asking for needed information. The benchmark treats asking a necessary question as part of task competence rather than as conversational style.

### 4. Cross model identity with harness identity

Every evaluated model runs under the same bare harness and each end-user harness. The full grid exposes interactions that a model-only leaderboard hides. In the paper, task outcomes differed between the bare harness and an end-user harness in 24.7% of matched comparisons. Repeated runs of the same model, harness, and task differed in 21.7% of comparisons. Harness effects must therefore be interpreted against ordinary rerun variation.

### 5. Isolate infrastructure errors from agent errors

Provider quotas, environment failures, harness integration defects, simulator failures, and verifier failures are classified separately and rerun after repair. An outage does not become a model failure, and a broken adapter does not become a product-quality claim.

### 6. Publish inspectable task worlds and evaluation machinery

The v1.0.0 release includes the evaluator, simulated services, 396 validation tasks, and all five harness integrations. The dataset publishes queries, environment configuration, verification rules, gold trajectories, task properties, and contamination canaries. Hermes has an explicit adapter and container recipe.

## Why it matters

Most agent evaluations collapse several questions into one number:

- Did the requested state change happen?
- Did the agent obey process and communication constraints?
- Did it ask for missing information?
- Did the harness help or interfere?
- Was the result stable across reruns?
- Did the system fail because of the agent or the infrastructure?

That collapse creates bad product decisions. A team can promote a harness that produces cleaner prose while committing the wrong side effect, reject a model because the provider rate-limited the run, or celebrate a completed task that violated a user constraint.

MultiVerse matters because it makes the evaluation object explicit. The unit is not the final answer. The unit is a versioned model, harness, task world, user interaction, trajectory, verifier set, and infrastructure status.

The weakest point is realism. The services are simulated, harness-native capabilities are restricted, and evaluated harnesses are patched and pinned for compatibility. The paper also notes that its controlled user simulator covers clarification rather than the full range of human collaboration. Those limits are survivable because the benchmark should be adopted as a contract pattern, not treated as proof that one leaderboard rank predicts production performance. The guardrail is to recreate the same layered evaluation shape with Danny's actual workflows, policies, and side effects.

## How it fits into the agentic stack

Primary layer: evaluation and harness architecture.

Adjacent layers:

- **Execution control:** state verifiers need exact target, action, arguments, and postcondition identities.
- **Authority:** behavioral instructions and user-held facts must remain distinct from general context.
- **Harness engineering:** model and harness versions are joint experimental identities.
- **Trajectory observability:** repeated runs, tool calls, clarifications, verifier results, and infrastructure incidents need one receipt.
- **Product acceptance:** a workflow passes only when state, policy, interaction, and evidence all pass.

The architecture should expose these as separate verdicts rather than one blended score:

1. environment completion
2. instruction adherence
3. clarification sufficiency
4. final response quality
5. replay stability
6. infrastructure health

A release policy can then require all mandatory dimensions to pass while still preserving the diagnostic shape of a failure.

## Practical tools, repos, and methodologies worth trying now

### Use the public MultiVerse artifacts as a reference

- Inspect [google-deepmind/MultiVerse](https://github.com/google-deepmind/MultiVerse) at the paper-aligned `v1.0.0` tag.
- Inspect the [Google MultiVerse dataset](https://huggingface.co/datasets/google/MultiVerse) for task, environment, verification, and gold-trajectory schemas.
- Use the [task and result explorer](https://multiverse-benchmark.com/deep-dive.html) to study how one task connects query, instructions, starting state, trajectory, and verdicts.
- Inspect the [Hermes harness documentation](https://github.com/google-deepmind/MultiVerse/blob/v1.0.1/docs/harnesses.md) as a concrete adapter contract.

Artifact status: code, dataset, benchmark site, and Hermes adapter documentation were inspected read-only. No external repository was cloned, installed, built, imported, or executed.

### Build a small internal evaluation cell first

Start with 12 to 20 workflows that create observable state changes across email, calendar, CRM, files, or internal APIs. For each task, define:

- fixed initial state
- user request
- process and communication constraints
- facts the agent must obtain from the user
- allowed tools and identities
- exact state postconditions
- response requirements
- infrastructure-error taxonomy
- replay and reset procedure

Run a small model by harness matrix with at least three repetitions per cell. Preserve every trajectory and verdict. This produces useful evidence before any expensive benchmark-scale reproduction.

### Keep release identities exact

The paper experiments use data and APIs `v1.0.0`, with 396 validation tasks and 809 tools. The current benchmark site and dataset also expose a later `v1.1.0` surface with 400 validation rows and 827 tools. Do not mix the versions when reproducing paper claims or comparing scores.

### Add acceptance gates that mirror real use

For Danny's agent systems, the first useful gates are:

- correct state transition
- no unauthorized side effect
- required clarification before commitment
- process constraint compliance
- evidence receipt with model, harness, tools, policy, and verifier versions
- retry classification that separates infrastructure recovery from agent behavior

## Implementation complexity

Implementability score: **0.84**

The layered evaluation pattern is implementable now with ordinary engineering. Deterministic fixtures, state checks, policy rubrics, user simulators, repeated runs, and structured receipts are established techniques. The public benchmark gives concrete schemas and a Hermes integration to inspect.

A full reproduction is expensive. The paper's 71,280 attempts, multi-provider model grid, containerized harnesses, judges, and verifier audits require meaningful compute and operational discipline. The right first move is a narrow internal matrix, not an immediate attempt to reproduce the leaderboard.

Definition of done for a first internal pilot:

1. **Select** 12 to 20 workflows with observable side effects and real process constraints.
2. **Freeze** initial states, harness versions, tool schemas, policies, and model settings.
3. **Separate** state, instruction, clarification, response, and infrastructure verdicts.
4. **Repeat** every model and harness cell at least three times.
5. **Inspect** disagreements and manually audit a stratified verdict sample.
6. **Promote** only changes that improve the required dimensions without hiding new failures in a blended score.

## Strategic implications for Danny's worldview and product thinking

The product is the model, harness, authority system, task world, and verifier set together. Any score that omits one of those identities is weak evidence.

Three consequences follow:

1. **Harness choice is a product decision.** The same model can gain or lose materially under a different harness, and the winner can change by task setting.
2. **Clarification is a control, not friction.** An agent that acts without user-held facts is failing the workflow even if its answer sounds decisive.
3. **Useful agents need outcome receipts.** Success should mean the intended state changed, constraints held, required questions were asked, infrastructure stayed healthy, and the evidence can be replayed.

For Hermes and FriendVM, MultiVerse offers an immediate outside reference because Hermes is one of the evaluated harnesses and has a published adapter. The practical opportunity is to use the benchmark as a schema and regression-design reference, then build smaller private cells around the workflows Danny actually wants agents to own.

## Core sources

- MultiVerse paper, immutable v1: https://arxiv.org/abs/2611.37957v1
- MultiVerse PDF, immutable v1: https://arxiv.org/pdf/2611.37957v1
- MultiVerse codebase: https://github.com/google-deepmind/MultiVerse
- MultiVerse paper-aligned v1.0.0 release: https://github.com/google-deepmind/MultiVerse/releases/tag/v1.0.0
- MultiVerse dataset: https://huggingface.co/datasets/google/MultiVerse
- MultiVerse benchmark and leaderboard: https://multiverse-benchmark.com/
- MultiVerse task and result explorer: https://multiverse-benchmark.com/deep-dive.html
- Hermes harness documentation: https://github.com/google-deepmind/MultiVerse/blob/v1.0.1/docs/harnesses.md

## Working conclusion

MultiVerse provides the strongest evaluation blueprint of the week because it measures the agent system rather than the final sentence. Adopt the layered contract now, pilot it on a small set of real workflows, and treat full benchmark reproduction as a later infrastructure project.

## 2026-12-22: Audit the evaluator as an executable system

EnterpriseOps-Gym's oracle audit shows that deterministic checks need satisfiability executions, assertion mutation, verdict-level sensitivity, and trace review. Treat instruction, tool, and oracle changes as evaluator revisions that invalidate cached scores.

Sources: [paper](https://arxiv.org/abs/2612.35219v1), [artifact](https://github.com/xCaWO4x/oracle-audit-artifact)

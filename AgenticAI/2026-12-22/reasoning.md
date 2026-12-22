# AgenticAI Daily Analysis: 2026-12-22

Today's strongest signal is that agent verification is a system property. A passing task means little when the oracle is wrong, the final state is incomplete, or the harness contract is only implicit.

## 1. Audit the oracle before trusting the benchmark

Testing the Test Oracles of Enterprise Agents audits all 649 public EnterpriseOps-Gym tasks through mechanical screening, human execution, and trace review. Only 475 tasks were retained after the audit. Restricting scores to that cohort raised every evaluated configuration by 1.4 to 12.0 percentage points. The observed ranking stayed the same, but it agreed in only 58% of paired task-bootstrap samples. Numeric type mismatches alone reclassified 36 of 190 recorded failures as SQL passes.

Why it matters: deterministic graders can be consistently wrong. Agent benchmarks need satisfiability checks, mutation tests, trace review, and verdict-level sensitivity analysis before scores become decision evidence.

Stack fit: deterministic evaluation and benchmark governance.

Implementable now:
- screen assertions for contradictions, type mismatches, duplicates, and unreachable expected values;
- prove every retained task has at least one passing execution under a stated protocol;
- mutate instructions, tools, and checks separately, then rerun instead of reusing stale verdicts;
- retain attempt traces and recompute verdict-level and ranking sensitivity;
- use the public oracle-audit artifact as a reproducibility pattern.

Evidence boundary: the public artifact repository is populated and current. It was inspected read-only. A passing worker run proves satisfiability under the paper's feedback protocol, not semantic completeness.

Implementability score: **0.92**

Core source: [Testing the Test Oracles of Enterprise Agents v1](https://arxiv.org/abs/2612.35219v1)

Artifact: [oracle-audit-artifact](https://github.com/xCaWO4x/oracle-audit-artifact)

## 2. Turn harness invariants into executable contracts

KiroLean models context assembly, persistent memory, tool permissions, concurrency, ownership, persistence, and cancellation as interacting extended state machines in Lean. Differential tests connect the model to the implementation, and counterexamples become replayable regression cases. Applied to KiroCrew, the workflow found failures and led to merged repairs.

Why it matters: unit tests cover sampled paths. A harness contract states what must remain true across every modeled transition, including cancellation and concurrent teardown paths that are easy to miss.

Stack fit: harness architecture and verification-driven development.

Implementable now:
- write small state-machine models for ownership, tool permission, cancellation, and persistence;
- prove narrow invariants rather than attempting whole-system verification;
- replay proof counterexamples against the implementation;
- differential-test the model and runtime on the same transition sequences;
- bind each merged fix to its model, counterexample, and regression receipt.

Weakest point: the KiroLean artifact is not public yet, and the paper says model proofs do not certify patches. KiroCrew and the cited merged repairs are public, so the workflow is inspectable but not fully reproducible from the paper package.

Implementability score: **0.58**

Core source: [KiroLean v1](https://arxiv.org/abs/2612.33911v1)

Related repository: [KiroCrew](https://github.com/kirodotdev/KiroCrew)

## 3. Grade final state, safety, and cost together

CloudOpsBench evaluates 45 cloud operations tasks against a high-fidelity AWS emulator. Across ten models and six harnesses, the best configuration passed 61% of attempts. Eighteen percent of passing attempts still took an unsafe action. Among failed attempts, 95% claimed completion while only 9% ran a final check that could have exposed the failure.

Why it matters: successful commands and confident completion messages are weak evidence. Operational agents need environment-wide discovery, final-state assertions, unsafe-action detection, and cost accounting in one evaluator.

Stack fit: stateful infrastructure evaluation and acceptance testing.

Implementable now:
- inventory every relevant scope before mutation, including regions and dependent resources;
- grade the final environment independently of the transcript;
- score unsafe intermediate actions even when the end state passes;
- require a final check whose scope matches the task contract;
- preserve cost and action traces alongside the result.

Evidence boundary: the paper says the benchmark is open source, but this scan did not resolve a dedicated CloudOpsBench repository. Harbor is a public evaluation framework cited by the paper, not proof that the benchmark package is ready.

Implementability score: **0.74**

Core source: [CloudOpsBench v1](https://arxiv.org/abs/2612.35297v1)

Methodology to explore: [Harbor](https://github.com/harbor-framework/harbor)

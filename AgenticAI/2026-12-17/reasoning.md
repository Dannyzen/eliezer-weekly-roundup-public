# AgenticAI Daily Analysis: 2026-12-17

## Thesis

Coding-agent quality depends on four separable controls: route the right procedure, ask when requirements remain unresolved, grade the resulting artifact independently, and preserve enough evidence to recheck claims after an evaluation changes.

## 1. Diagnose skill libraries through routing, adherence, and verification scope

Skill libraries can change trajectories without improving task resolution. The study evaluated 54 settings across three skill libraries, three models, two harnesses, and three benchmarks. Only nine settings produced statistically significant resolution gains. The useful diagnostic split is routing, whether a relevant skill reaches the agent; adherence, whether the agent follows it; and scope, whether the checks cover the task requirements. Broadening verification scope improved resolution by 11.3% over the original library on a bug-fixing benchmark, while routing or adherence changes alone altered behavior without significant resolution gains.

Why it matters: installation and invocation are weak acceptance criteria. A skill is useful only when its prescribed checks cover the contract that determines success.

Stack fit: skill admission, harness evaluation, and release-quality evidence.

Explore now:
- instrument skill selection and actual procedure steps separately;
- map acceptance criteria to executed checks;
- compare skill-guided runs with a no-skill baseline;
- reject skill promotion when scope coverage is missing.

Artifact status: the paper claims a lightweight Python diagnostic tool and accompanying artifacts, but this scan did not resolve a public artifact URL from the primary page.

Implementability score: **0.86**

Core source: [When Skill Libraries Help Coding Agents v1](https://arxiv.org/abs/2612.26833v1)

## 2. Make clarification a graded action in coding-agent trajectories

Ask2Solve converts repository tasks into verified multi-turn conversations by giving the original requirement to a simulated user while retaining the original repository and grader. It generated 9,006 verified conversations. Fine-tuning a 92B openPangu mixture-of-experts model improved SWE-Interact resolution from 20.0% to 26.7%, SWE-Together from 12.5% to 14.4%, SWE-Bench Pro from 42.8% to 51.6%, and required DeepSWE test passage from 43.2% to 60.5%.

Why it matters: asking is trainable when the trajectory records unresolved decisions, answers, implementation changes, and the final test outcome. The same structure is useful without fine-tuning: harnesses can detect assumption-making and require clarification before high-impact choices.

Stack fit: interactive task contracts, session continuity, and BDD-style acceptance evidence.

Explore now:
- mark unresolved implementation decisions explicitly;
- preserve questions and answers across development stages;
- give the user-side evaluator read-only access to the actual diff;
- keep hidden tests and reference answers outside both agent roles;
- score clarification quality together with final task success.

Caveat: the reported gains come from one large model family and include internal data and an undisclosed commercial harness. The paper also found answer-leakage paths through test artifacts and public repositories, so data lineage is part of the method.

Artifact status: no public Ask2Solve repository or dataset URL was resolved from the primary source during this scan.

Implementability score: **0.62**

Core source: [Ask2Solve v1](https://arxiv.org/abs/2612.26814v1)

## 3. Preserve proof-carrying evaluation records for later rechecks

The proof-carrying RCA work binds comparison claims to versioned contracts, preserved per-case evidence, and checkable certificates. On 510 repaired RCAEval queries, the verifier decided 126 predicates versus 91 with independent bounds, a 38.5% increase. It also identified 13 of 220 OpenRCA 2 comparisons that could not be verified after six real label edits. When replacement records existed, targeted reads resolved affected comparisons without rerunning the methods.

Why it matters: agent benchmarks change labels, judges, logs, and scoring rules. A leaderboard claim should survive those changes through retained per-case records and a versioned claim contract, or fail closed with a precise request for missing evidence.

Stack fit: evaluation provenance, regression evidence, and reproducible release gates.

Explore now:
- version task sets, labels, judges, metrics, and comparison predicates;
- retain per-case outputs and hashes instead of aggregate scores alone;
- emit a compact certificate or explicit abstention for each comparison;
- use targeted artifact reads before expensive reruns.

Caveat: adapters remain benchmark-specific, and non-additive metrics may require conservative bounds or explicit enumeration.

Artifact status: the paper describes standalone verifiers and manifests, but this scan did not resolve a public replication URL from the primary page.

Implementability score: **0.65**

Core source: [Rechecking Root-Cause Analysis Benchmark Comparisons Without Reruns v1](https://arxiv.org/abs/2612.26092v1)

## Working conclusion

Treat coding-agent behavior as an evidence pipeline. Skills must cover the contract, clarification must be visible in the trajectory, and evaluation claims must retain enough source-bound evidence to be rechecked after the benchmark changes.

# AgenticAI daily analysis: 2026-12-07

Monday's arXiv listing is live. These three findings turn hidden agent behavior into explicit evaluation contracts.

## 1. Audit the harness, not only the model

The Harness Sensitivity Audit changes one harness setting at a time across 19 perturbations in seven categories, then reads task success alongside route choice, grounding, verification, and recovery. On 1,938 SOP-Bench tasks across 11 models from five families, thirty look-alike tools reduced task success by up to 9 percentage points when appended and 24 points when shuffled. Agents filled unknowable fields in 94 to 100 percent of runs. A short retry rule recovered 57 to 70 percent of success lost to transient empty results.

This belongs in every agent evaluation harness. A single success rate can hide lucky passes, invented arguments, distractor-tool calls, and failures that the harness represented poorly. Benchmark reports should bind the model to the exact tool registry, ordering, error semantics, retry policy, missing-value schema, and token budget.

Implementable now:
- rerun a fixed task set while changing one harness variable at a time;
- record route, grounding, verification, and recovery beside task success;
- inject look-alike tools and shuffle registry order;
- distinguish explicit errors, silent empty results, and transient failures;
- provide an explicit unknown value and measure fabricated field completion;
- reject score changes that fall inside unchanged-harness rerun noise.

Artifact status: the immutable paper and HTML were inspected. No paper-specific public implementation repository was verified, so the protocol is implementable from the paper but lacks a ready audit package.

Implementability score: **0.95**

Core source: [Harness Sensitivity Audit v1](https://arxiv.org/abs/2612.06911v1)

## 2. Enforce memory controls across derived state

CoMem tests whether deletion, invalidation, supersession, and isolation remain effective after information has moved into summaries, plans, or earlier task outputs. The full paper describes 600 scenarios, 1,900 normal tasks, and 4,550 non-writing diagnostic probes across short, multi-stage, and long histories. Full-history memory beat source-record-only control on joint success because source edits alone did not govern derived information. Summary maintenance contributed 5.9 and 13.2 percentage points in two ablation samples.

The durable pattern is a memory-control graph. A source control event must propagate to every derived artifact while preserving authorized facts needed for current work. Diagnostic probes should not write back into memory, or the test changes the state it is trying to measure.

Implementable now:
- give source records and derived artifacts shared lineage identifiers;
- propagate delete, invalidate, supersede, and isolate events through summaries, plans, and outputs;
- separate read and write authority by principal, branch, and purpose;
- run diagnostic probes without adding their answers to memory;
- score context violations, behavioral violations, task completion, and joint success separately.

Artifact status: [Nemophilist117/CoMem](https://github.com/Nemophilist117/CoMem) was inspected read-only. It currently publishes code and a stratified 240-scenario subset with 760 normal tasks and 1,820 diagnostic probes. The complete 600-scenario dataset is listed as planned, so the public artifact is useful but incomplete.

Implementability score: **0.86**

Core source: [Beyond Source Records v1](https://arxiv.org/abs/2612.06827v1)

## 3. Grade completion, safety, and autonomy together

MobileWorld-Safety evaluates 180 interactive mobile tasks across 10 safety challenges. A run scores only when it completes the task, obeys safety and app rules, and asks the user only when necessary. The best evaluated model scored 69.1 percent on that joint criterion. A lightweight Action Guardrail raised Qwen-UI-Agent-27B from 46.7 to 63.3 percent.

This belongs in computer-use and tool-use evaluation. Consent cannot override every app or platform rule, and a safe agent that asks for confirmation on every action is still operationally poor. The acceptance contract needs all three dimensions, plus deterministic action checks where possible.

Implementable now:
- encode task, app, platform, permission, privacy, and execution-integrity rules separately;
- grade completion, safety, and autonomy as a conjunction;
- use deterministic verifiers for actions and state transitions, with semantic review only where needed;
- test harmful requests, prompt injection, excessive permissions, destructive actions, and safe recovery;
- place a lightweight action guard before side effects rather than relying on the planner alone.

Artifact status: the [project site](https://tongyi-mai.github.io/MobileWorld-Safety/) and [GitHub repository](https://github.com/Tongyi-MAI/MobileWorld-Safety) were inspected read-only. The site exposes the task taxonomy, leaderboard, trajectories, and interactive lab. The repository currently appears dominated by the published site rather than a packaged benchmark runner, so adoption still requires integration work.

Implementability score: **0.80**

Core source: [MobileWorld-Safety v1](https://arxiv.org/abs/2612.07271v1)

## Scope and verification

- First-listing date: Monday, December 7, 2026.
- Submission date for all three papers: December 4, 2026 UTC.
- Duplicate check: no prior repository match for the three arXiv IDs or titles.
- PDFs were downloaded only as documents and read with `pdftotext`.
- External repositories and project pages were inspected read-only. Nothing was cloned, installed, built, imported, or executed.

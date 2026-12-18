# AgenticAI Weekly Analysis: 2026-12-04

## Weekly thesis

The agent harness is now part of the product, the experiment, and the failure surface. This week's strongest research says to measure harness cost, keep operational state outside the transcript, and admit orchestration only when it beats a simpler control.

## 1. Treat the harness as a measured system, not invisible plumbing

[HarnessTax](https://arxiv.org/abs/2612.05657v1) found that harness choice changed cost much more than success for a fixed model across three production harnesses and four coding or terminal benchmarks. Claude Fable 5 cost 2.1 times as much in Claude Code as in Pi on Terminal-Bench 4.0 without a statistically detectable success gap. Enabling Codex subagents raised cost 3.0 times on Terminal-Bench 2.0 without improving success.

[MultiVerse](https://arxiv.org/abs/2611.37957v1) supplies the complementary evaluation contract. Its 71,280 scored attempts span 396 tasks, 12 models, five harnesses, and three runs. No harness was consistently best. The benchmark separates service-state completion, behavioral constraints, clarification, response quality, rerun variation, and infrastructure failure instead of collapsing them into one score.

Why it matters: prompts, tool schemas, retained context, retry rules, and finalization logic alter both economics and behavior. A model leaderboard cannot answer whether a harness feature is worth its recurring tax.

Stack fit: harness architecture, context economy, deterministic evaluation, and release evidence.

Implementable now:
- run the same model and task set through minimal and full harness variants
- report success, process compliance, clarification, tokens, calls, latency, cost, and infrastructure health separately
- ablate tools, subagents, retained context, retry logic, and finalization one component at a time
- repeat each model by harness cell and preserve the exact configuration identity
- keep unused tools behind a bounded router rather than resending every schema

Weak point: a cheaper harness can still be worse at approvals, recovery, security, or human review. Those properties need separate acceptance tests.

Implementability score: **0.92**

Core sources: [HarnessTax v1](https://arxiv.org/abs/2612.05657v1), [MultiVerse v1](https://arxiv.org/abs/2611.37957v1), [MultiVerse code](https://github.com/google-deepmind/MultiVerse)

## 2. Make runtime state explicit before adding autonomy

[AGIBenchmark](https://arxiv.org/abs/2611.40700v1) showed that ordinary completion hides failures under corrected requirements and uncertain operation outcomes. Across 360 configuration-task pairs, explicit corrections caused 52 success-to-failure transitions. In 310 triggered ambiguous-outcome episodes, the operation-matched analysis found no successful target-covering state query or successful related retry.

The implementation signals converged. OpenAI Agents JS 0.23.0 made replay safety, approval persistence, compaction boundaries, and trusted restoration explicit SDK concerns. Mastra 1.87.0 persisted pending and queued signals for cross-process runs. [Perdura](https://arxiv.org/abs/2612.05288v1) unified operation phases, persistent values, and unfinished work as one restorable runtime state, reaching the score-cost Pareto frontier in seven of eight tested settings.

Why it matters: transcripts preserve language, not operational truth. The runtime needs durable identities for effects, approvals, values, waits, wake conditions, corrections, and uncertain outcomes.

Stack fit: event-sourced execution, durable waits, recovery, approval handling, and context projection.

Implementable now:
- assign every effect a stable request identity and phase such as proposed, executing, settled, failed, or uncertain
- store approvals and replay-safety evidence outside compactable conversation text
- persist queued signals and wake conditions before distributing workers
- query live state before retrying an uncertain write
- fault-inject before calls, after effects, before receipts, and during process replacement
- project current state into model context while retaining the full ledger for audit

Weak point: runtime state does not resolve an external effect whose provider offers no idempotency key or queryable status. Such effects remain uncertain and require reconciliation or human review.

Implementability score: **0.88**

Core sources: [AGIBenchmark v1](https://arxiv.org/abs/2611.40700v1), [OpenAI Agents JS 0.23.0](https://github.com/openai/openai-agents-js/releases/tag/%40openai%2Fagents-core%400.23.0), [Mastra core 1.87.0](https://github.com/mastra-ai/mastra/releases/tag/%40mastra/core%401.87.0), [Perdura v1](https://arxiv.org/abs/2612.05288v1)

## 3. Keep the single-agent control until coordination proves value

Two independent results challenged parallelism as a default. [When Are Parallel Subagents Effective for Coding?](https://arxiv.org/abs/2611.33893v1) found modest hidden-test gains at 2.6 to 3.8 times the cost, with cheaper forced self-checking recovering much of the benefit in one model setting. [What Survives Preregistered Testing in Multi-Agent Handoffs?](https://arxiv.org/abs/2612.04274v1) ran more than 8,000 workflows across nine models and found no handoff-interface effect that generalized across task sets. The single-agent control was cheapest for every model and was never dominated on quality and cost.

The useful alternative is bounded coordination. Training-free read-only delegates reduced median cost in two software-engineering settings by shortening the orchestrator trajectory. [Code as Orchestration](https://arxiv.org/abs/2612.03504v1) makes justified coordination reviewable as an executable script whose revisions are tied to trace failures.

Why it matters: multi-agent architecture adds context fragmentation, merge risk, duplicated work, and integration cost. Those costs must buy measured latency, specialization, isolation, or context relief.

Stack fit: orchestration admission, model routing, delegation, and evidence-bearing handoff.

Implementable now:
- require single-agent, forced-self-check, and fresh-context controls before parallel execution
- use read-only ephemeral delegates for search and inspection before granting mutation
- score duplicate work, merge failures, total cost, and wall time beside task success
- express approved coordination as a typed run contract or small validated DSL
- keep final integration and acceptance with one accountable orchestrator

Weak point: the handoff study covers compositional constraints, not every reason to delegate. Parallelism can still be justified by latency, isolation, or specialized tools when those gains are measured.

Implementability score: **0.94**

Core sources: [Parallel subagents for coding v1](https://arxiv.org/abs/2611.33893v1), [Preregistered multi-agent handoff study v1](https://arxiv.org/abs/2612.04274v1), [Training-free delegation v1](https://arxiv.org/abs/2612.02273v1), [Code as Orchestration v1](https://arxiv.org/abs/2612.03504v1)

## 4. Evaluate memory by use, lineage, and repair

[Memory Matters, but Retrieval Is Not Enough](https://arxiv.org/abs/2611.35997v1) evaluated 1,440 task-level observations across three models and four memory conditions. Memory improved partial progress, while Pass@3 remained at or below 2.5%. Retrieval activity was not evidence of end-to-end success.

[DUNE](https://arxiv.org/abs/2612.03740v1) adds the repair problem. Its 3,200 scenarios treat conclusions and plans as derived memories connected to source evidence. DUNE improved source and derived updates, but mean graph-construction F1 was only 56.16% for nodes and 37.38% for all edges in manual annotation rounds. Dependency propagation is useful only when lineage is good enough.

Why it matters: a memory system must prove that retrieved information changed downstream work correctly and that corrections invalidated dependent conclusions.

Stack fit: long-term memory, evidence provenance, state repair, and memory evaluation.

Implementable now:
- instrument storage, retrieval, marked use, downstream action, and final completion as separate events
- store source evidence and derived claims as different object types
- record constrained dependency edges at derivation time
- propagate invalidation before current retrieval resumes
- preserve superseded evidence for audit while excluding it from current decisions
- test source correction and downstream decision change separately

Weak point: general automatic lineage extraction remains weak. High-impact dependencies need constrained relation types, deterministic derivation where possible, and review.

Implementability score: **0.66**

Core sources: [Memory Matters v1](https://arxiv.org/abs/2611.35997v1), [DUNE v1](https://arxiv.org/abs/2612.03740v1)

## Working conclusion

Build the smallest harness that can preserve state, enforce boundaries, and produce evidence. Every extra agent, tool, memory layer, and context block should enter through a measured experiment rather than architectural enthusiasm.

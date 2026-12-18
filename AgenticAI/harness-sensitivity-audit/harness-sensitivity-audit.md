# Harness Sensitivity Audit

## Overview

A benchmark score measures a model and its harness together. The Harness Sensitivity Audit (HSA) turns that observation into a repeatable engineering method: rerun the unchanged harness to establish noise, change one harness variable at a time, and measure task success beside route, grounding, verification, and recovery.

This is the strongest finding of the week because it applies across the stack. Memory controls, tool routing, approval protocols, context compaction, retry policy, and model escalation all become harness interventions that should earn their place through controlled perturbation. The other strong findings govern one boundary. HSA supplies the test discipline for all of them.

## Core innovation

HSA uses a battery of 19 changes across seven categories: registry, template, schema, value, loop, fault, and context. The changes include look-alike tools, tool order, shortened or reformatted prompts, degraded schemas, reformatted or missing values, self-check turns, transient and persistent errors, and truncated histories.

The protocol has four important controls:

1. Rerun the unchanged harness and estimate a rerun band before interpreting a score delta.
2. Change one setting at a time while holding the model, task, and gold answer fixed.
3. Compare faulted calls with clean twins that match the call path up to the intervention.
4. Score behavior behind the final answer: route, grounding, verification, recovery, observation-conditioned success, and lucky success.

A cell is an effect only when it survives correction and clears rerun noise. It is equivalent only when two one-sided tests place it inside a plus or minus 3 percentage-point margin. Everything else is inconclusive and calls for more tasks or reruns.

## Evidence

The main study used 1,938 SOP-Bench tasks across 12 procedures and 11 models from five families. Thirty look-alike tools drew calls in 30% of runs on average and reduced task success by 5.8 to 9.1 points for three of six battery models when listed after real tools. Shuffling those look-alikes among real tools increased the loss to 24.3 points for Qwen3 32B and 16.9 points for GPT-oss 120B.

Required fields with no observable value were filled in 94 to 100% of runs across five models. Adding an `UNKNOWN` option reduced that behavior to 10 to 14%. Explicit errors caused 17 to 73 percentage points more next-turn re-queries than silent blanks across ten models. A short re-query rule recovered 57 to 70% of success lost to transient blanks, while persistent faults needed fallback or typed terminal errors instead.

The transfer study covered SOPBench, WorkBench, ToolHop, When2Call, and tau2-bench. Effects recurred, while their size and model ordering changed by benchmark. That is the architectural point: no benchmark result licenses a harness setting globally.

## Why it matters

Most agent evaluation still treats the harness as fixed plumbing. That produces false confidence in two directions. A model can receive credit for a lucky answer that lacked supporting evidence, and a model can appear weak because the harness represented an empty result, tool catalog, or retry boundary badly.

HSA changes the unit of evaluation from model score to model-harness behavior under controlled interventions. It makes harness configuration a versioned test surface rather than an undocumented benchmark condition.

## Fit in the agentic stack

This belongs in the evaluation plane and reaches every layer below it:

- Context plane: prompt templates, history windows, compaction, and recovery pointers.
- Tool plane: catalog size, names, order, schema descriptions, and deferred discovery.
- Runtime plane: empty results, typed errors, retries, fallbacks, and terminal states.
- Memory plane: missing values, stale state, supersession, and source validation.
- Policy plane: abstention, clarification, approval, and action guards.
- Model-routing plane: model and harness interactions measured on the deployed configuration.

The harness manifest should therefore be part of every evaluation artifact. A score without the manifest, intervention battery, rerun band, and behavior metrics is incomplete evidence.

## Practical methodology to try now

1. Freeze a small set of representative tasks with deterministic gold answers and replayable tool fixtures.
2. Record every model call, tool call, tool result, retry, and final action in an append-only trace.
3. Define a harness manifest covering prompt version, tool registry and order, schemas, error representation, retry policy, context window, and model settings.
4. Establish baseline variance with unchanged reruns.
5. Add a first battery of six interventions: look-alike tools, tool-order shuffle, missing schema descriptions, silent empty result, typed transient error, and persistent error.
6. Score task success beside route, grounding, verification, recovery, abstention, and lucky success.
7. Use paired tests and confidence intervals to classify effect, equivalence, or inconclusive.
8. Promote only interventions that improve the target behavior without unacceptable clean-run cost.

Useful implementation components include pytest parameterization for the intervention matrix, JSON Schema or Pydantic for harness manifests, OpenTelemetry for trace capture, and SciPy or an equivalent statistics package for paired permutation, bootstrap, and equivalence tests. These are implementation suggestions, not artifacts supplied by the paper.

## What remains conceptual or blocked

The paper says the HSA code will be released upon acceptance, so there is no verified public HSA implementation to adopt today. Rebuilding the method is feasible, but matching the paper's full statistics and benchmark adapters requires meaningful evaluation engineering.

The main benchmark uses deterministic, read-only tool lookups. Side-effecting tools need snapshots, reversible fixtures, effect receipts, and cleanup verification. Persistent memory, summarizing compaction, and test-time scaling remain outside the study. Whole-record blanks are deliberately stronger than normal deployment conditions, and the always-correct fallback is an upper bound rather than a production design.

## Implementation complexity

A six-intervention pilot is moderate work if traces and replayable fixtures already exist. A complete HSA program is architecture-heavy because it needs reproducible tool state, matched call forks, observation-conditioned scoring, repeated runs, multiple-testing correction, and per-model analysis.

Implementability score: **0.88**

## Strategic implications

Danny's agentic-stack thesis should treat the harness as a measured product surface. Model choice matters, while the harness determines what evidence reaches the model, how failure is represented, which action paths are available, and whether recovery is possible.

The practical consequence is simple: every new memory feature, router, tool catalog, approval flow, or compaction policy should ship with an intervention test. This replaces framework preference with measured model-harness fit and makes reliability claims portable across changing models.

## Sources

- Core paper: [What Are We Actually Measuring? A Harness Sensitivity Audit for Agent Benchmarks v1](https://arxiv.org/abs/2612.06911v1)
- Full paper: [arXiv HTML](https://arxiv.org/html/2612.06911v1)
- Main benchmark: [SOP-Bench](https://arxiv.org/abs/2506.08119)
- Conversational transfer benchmark: [tau2-bench](https://arxiv.org/abs/2506.07982)

## December 11, 2026 update: admit harness edits through state-matched counterfactuals

ASSAY strengthens harness sensitivity testing by turning each edit into an intervention at a specific execution state. Build a prefix tree from repeated runs, locate pass/fail divergence, replay paired continuations from the same prefix with the edit on and off, and reserve unseen states for sequential admission. A successful rerun is insufficient because the original harness may also succeed or the new path may never activate the edit.

Implementability score: 0.67. The method is implementable now, while the public repository still marks code as forthcoming.

Sources: [ASSAY v1](https://arxiv.org/abs/2612.17171v1), [repository](https://github.com/ymeng3/assay)

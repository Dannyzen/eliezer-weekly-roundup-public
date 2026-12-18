# Strategy Daily Sovereignty Analysis: 2026-12-16

## Thesis

Agent control planes should preserve the minimum structure needed for safe action and accountable diagnosis: prerequisite closure before execution, relational identity after redaction.

## 1. Compile a complete, least-privilege tool set before planning

ClosurePlan treats tool selection as action-space compilation rather than semantic retrieval. It computes a token-budgeted AND-OR closure over transitive prerequisites, alternative producers, and operation risk. The planner receives an executable set without missing authentication or setup calls, while safer effect-equivalent operations can displace destructive ones.

Why it matters: top-k tool retrieval can omit one prerequisite and make every downstream plan impossible. It can also expose a destructive operation when a safer sibling satisfies the same goal. ClosurePlan admitted no tool with a missing prerequisite across five catalogs and seven planners, raised AppWorld completion from 0.0% to 8.9-29.8%, reduced high-risk exposure by 7.4-8.2% against matched greedy closure, and cut prompt-injection exposure from 63.2% to 29.2%.

Strategy fit: capability admission, least privilege, tool dependency graphs, prompt budgets, and pre-execution policy.

Implementable now:
- require typed preconditions, outputs, effects, and risk classes in the tool registry;
- compute prerequisite closure before exposing tools to the model;
- group effect-equivalent operations and prefer the lowest-risk viable option;
- reserve prompt budget for closure, not independent relevance scores;
- fail with an unresolved prerequisite instead of handing the model an impossible catalog;
- compare completion and risk exposure on the same task set.

Weakest point: the full method depends on a formal catalog and mixed-integer or LP-backed optimization. No public implementation artifact was confirmed, so the paper currently provides a design and evaluation reference rather than ready software.

Implementability score: **0.69**

Core source: [ClosurePlan v1](https://arxiv.org/abs/2612.24421v1)

## 2. Preserve diagnostic relationships when redacting traces

The redaction study shows that privacy filtering can erase the relationship that defines an identity fault. Typed placeholders hid 94-100% of injected identity faults from three judges and reduced named natural mistakes from 35 on full traces to 0 of 79. Numbered placeholders preserved 15 of 79. Derived tokens that linked a fragment such as a phone suffix to its full token raised detection to 27 of 79.

Why it matters: a private trace that no longer supports the comparison behind a failure is not useful evidence. Redaction policy must preserve equality, inequality, and derived-fragment relationships without revealing the original values.

Strategy fit: privacy-preserving observability, trace export, incident diagnosis, and evidence provenance.

Implementable now:
- tokenize consistently within one trace using per-trace keys;
- canonicalize values before tokenization;
- propagate tokens through tool arguments, results, and model messages;
- derive bounded fragment tokens for suffixes or partial identifiers used by the workflow;
- test redaction with seeded identity faults and leakage checks;
- keep retry rules and other control context visible to diagnostic judges.

Weakest point: the testbed is synthetic, most natural mistakes came from one agent, and the derived-token gain disappeared when detector recall fell to 70% or lower. Microsoft Presidio left 56% of traces with a readable identifier in this setup. Detector coverage and deployment-specific identifier formats remain the dominant boundary.

Implementability score: **0.82**

Core source: [When Redaction Breaks Debugging v1](https://arxiv.org/abs/2612.23685v1)

Repository: [when-redaction-breaks-debugging](https://github.com/chaitanyaanneresearch-blip/when-redaction-breaks-debugging)

Archived artifact: [Zenodo 10.5281/zenodo.25220521](https://doi.org/10.5281/zenodo.25220521)

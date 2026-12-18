# Strategy and Sovereignty: 2026-12-10

Today's governance signal is that declared policy is insufficient. A governed agent needs an action-level map of which rule applies, plus runtime control over which historical values may influence generation.

## 1. Map every external action to the rules that govern it

Remit reconstructs a source-anchored specification from an Agent Skill package. It identifies external interactions, declared rules, and the applicability relationship between each rule and action. It marks an action ungoverned only after every reviewed rule is judged inapplicable.

Why it matters: skills commonly combine prose, scripts, configuration, approval conditions, prohibitions, and waivers. A file-level security scan can find suspicious content, but it cannot prove which rule governs a particular side effect. Remit turns that ambiguity into a reviewable coverage graph.

Evidence: across 20 real Skill packages, two answering models using reviewed specifications reached macro-averaged accuracies of 86.4% and 87.3%, versus 69.2% and 72.5% when answering from source directly. A manual TLA+ case found requirement-violating paths in a script.

Fit in the stack: skill admission, policy compilation, static analysis, approval governance, and formal verification.

Implementable now:
- Inventory external interactions from prose, scripts, and configuration.
- Bind each declared rule to applicable actions with source evidence.
- Treat unresolved applicability as a review state, not permission.
- Export ungoverned-action and ambiguous-rule reports before admission.
- Project high-risk action paths into TLA+ or another executable model.

Artifact status: the public MIT repository contains a uv lockfile, static analysis integration, guided review workflow, canonical JSON storage, synthetic tests, and formal-case material. It was inspected read-only. No source was cloned or executed.

Implementability score: **0.82**

Core source: [Which Rules Govern Which Actions v1](https://arxiv.org/abs/2612.14628v1)

Artifact: [luan-xiaokun/remit](https://github.com/luan-xiaokun/remit)

## 2. Bind historical values to the current principal before generation

Authorization Is Not Enforcement identifies a refusal-leak paradox in persistent multi-user agents: a model can recognize that a request is unauthorized and still let protected historical information influence its answer. The paper uses counterfactual history interventions to isolate this causal path.

Why it matters: a policy decision at the tool boundary does not control information already present in the model's cache. Multi-user memory needs provenance and principal scope at the representation layer, not only at retrieval and tool invocation.

The proposed Policy-Gated Prefill Value Routing method gates cached Value contributions using trusted authorization policy and historical resource provenance. The L-Muse protocol tests leakage across long-horizon multi-user interactions while holding the current principal, policy, and query fixed.

Fit in the stack: multi-tenant memory, context-to-execution integrity, inference-time access control, and information-flow governance.

Implementable now:
- Tag retrieved and cached spans with resource provenance and principal scope.
- Add counterfactual history tests that change protected content while holding the request fixed.
- Separate refusal correctness from output influence and disclosure.
- Keep unauthorized material outside a principal's prompt where possible.
- Treat Value-routing control as architecture-heavy until it is independently reproduced and available in the serving stack.

Artifact status: no public implementation artifact was verified during this run. The paper provides the method and evaluation protocol.

Implementability score: **0.58**

Core source: [Authorization Is Not Enforcement v1](https://arxiv.org/abs/2612.15113v1)

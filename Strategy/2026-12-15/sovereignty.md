# Strategy Daily Sovereignty Analysis: 2026-12-15

## Thesis

Natural language can propose intent, but irreversible execution needs a deterministic envelope that owns completion, grounding, planning, constraint checks, and abstention.

## 1. Treat the LLM as an untrusted intent parser

VIC-HTN restricts the language model to a typed declarative intent over a closed action vocabulary. A deterministic layer completes missing fields, grounds execution parameters from a trusted registry and pinned chain state, plans with hierarchical task networks, checks constraints, and abstains when the request is ambiguous or infeasible.

Why it matters: structured output alone does not make execution safe. A valid JSON object can still contain a hallucinated address, wrong amount, impossible action, or stale environmental assumption. The trusted layer must own all execution-critical completion and validation.

The paper evaluates 4,300 replay-grounded DeFi episodes, including 300 multi-step composites. Across nine parsers, VIC-HTN improved transaction-argument correctness by 9.6 to 35.1 percentage points over each model's strongest LLM-only baseline. Deterministic completion alone outweighed the reported 12.3-point spread across model sizes. In paired-world planning tests, the system executed none of 396 infeasible requests and refused none of 396 feasible controls.

Strategy fit: execution control, trusted registries, typed intent release, deterministic policy, and fail-closed action boundaries.

Implementable now:
- define a narrow intent intermediate representation with no raw execution addresses or hidden defaults;
- ground identities and parameters from pinned trusted state;
- complete omitted values deterministically or ask for them explicitly;
- compile intents into a constrained task plan;
- check preconditions before authorization and again at execution time;
- retain parser output, grounded plan, state version, constraint results, and effect receipt;
- abstain on ambiguity instead of allowing the parser to invent fields.

Weakest point: the public repository contains only a README and says code and benchmark artifacts are coming soon. The paper is strong design evidence, while independent implementation and reproduction remain blocked.

Implementability score: **0.58**

Core source: [VIC-HTN v1](https://arxiv.org/abs/2612.21640v1)

Artifact status: [VIC-HTN repository placeholder](https://github.com/kang-hong-29/VIC-HTN)

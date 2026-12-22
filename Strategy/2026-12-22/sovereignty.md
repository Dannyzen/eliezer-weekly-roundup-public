# Strategy Daily Sovereignty: 2026-12-22

The strategic boundary is clear: a permitted tool call still needs trusted evidence for its exact argument before execution.

## 1. Require provenance-grounded evidence before every high-impact action

Provenance-Grounded Runtime Enforcement for Agentic SOC Assistants models five past-time obligations in metric first-order temporal logic. Before an isolation action executes, the monitor checks that trusted evidence retrieved by the assistant supports the exact target. In 135 injected and 36 clean simulated SOC episodes, the monitor and a back-end per-call policy flagged every harmful action across four base attack goals.

Why it matters: type checks and tool allowlists cannot distinguish a legitimate isolate-host call from the same call aimed at an attacker-selected host. The action argument needs an evidence lineage that excludes attacker-controlled text and survives the path from retrieval to commit.

Strategy fit: context-to-execution integrity, evidence provenance, and runtime policy verification.

Implementable now:
- label every observation field by source and trust class;
- require action arguments to cite structured trusted records retrieved during the case;
- evaluate provenance obligations immediately before commit;
- reconcile against current back-end state when records can change;
- retain the evidence, derived argument, policy decision, and effect receipt as one trace.

Weakest point: the evaluation is a simulated SOC with four base attack goals. The paper explicitly says trusted evidence is necessary, not sufficient. A permitted message can still leak data, and a required action can still be omitted. Pair the monitor with output controls, obligation checks, and state reconciliation.

Implementability score: **0.72**

Core source: [Provenance-Grounded Runtime Enforcement v1](https://arxiv.org/abs/2612.34533v1)

Artifact: [provenance-grounded-soc-enforcement](https://github.com/nikos-kekatos/provenance-grounded-soc-enforcement)

## 2. Treat verification evidence as authority only within its scope

Today's three evaluation findings impose a strategic rule. A passing SQL check proves only the tested assertion. A Lean proof proves only the modeled invariant. A final-state grader proves only the inspected environment and safety predicates. None of these artifacts grants broader authority by itself.

Implementable now:
- name the proposition each check establishes;
- bind every check to its source revision, environment, and coverage boundary;
- prohibit score reuse after instructions, tools, policies, or environment semantics change;
- keep satisfiability, semantic correctness, safety, cost, and authorization as separate verdicts.

Implementability score: **0.86**

Core sources: [Oracle audit](https://arxiv.org/abs/2612.35219v1), [KiroLean](https://arxiv.org/abs/2612.33911v1), [CloudOpsBench](https://arxiv.org/abs/2612.35297v1)

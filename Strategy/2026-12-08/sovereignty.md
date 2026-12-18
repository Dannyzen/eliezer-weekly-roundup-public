# Strategy daily analysis: 2026-12-08

Today's strategy signal is about preserving decision meaning at two boundaries: model escalation must predict repair rather than uncertainty alone, and integration adapters must preserve failure identity across every conversion.

## 1. Route on expected repair, not uncertainty alone

Uncertainty identifies decisions that may be wrong. It does not establish that a stronger model will improve them. LoTIS decomposes escalation into error opportunity, conditional repair among base errors, conditional damage among base-correct decisions, and net repair mass.

The study evaluates three base models, two stronger models, and three tool-selection datasets: 3,790 MetaTool decisions, 3,264 StableToolBench decisions, and 1,153 retained BFCL decision points from 478 trajectories. Its lightweight gate ranks four logit-derived signals under held-out strong-token budgets. The public MIT-licensed repository includes core analyses, preprocessing, tests, configuration, and validation notes.

Why it matters:
- confidence-only routing can pay for escalations that repeat errors or damage correct actions;
- routing evaluation needs transition labels from base action to strong action;
- budgets should be measured in strong-model tokens, not only routed-request counts;
- tool selection is a clean boundary for learning before extending routing to full trajectories.

Fit in the stack: model routing, tool governance, cost control, and action-boundary evaluation.

Explore now:
- log base choice, strong choice, gold identity, repair, damage, and token cost;
- calibrate gates on held-out transition outcomes;
- compare net repair under equal strong-token budgets;
- begin with auditable percentile thresholds before learned online routing;
- shadow the gate until repair and damage rates are stable by tool family.

Artifact status: public code and validation documentation were inspected read-only. No code was cloned or executed.

Implementability score: **0.86**

Core source: [Beyond Error Detection v1](https://arxiv.org/abs/2612.11599v1)

Implementation artifact: [turainXW/LoTIS](https://github.com/turainXW/LoTIS)

## 2. Preserve failure identity through every adapter

A failed tool result can retain error text while losing the machine-readable failure status that drives model requests, retry budgets, and runtime policy. This study audits nine executed conversion paths across five open-source implementations: Microsoft Agent Framework Python and Go, Google ADK, LlamaIndex, and BeeAI TypeScript.

The authors classify one path as a directly supported defect, five as conditional, two as unresolved, and one as a permitted policy contrast. In Microsoft Agent Framework Python, two adjacent serializers independently mask failure state. In the Go analysis, 90 sequence-limit conditions and 270 instrumented traces show that identical final continue decisions can hide divergent internal error counters.

Why it matters:
- visible error text is insufficient when policy consumes a separate status field;
- fixing one serializer can leave a downstream serializer restoring success semantics;
- final outputs can match while hidden retry and termination state diverges;
- contract evidence is required before calling every semantic difference a defect.

Fit in the stack: protocol adapters, agent gateways, runtime policy, observability, and integration testing.

Explore now:
- define a canonical failure identity across protocol and host-runtime schemas;
- test failed, empty-error, successful, and mixed-sequence cases through the complete adapter chain;
- inspect outgoing provider requests and internal retry counters, not only final text;
- retain matched failure-channel and successful controls;
- classify findings as direct, conditional, unresolved, or intentional policy before repair.

Artifact status: the public artifact contains frozen screening data, contract packets, patches, saved receipts, manifests, and offline validators. It was inspected read-only and was not executed.

Implementability score: **0.96**

Core source: [When Failures Are Treated as Successes v1](https://arxiv.org/abs/2612.10809v1)

Reproducible artifact: [failure-identity-preservation](https://github.com/chuzhitairan/failure-identity-preservation)

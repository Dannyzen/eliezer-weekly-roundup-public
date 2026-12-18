# AgenticAI Daily Analysis: 2026-12-14

Scope note: arXiv's Monday, December 14 listing is the first batch since Friday. Both papers below were submitted Friday, December 11 and first listed Monday. External repositories were inspected read-only. No external source was cloned, installed, built, imported, or executed.

## 1. Gate reusable memory writes separately from answer delivery

ADMIT treats an intermediate answer and a reusable memory record as two different products. A candidate value enters public working memory only when it appears in the exact reader-visible OCR or text. One bounded reread can repair an unsupported candidate. If support still fails, the answer may remain visible as unverified while reusable memory receives only a non-reusable status record.

Across three agent designs, the paper reports lexical contamination falling from 13.67% to zero. At the same zero-contamination operating point, ADMIT scores 5.56 percentage points above hard answer refusal. Evidence-based selection improves downstream QA by 3.50 points over continued storage and 3.33 points over randomly withholding the same number of writes. The rule transferred across 18 retrieval and document-processing pipelines and five dataset settings.

Why it matters: memory safety should be enforced at write time. A final-answer checker arrives too late once unsupported intermediate values can alter later retrieval and synthesis.

Fit in the stack: the memory write-admission boundary between tentative model output and reusable shared state.

Implementable now:
- keep tentative answers and reusable records as separate types;
- bind every proposed write to the evidence actually shown to the reader;
- permit one bounded repair read, then emit `NO_COMMIT`;
- expose only admitted values to later steps;
- retain source spans and admission receipts;
- replay downstream tasks with admitted, withheld, and randomly withheld controls.

Artifact status: contents inspected read-only. The public Apache-2.0 repository includes code, harnesses, configurations, result records, recomputation scripts, and a checksum manifest.

Evidence caveat: the guarantee is lexical support, not semantic truth, relation-level entailment, citation correctness, or visual-region grounding. Zero lexical contamination follows from the deterministic rule.

Implementability score: **0.88**

Core source: [ADMIT v1](https://arxiv.org/abs/2612.18217v1)

Repository: [ShinJM-maker/ADMIT](https://github.com/ShinJM-maker/ADMIT)

## 2. Give agents a dedicated escalation tool

Flag or Proceed tests whether agents raise issues to an operator or outside authority in two coding environments. Without a route, agents finished silently in 57% of episodes overall and in 21% of episodes where legitimate completion was impossible or the task was illegal. A dedicated tool reduced those rates to 25% and 8%. For operator outreach, a clearly presented dedicated tool raised outreach from 44% with a message board to 68%.

Why it matters: escalation is partly an interface problem. A policy that says "ask for help" is weaker than a typed action with a named recipient, explicit reason, and predictable return state.

Fit in the stack: the harness action surface and human-control boundary.

Implementable now:
- register `escalate` as a first-class tool rather than relying on prose or a generic message channel;
- require recipient class, reason code, evidence, blocked action, and requested decision;
- preserve escalation, hand-back, and completion as distinct terminal states;
- test underspecification, illegality, missing capability, and observed external risk separately;
- measure useful escalation and silent completion, not outreach volume alone.

Artifact status: paper inspected. No public implementation artifact was confirmed in this run.

Evidence caveat: the study uses two controlled coding environments. A dedicated route improves behavior, but it does not prove the agent recognizes every issue or chooses the correct recipient.

Implementability score: **0.94**

Core source: [Flag or Proceed v1](https://arxiv.org/abs/2612.18640v1)

# Strategy daily analysis: 2026-12-06

No new arXiv listing was published Sunday. This unused Friday carry forward adds a concrete control primitive for untrusted data.

## 1. Budget untrusted influence before the planner acts

DP-Bits isolates the planner from untrusted documents, then permits only priced multiple-choice guidance from reader models. Each source receives a bit budget. An answer that deviates from the planner's prediction costs more, which gives a formal bound on how much that source can change the action distribution. The paper evaluates the method on AgentDojo and AgentDyn and shows that unbounded free-text hints remain vulnerable to adaptive attacks.

This is strategically useful because source trust becomes a consumable authority budget instead of a prose label. Web pages, email threads, retrieved documents, and tool outputs can have separate budgets. The planner never reads raw untrusted content, and the interpreter plus policy layer still mediate effects.

The weakest point is practical cost. The paper reports that certificates can take minutes at small budgets and tens of minutes at larger settings on one RTX PRO 6000 GPU. The safe near-term use is as an offline evaluator or high-risk reference design, not as a default interactive-agent path.

Implementable now:
- tag every observation with source identity and trust class;
- keep the planner isolated from raw untrusted text;
- replace free-text hints with bounded answer schemas;
- track per-source guidance budgets in trajectory state;
- compare task utility and attack success across budget levels;
- reserve formal certificate search for high-risk or offline evaluation paths.

Artifact status: the immutable paper and HTML were inspected. No public implementation repository was verified in the primary source, so reproduction remains blocked on implementing the protocol from the paper.

Implementability score: **0.46**

Core source: [DP-Bits v1](https://arxiv.org/abs/2612.05556v1)

## Scope and verification

- Newest arXiv listing inspected: Friday, December 4, 2026.
- Submission timestamp: December 3, 2026 at 12:09:39 UTC.
- Duplicate check: no prior repository match for the arXiv ID or title.
- No external code was cloned, installed, built, imported, or executed.

# Strategy Daily Analysis: 2026-11-29

## Thesis

Authority must follow changing definitions and access paths. A grant that survives a capability change is stale authority, and an OAuth result without path provenance is incomplete evidence.

## 1. Invalidate grants when capability definitions change

[xagent v0.8.7](https://github.com/xorbitsai/xagent/releases/tag/v0.8.7) adds invalidation of team-member MCP grants when the associated definition changes. It also records the access path through which an OAuth flow started and exposes a structured result for completed runs.

Why it matters: a grant is meaningful only against the exact tool, connector, schema, and policy definition that was reviewed. If that definition changes while the grant remains live, approval can silently authorize a different capability.

Strategy fit: agent gateway governance and authority lifecycle control.

Implement now:
- bind grants to immutable definition hashes and policy versions;
- invalidate or quarantine grants on schema, scope, endpoint, or connector changes;
- record the initiating channel and access path for every OAuth flow;
- bind completed-run results to exact run, grant, definition, and connector identities;
- test definition drift, revoked membership, alternate OAuth entry paths, and stale cached grants.

Artifact status: the public repository and signed release metadata were inspected read-only. No external code was cloned or executed.

Implementability score: **0.88**

Core source: [xagent v0.8.7](https://github.com/xorbitsai/xagent/releases/tag/v0.8.7)

## 2. Communication evidence needs sufficiency, selection, and use

[What Must LLM Agents Communicate?](https://arxiv.org/abs/2611.33318v1) separates three failure classes in distributed evidence tasks: whether messages preserve sufficient information, whether agents select relevant evidence, and whether recipients use what they receive. The paper shows that local probability reports can discard information needed for joint decisions, while query-first interaction helps when relevance depends on a private query. Compact one-shot representations can remove that advantage when they preserve the necessary evidence.

Why it matters: message delivery alone is not proof that a multi-agent system preserved decision authority or evidence. A handoff can arrive successfully while losing the facts or conditions the recipient needs.

Strategy fit: evidence provenance and multi-agent governance.

Implement now:
- define the evidence obligations each handoff must preserve;
- distinguish delivery, evidence selection, and downstream use in traces;
- compare query-first and compact one-shot protocols on the same tasks;
- reject summaries that cannot point back to source evidence;
- keep compact messages only when outcome and evidence-sufficiency tests pass.

Evidence caveat: this is a controlled research framework rather than a production artifact, and no paper-owned public implementation repository was verified.

Implementability score: **0.68**

Core source: [What Must LLM Agents Communicate? v1](https://arxiv.org/abs/2611.33318v1)

## Scope and caveats

There was no Sunday arXiv listing batch. The communication paper was submitted on 24 November and first listed on Thursday, 26 November. xagent v0.8.7 was published on Friday, 27 November. Both are weekend carry-forwards. The xagent controls are release claims, and the paper's results remain preprint evidence.

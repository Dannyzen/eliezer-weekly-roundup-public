# Strategy daily analysis: 2026-11-30

Today’s strategy signal is that agent context files are executable governance inputs. Their architectural claims need conformance checks against the code and explicit freshness evidence before agents can trust them.

## 1. Treat agent context files as checked architecture claims

“Does the Agent’s Map Match the Territory?” studies 41,090 path claims and 184 dependency rules from 3,602 context files across 3,346 engineered projects. It checks project paths against repository trees, replays claim history commit by commit, and evaluates dependency rules against imports. The authors estimate that 2.2% of path claims are real errors, find that 61% of claims that became stale were repaired, and report that 33 of 184 dependency rules were already broken when written. The exploratory agent-assisted commit comparison had only 14 new rule breaks and was not statistically significant.

The operational lesson is stronger than “keep AGENTS.md current.” Every path, boundary, forbidden dependency, and ownership assertion given to a coding agent should be a machine-checkable claim when possible. A context file without a conformance receipt is unverified input to a privileged worker.

Fit in the stack: coding-agent authority and evidence provenance. Context may guide planning, while permissions and release gates remain separate. Conformance receipts should bind the context-file revision, source commit, checker version, and exact claims evaluated.

Worth exploring now:
- extract path claims and verify them against the repository tree in CI
- compile dependency rules into architecture checks such as import-linter, ArchUnit, or custom graph assertions
- mark claims with source commit and last-verified receipt
- fail or warn on stale paths according to claim severity
- require agent-authored changes to refresh affected context claims

Caveat: dependency-rule extraction and agent-assisted-commit detection are imperfect proxies. The paper is strongest as evidence for automated conformance, not as proof that agent commits cause more drift.

Implementability score: **0.87**

Core source: [Does the Agent’s Map Match the Territory?, arXiv:2611.29916v1](https://arxiv.org/abs/2611.29916v1)

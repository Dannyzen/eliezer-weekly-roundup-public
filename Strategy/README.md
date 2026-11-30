# Strategy

The latest daily scan is 2026-11-30. Its thesis is that agent context files are policy-bearing inputs whose architectural claims need source-bound conformance receipts.

## Latest findings

### Treat agent context files as checked architecture claims

Summary: Path claims were usually accurate and often repaired when stale, while 33 of 184 dependency rules were already broken when written. AGENTS.md-style guidance needs source-checkable evidence rather than trust.

Analysis: [Treat agent context files as checked architecture claims](2026-11-30/sovereignty.md#1-treat-agent-context-files-as-checked-architecture-claims)

Core source: [Does the Agent’s Map Match the Territory?](https://arxiv.org/abs/2611.29916v1)

Implementable now:
- tree validation for path claims
- import-graph checks for dependency rules
- source commit and checker version on conformance receipts
- context refresh gates on affected agent-authored changes

Implementability score: **0.87**

## Browse

- [Daily synthesis](../roundups/2026-11-30.md)
- [Dated Strategy analysis](2026-11-30/sovereignty.md)
- [November 27 weekly synthesis](../roundups/2026-11-27.md)
- [Evidence provenance control plane](evidence-provenance-control-plane/evidence-provenance-control-plane.md)
- [Runtime governance](runtime-governance/runtime-governance.md)
- [Context-to-execution integrity](context-to-execution-integrity/context-to-execution-integrity.md)

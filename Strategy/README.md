# Strategy

The latest daily scan is 2026-11-29. Its thesis is that authority and evidence must remain bound to exact capability definitions, access paths, and handoff obligations.

## Latest findings

### Invalidate grants when capability definitions change

Summary: xagent v0.8.7 invalidates team-member MCP grants when definitions change, records OAuth initiation paths, and returns structured completed-run results.

Analysis: [Invalidate grants when capability definitions change](2026-11-29/sovereignty.md#1-invalidate-grants-when-capability-definitions-change)

Core source: [xagent v0.8.7](https://github.com/xorbitsai/xagent/releases/tag/v0.8.7)

Implementable now:
- definition hashes and policy versions on grants
- automatic invalidation on schema, scope, endpoint, or connector drift
- OAuth entry-path provenance
- run results bound to exact grant and capability identities

Implementability score: **0.88**

### Measure communication sufficiency, selection, and use

Summary: Distributed evidence can arrive while still failing the decision. The paper separates whether messages preserve sufficient information, select the relevant evidence, and influence the recipient correctly.

Analysis: [Communication evidence needs sufficiency, selection, and use](2026-11-29/sovereignty.md#2-communication-evidence-needs-sufficiency-selection-and-use)

Core source: [What Must LLM Agents Communicate?](https://arxiv.org/abs/2611.33318v1)

Implementable now:
- handoff evidence obligations
- distinct delivery, selection, and use telemetry
- query-first versus compact one-shot protocol tests
- source-linked summary acceptance gates

Implementability score: **0.68**

## Browse

- [Daily synthesis](../roundups/2026-11-29.md)
- [Dated Strategy analysis](2026-11-29/sovereignty.md)
- [November 27 weekly synthesis](../roundups/2026-11-27.md)
- [Agent gateway governance](agent-gateway-governance/agent-gateway-governance.md)
- [Evidence provenance control plane](evidence-provenance-control-plane/evidence-provenance-control-plane.md)

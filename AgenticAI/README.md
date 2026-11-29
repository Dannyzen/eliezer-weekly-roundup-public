# AgenticAI

The latest daily scan is 2026-11-29. Its thesis is that reliability depends on explicit protocols between model turns: deterministic routing tests, delta browser observations, and cancellation-safe memory work.

## Latest findings

### Test routing separately from reasoning

Summary: CypherMAS uses fixed graphs, encrypted messages, known decoders, and known optimal paths to isolate routing failures from reasoning failures. Successful systems still used redundant model calls, and reliability degraded with topology and diameter.

Analysis: [Test routing separately from reasoning](2026-11-29/reasoning.md#1-test-routing-separately-from-reasoning)

Core source: [CypherMAS](https://arxiv.org/abs/2611.33242v1)

Implementable now:
- deterministic routing fixtures with known shortest paths
- message identities, hop traces, and delivery receipts
- separate scores for delivery, redundancy, forgotten requests, and tool errors
- topology and diameter regression matrices

Implementability score: **0.84**

### Return observation deltas after browser actions

Summary: AgentOS now returns compact browser snapshots and classifies action results as unchanged, changed, or new. This makes repeated observation proportional to page change while retaining full snapshot fallbacks.

Analysis: [Return observation deltas after browser actions](2026-11-29/reasoning.md#2-return-observation-deltas-after-browser-actions)

Core source: [AgentOS 2026.11.27.post1](https://github.com/use-agent-os/agent-os/releases/tag/v2026.11.27.post1)

Implementable now:
- versioned compact page views
- stable references scoped to a view version
- delta responses with selector, depth, and full fallbacks
- stale-reference and missed-mutation recovery tests

Implementability score: **0.95**

### Settle every pending request during memory cancellation

Summary: agentproto fixed a worker-close race that could leave an index request unresolved, hold a process-wide build lock forever, and make later memory queries time out empty.

Analysis: [Cancellation must settle every pending memory request](2026-11-29/reasoning.md#3-cancellation-must-settle-every-pending-memory-request)

Core source: [agentproto November 27 release](https://github.com/agentproto/ts/releases/tag/release%2F2026-11-27)

Implementable now:
- exactly-once resolution or rejection for worker requests
- one cleanup path for close, exit, timeout, and cancellation
- cancellation-safe global locks
- dispose-during-build and immediate-rebuild tests

Implementability score: **0.92**

## Browse

- [Daily synthesis](../roundups/2026-11-29.md)
- [Dated AgenticAI analysis](2026-11-29/reasoning.md)
- [November 27 weekly synthesis](../roundups/2026-11-27.md)
- [Multi-agent orchestration](multi-agent-orchestration/multi-agent-orchestration.md)
- [Context economy](context-economy/context-economy.md)
- [Agent serving runtime](agent-serving-runtime/agent-serving-runtime.md)

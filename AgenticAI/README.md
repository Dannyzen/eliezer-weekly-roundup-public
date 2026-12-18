# AgenticAI

The 2026-12-18 scan treats runtime stability as an explicit contract at three layers: harness progress, browser delivery, and inference admission.

## Latest daily findings

### Stop self-induced harness livelock with progress events

Summary: context compaction can repeatedly evict one required input after another even when a deterministic worker reads the right files. Detect progress directly and stop sessions that consume compaction epochs without producing it.

Analysis: [Stop self-induced harness livelock](2026-12-18/reasoning.md#1-stop-self-induced-harness-livelock-with-progress-events)

Core source: [Self-Induced Livelock v1](https://arxiv.org/abs/2612.29384v1)

Explore now:
- typed progress events
- compaction-epoch counters
- repeated tool-signature detection
- loop-stop receipts and productive-retry controls

Implementability score: **0.94**

### Grade browser tools on delivered content

Summary: HTTP success does not prove usable evidence delivery. Use task-specific contracts for required text, records, links, and files across the sites an agent actually depends on.

Analysis: [Grade browser tools on delivered content](2026-12-18/reasoning.md#2-grade-browser-tools-on-delivered-content-not-http-success)

Core sources: [LexBench-Web-Fetch v1](https://arxiv.org/abs/2612.28703v1), [Webstone](https://github.com/lexmount/webstone), [dataset](https://huggingface.co/datasets/Lexmount/LexBench-Web-Fetch)

Explore now:
- Webstone v0.12.0
- versioned LexBench-Web-Fetch tasks
- private browser acceptance suites
- outcome, latency, and cost receipts

Implementability score: **0.95**

### Admit agent sessions below the all-miss capacity boundary

Summary: cached throughput is fragile under surge load. Calibrate all-miss throughput, measure active sessions and prefix hits, then cap, pause, park, or shed before cache collapse.

Analysis: [Put agent-serving admission below the all-miss boundary](2026-12-18/reasoning.md#3-put-agent-serving-admission-below-the-all-miss-boundary)

Core source: [Prefix-Cache Thrashing v1](https://arxiv.org/abs/2612.29390v1)

Explore now:
- SGLang and vLLM all-miss calibration
- prefix-hit and uncached-prefill telemetry
- per-replica session caps
- surge and recovery tests

Implementability score: **0.76**

## Browse

- [Daily roundup](../roundups/2026-12-18.md)
- [Dated AgenticAI analysis](2026-12-18/reasoning.md)
- [Latest weekly synthesis](../roundups/2026-12-04.md)
- [Agent harness architecture](agent-harness-architecture/agent-harness-architecture.md)
- [Trajectory-aware evaluation](trajectory-aware-evaluation/trajectory-aware-evaluation.md)
- [Agent serving runtime](agent-serving-runtime/agent-serving-runtime.md)

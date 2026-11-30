# AgenticAI

The latest daily scan is 2026-11-30. Its thesis is that model outputs become dependable only after deterministic compilation, downstream-use measurement, and explicit control policies.

## Latest findings

### Compile agent proposals into deterministic metamorphic tests

Summary: AMoRE lets a model discover candidate relations, then compiles and grades paired Playwright runs without further model calls. It compiled 63 of 100 attempts across five commercial sites, with 48 completing an initial paired run.

Analysis: [Compile agent proposals into deterministic metamorphic tests](2026-11-30/reasoning.md#1-compile-agent-proposals-into-deterministic-metamorphic-tests)

Core source: [AMoRE](https://arxiv.org/abs/2611.37418v1)

Implementable now:
- typed metamorphic-relation schemas
- Playwright source and follow-up executions
- deterministic observable comparators
- human promotion gates for generated relations

Implementability score: **0.90**

### Evaluate memory by downstream use, not retrieval volume

Summary: Across 1,440 task observations, Mem0 and Hindsight improved partial progress, while Pass@3 reached only 2.5%. Retrieval counts are activity metrics, not outcome metrics.

Analysis: [Evaluate memory by downstream use, not retrieval volume](2026-11-30/reasoning.md#2-evaluate-memory-by-downstream-use-not-retrieval-volume)

Core source: [Memory Matters, but Retrieval Is Not Enough](https://arxiv.org/abs/2611.35997v1)

Implementable now:
- matched stateless and memory-backed fixtures
- dependent-task progression metrics
- answer-overlap and marked-use telemetry
- model-by-memory interaction analysis

Implementability score: **0.82**

### Separate when to clarify from what to ask

Summary: A lightweight Wait, Track, Verify controller decides when an expensive model should inspect an evolving requirement. Within-turn clarification improved blocker response by 4.5 to 13.0 percentage points in the simulated-author study.

Analysis: [Separate when to clarify from what to ask](2026-11-30/reasoning.md#3-separate-when-to-clarify-from-what-to-ask)

Core source: [Interactive Prompting Assistant](https://arxiv.org/abs/2611.35585v1)

Implementable now:
- evidence thresholds for clarification
- cheap stateful controllers
- source-linked questions
- separate timing and question-quality evaluation

Implementability score: **0.72**

## Browse

- [Daily synthesis](../roundups/2026-11-30.md)
- [Dated AgenticAI analysis](2026-11-30/reasoning.md)
- [November 27 weekly synthesis](../roundups/2026-11-27.md)
- [Agent harness architecture](agent-harness-architecture/agent-harness-architecture.md)
- [Memory systems](memory-systems/memory-systems.md)
- [Coding-agent control plane](coding-agent-control-plane/coding-agent-control-plane.md)

# AgenticAI Research: 2026-12-10

Today's implementation signal is that agent evaluation must preserve the decision boundary. Context systems should be tested on counterfactual actions, and cost studies should meter the deployed harness instead of pricing token counts after the fact.

## 1. Test whether retained context changes the action

CATCH evaluates context management before a late-bound probe reveals what information matters. Each case is a length-matched counterfactual pair that differs in one necessary event and requires a different state and action. Its paired compositional success metric gives credit only when both variants produce the correct state and action.

Why it matters: ordinary recall tests reward isolated fact recovery. Long-running agents need the right multi-event state and the decision rule that turns it into an action. CATCH separates three failures that final task success collapses: state unavailable, state unreadable, and state recovered but not actionable.

Evidence: across 14 routes, three access envelopes, eight relation families, and 32K to 128K token trajectories, pre-probe active-context routes reached 0 to 26.3% PCS on the source-native split. Post-probe raw-history retrieval reached 81.3 to 98.8%. On Fresh Semantic-Hard, lexical and dense retrieval fell to 13.8 to 21.3%, while a generated-query route reached 86.3%.

Fit in the stack: trajectory evaluation, context economy, memory retrieval, and state-to-action testing.

Implementable now:
- Create paired replay fixtures that differ in one decision-critical event.
- Freeze the retained context before revealing the final query.
- Score state correctness and action correctness separately.
- Add generated-query retrieval as a measured route, not an assumed default.

Artifact status: the paper links a public CATCH-Bench repository. It was identified from the paper and inspected only through read-only public metadata during this run. No source was cloned or executed.

Implementability score: **0.86**

Core source: [CATCH v1](https://arxiv.org/abs/2612.15367v1)

Artifact: [Deeeeex/CATCH-Bench](https://github.com/Deeeeex/CATCH-Bench)

## 2. Meter cost at the gateway and divide by solved work

Six Pitfalls in Measuring the Cost of Coding Agents shows that token volume, posted price, and one benchmark run do not establish agent cost. The study compares programmatic code-mode tool calling with native tool calling across six models from five providers, four other open-source harnesses, and two task suites under a preregistered protocol.

Why it matters: cache accounting, cache breakpoints, execution order, missing provider fields, task quality, and suite selection can each reverse or materially resize the result. Cost claims without these controls are fragile.

Evidence: pricing tokens without cache accounting reversed the sign of the code-mode effect for three of six models. Moving one cache breakpoint made the same matrix 3.4 times cheaper. One configuration varied 1.75 to 3.82 times with execution slot. A configuration that looked 54% more expensive per task was 101% more expensive per solved task. The first-suite pattern did not replicate across providers on the second suite.

Fit in the stack: observability, model routing, harness evaluation, provider accounting, and cost-quality governance.

Implementable now:
- Record provider-reported cache splits and billed usage at the gateway.
- Counterbalance execution order and rerun unchanged cells.
- Report cost per solved task beside cost per task.
- Require a second task suite before promoting a cost optimization.
- Preserve raw run records and a checksummed analysis manifest.

Artifact status: the public artifact exposes gateway logs, run records, analysis code, a checksummed manifest, and documented verification commands. It was inspected read-only. No source was cloned or executed.

Implementability score: **0.90**

Core source: [Six Pitfalls in Measuring the Cost of Coding Agents v1](https://arxiv.org/abs/2612.15434v1)

Artifact: [Max6617/agent-cost-pitfalls](https://github.com/Max6617/agent-cost-pitfalls)

# AgenticAI daily analysis: 2026-12-01

Today's strongest signal is that state transitions deserve first-class evaluation. A capable agent can complete ordinary tasks and still mishandle corrected requirements, ambiguous side effects, approval resumes, or retries. The harness must preserve obligations, classify outcome uncertainty, inspect live state, and permit replay only when the effect is proven safe.

## 1. Evaluate correction handling and ambiguous outcomes separately

AGIBenchmark evaluates 24 synthetic task families under three matched conditions: final information from the start, an explicit correction that preserves the final obligations, and ambiguous operation status where an effect either committed or did not. Fifteen open-weight configurations ran through the OpenHands Software Agent SDK for 1,080 episodes under a frozen resource contract.

The separation matters. Across 360 configuration-task pairs, explicit corrections produced 52 success-to-failure transitions and 20 failure-to-success transitions. In the ambiguous-outcome condition, the post-hoc operation-matched analysis found no successful target-covering state query or successful related retry in 310 triggered episodes. Ordinary completion scores therefore hide whether the agent can preserve revised obligations and reconcile uncertain effects.

Fit in the stack: stateful-agent evaluation and recovery harness. Add correction, lost-reply, partial-commit, and stale-observation variants to every consequential workflow.

Worth exploring now:
- matched task fixtures with unchanged final obligations
- hidden committed and uncommitted worlds for ambiguous replies
- deterministic final-state and process-constraint scorers
- explicit state-query and replay-safety telemetry
- OpenHands SDK and Ollama as reproducible evaluation substrates

Caveat: the benchmark uses synthetic tasks and open-weight configurations. Its strongest contribution is the condition design, not a universal model ranking.

Implementability score: **0.84**

Core source: [AGIBenchmark, arXiv:2611.40700v1](https://arxiv.org/abs/2611.40700v1)

## 2. Treat retry safety and approval state as SDK invariants

OpenAI Agents JS 0.23.0 packages several failure-mode fixes into one release: hosted MCP retries now require replay-safety evidence, timed-out streams cannot retry when the provider marks replay unsafe, nested approvals survive custom output extraction, pending shell and computer approvals defer automatic compaction, redacted tool results remain in session history, and persisted secret references require a current trusted manifest.

These are related controls. Recovery is correct only when the runtime retains the exact approval, effect, secret, and session identities needed to decide what may happen next. A transcript alone is insufficient because compaction, callbacks, transport loss, and provider retry semantics can each erase or distort that state.

Fit in the stack: agent SDK lifecycle and durable recovery. Use the release as an implementation reference, then build provider-neutral fixtures for approval interruption, unsafe replay, out-of-order completion, compaction, and startup failure.

Worth exploring now:
- [openai/openai-agents-js](https://github.com/openai/openai-agents-js), inspected read-only
- explicit replay-safe, replay-unsafe, and unknown labels on effect calls
- approval records stored outside compactable conversation text
- trusted-manifest binding for restored environment values and secrets
- interruption tests that assert final state and retained receipts

Implementability score: **0.92**

Core source: [OpenAI Agents JS 0.23.0](https://github.com/openai/openai-agents-js/releases/tag/%40openai%2Fagents-core%400.23.0)

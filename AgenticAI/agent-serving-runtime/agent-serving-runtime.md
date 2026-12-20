# Agent Serving Runtime

Last updated: 2026-09-09

Core sources:
- AGENTSERVESIM: https://arxiv.org/abs/2606.09613v1
- Improving token efficiency in GitHub Agentic Workflows: https://github.blog/ai-and-ml/github-copilot/improving-token-efficiency-in-github-agentic-workflows/
- Token Budgets: https://arxiv.org/abs/2606.04056

## Thesis

Agent serving is not normal LLM serving with more requests. A multi-turn agent is a stateful program that alternates model calls, tool waits, file reads, user pauses, verifier checks, retries, and cache reuse. The serving runtime needs to schedule the program, not only the prompt.

## June 9 update: simulator-first routing for multi-turn agents

AGENTSERVESIM makes the missing runtime layer explicit. Request-level serving simulators optimize around isolated prompts, batch size, and model throughput. Agent workloads add turn dependencies, external tool gaps, reusable KV state, memory hierarchy choices, routing policy, and arrival-rate interactions. Testing every serving design directly on accelerators is expensive, so simulation becomes the cheap way to compare policies before production rollout.

The useful lesson is to connect the agent trace to the serving layer. If a trace records when the model was thinking, when a tool was running, when the agent paused, when KV could be reused, and when a verifier forced a retry, that trace can become simulator input. The router can then choose with evidence instead of treating every turn as stateless.

## What to build now

- Emit serving-relevant trace events: model turn, tool call start/end, wait state, retry, verifier decision, cache reuse, selected model, effective model, queue delay, and cost.
- Replay recent agent traces through a simple simulator before changing routing, batching, cache, or hardware policy.
- Compare policies by task-level latency, wall-clock time, dollar cost, failure rate, and user-visible wait, not only tokens per second.
- Treat tool-induced gaps as scheduling opportunities, but preserve privacy and tenant isolation when reusing cache or moving workloads.
- Calibrate simulator predictions against live serving telemetry before trusting them for online routing.

## June 22 update: serving policy needs runtime-level trace fields, not framework names

Google ADK and tRPC-Agent-Go reinforce the serving-runtime point from the application side. If an agent framework exposes graph workflows, tasks, sessions, memory, tool calls, retries, and cancellation, the serving layer can treat an agent as a stateful program rather than a pile of unrelated chat completions.

The practical move is to preserve serving-relevant fields regardless of framework: workflow node, agent role, model call, selected model, session ID, memory touch, tool wait, retry reason, cancellation, human pause, cache reuse, latency, and cost. Without those fields, model routing and capacity planning stay blind.

Sources:
- [ADK docs](https://adk.dev/)
- [tRPC-Agent-Go](https://github.com/trpc-group/trpc-agent-go)

## June 30 update: TraceLab turns coding-agent serving into a measured workload

TraceLab gives this topic the missing public baseline. The paper reports roughly 4,300 coding-agent sessions, about 350,000 LLM steps, and about 430,000 tool calls from Claude Code and Codex usage. The project page exposes a public pool with 357,161 agent steps and 432,510 tool calls.

Practical lesson:
- log agent steps, model calls, tool calls, prefix-cache reuse, append length, compactions, human waits, retries, and costs as first-class serving fields;
- compare local coding-agent traces against TraceLab before changing cache, batching, or model-routing policy;
- make tool latency and human-paced gaps scheduler inputs, not analytics afterthoughts;
- optimize by task-level wall-clock, cost, and failure rate, not only tokens per second.

Source:
- [TraceLab](https://arxiv.org/abs/2606.30560v1)
- [SyFI TraceLab project](https://tracelab.cs.washington.edu/)
- [uw-syfi/TraceLab](https://github.com/uw-syfi/TraceLab)

## What to avoid

- Treating every agent turn as a fresh stateless chat request.
- Routing only by model price or benchmark rank while ignoring tool waits and cache locality.
- Keeping serving logs separate from agent traces, which makes replay and attribution impossible.
- Optimizing accelerator utilization while making the user-visible task slower.

## Implementability score

0.58

A small offline simulator over existing traces is feasible now. Production-grade scheduling is harder because it needs calibrated latency models, cache policy, privacy boundaries, and enough real traffic to avoid optimizing for fake traces.


## July 30 update: supervision is a runtime surface

AgentGUI makes the operator loop concrete for Hermes-class agents. Long-running work needs normalized live events, compact trajectory views, visible artifacts, and explicit intervention controls. The important primitive is not the pixel-art interface. It is the mapping from a run event to an operator decision and then to a measured recovery.

Practical lesson:
- normalize model turns, tool calls, file changes, waits, verifier results, and interventions;
- keep pause, redirect, model switch, terminate, and artifact release outside worker authority;
- preserve pre-intervention state, operator action, post-intervention state, and outcome under one run ID;
- measure time-to-diagnosis, false alarms, recovery rate, and operator workload;
- treat automated manager audits as a second policy layer, not as independent proof.

Artifact caveat: the repository is populated and MIT-licensed, but the user study is small and the automated audit test covers one quantitative completion task.

Sources:
- [AgentGUI](https://arxiv.org/abs/2607.26300v1)
- [eth-medical-ai-lab/agent-gui](https://github.com/eth-medical-ai-lab/agent-gui)
- [AgentGUI project](https://agent-gui-project.github.io/)

## September 4, 2026 update: the serving adapter is part of the measurement

Interface-Induced Trajectory Censoring shows that a tool-call rate read off the serving stack can be zero while the model emits well-formed calls. On BFCL v4, changing only the adapter moves 0.00 to 0.96 / 0.19. Qwen2.5-Coder 32B emits 80/100 well-formed calls while the hermes parser reports 0/100. GRPO can raise pass@1 while multi-turn rescues stay flat.

Practical lesson:

- log raw completion bytes, parser output, and executor admissions as three counters
- run a template-by-parser 2x2 before publishing a tool-call score
- fail closed when HTTP 200 returns empty `tool_calls` but the completion contains a call
- read ERRATA.md before citing the training numbers

The public repository is populated. No clone or execute from this cron.

Implementability score: 0.80

Sources:

- [Interface-Induced Trajectory Censoring](https://arxiv.org/abs/2609.03966v1)
- [nebula-1999/Interface-Induced-Trajectory-Censoring](https://github.com/nebula-1999/Interface-Induced-Trajectory-Censoring)

## September 5, 2026 update: speculate into a snapshot, commit on first-action match

Speculative Macro Commit drafts multi-step macros with a cheap model on an isolated environment snapshot. The official actor commits the remainder only when its next tool call matches the first drafted action. AppWorld wall time falls 44.9% versus sequential execution, with TGC 70/168 to 68/168. Do not expose mined macros as extra tools and hope the model selects them.

Implementability score: 0.55

Source: [Speculative Macro Commit](https://arxiv.org/abs/2609.03236v1)


## Working conclusion

The agent-serving runtime should become an evidence layer between traces and routers. First trace the program, then simulate routing and cache policies, then deploy only the policies whose predicted gains survive real telemetry.

## September 9, 2026 update: runtime state, not model prose, owns completion

The Unreliable Progress Bar separates environment-owned lifecycle truth from model status reports and final task success. Stage-dependent gaps, premature completion, post-done false reporting, omission, and tool-use divergence show that a model cannot safely be its own progress bar.

Practical lesson:
- compute progress from durable state and pending obligations;
- treat model status as a proposal, not a transition trigger;
- score emission, value, withholding, and task success separately;
- freeze the runtime oracle before reading model output;
- test cancel, timeout, retry, handoff, and post-completion checkpoints.

Implementability score: 0.90

Source: [The Unreliable Progress Bar](https://arxiv.org/abs/2609.08589v1)

## September 17, 2026 update: tool progress belongs to the serving runtime

A running tool knows more about its remaining work than a scheduler can infer before the call. Across four public agent corpora, explicit progress was several times to an order of magnitude more accurate than published predictors at cache-decision points. Small engine hints reduced post-tool p90 TTFT by 20.7 percent with HBM and 20.8 percent with HBM plus DRAM against LRU.

Practical lesson:
- emit monotonic progress outside model context;
- preserve request and progress-token identity;
- rate-limit updates and cap scheduling benefits from untrusted reports;
- replay cache retention, offload, and prefetch decisions before online deployment;
- bind latency gains to exact workload, engine, and memory-tier configuration.

Artifact caveat: no paper-specific implementation repository was found. The paper links a public trace dataset, MCP progress semantics, and existing serving-system issue surfaces. The result needs reproduction on the target engine.

Implementability score: 0.72

Sources:
- [Ask the Tool, Don't Guess](https://arxiv.org/abs/2609.18849v1)
- [MCP progress](https://modelcontextprotocol.io/specification/2025-06-18/basic/utilities/progress)
- [Exgentic agent traces](https://huggingface.co/datasets/Exgentic/agent-llm-traces)

## November 9, 2026 update: preserve expert cooperation during compression

HOPE makes MoE compression workload-aware by recording pairwise expert co-activation and contribution statistics, then solving for a prune-set that preserves cooperative structure. At 50 percent pruning, it reported an average rank of 1.58 across five methods and preserved Qwen3.5-35B-A3B performance on SWE-Bench Pro.

Practical lesson:
- calibrate on representative agent trajectories;
- compare against first-order pruning at identical budgets;
- retain the calibration identity and prune-set JSON;
- gate promotion on target agent quality, general quality, memory, and latency;
- treat the exact checkpoint and serving stack as part of the result.

Artifact caveat: the public Apache-2.0 package is small, has no releases, and requires large-model calibration infrastructure. It was inspected read-only and not executed.

Implementability score: 0.58

Sources: [implementation walkthrough](https://huggingface.co/blog/amazon/higher-order-pruning-experts), [paper v3](https://arxiv.org/abs/2609.18916v3), [package](https://github.com/awslabs/HOPE)

## November 20, 2026 update: held environments are the capacity unit

Held While Waiting shows that model-wait time dominates agent sessions while many managed runtimes reserve a dedicated environment until the client closes the conversation or an idle timeout expires. Across 3,549 deployed steps, estimated framework work was 5 to 40 milliseconds against a 2.7-second median model wait.

Immediate control:
- close terminal sessions explicitly;
- measure held-environment seconds and idle-retention time;
- benchmark with real waits;
- simulate multiplexing against recorded workloads.

The public artifact includes shipped measurements, capacity checks up to 400 concurrent sessions, a nine-platform survey, and workload-driven simulations.

Implementability score: 0.82

Sources:
- [Held While Waiting](https://arxiv.org/abs/2611.26480v1)
- [agent-runtime-capacity](https://github.com/MEKHALA/agent-runtime-capacity)

## November 22, 2026 update: park waits as durable session state

Cloudflare Agents SDK v0.34.0 exposes a practical capacity control: a Pi tool can park for a person, deadline, or another session signal while its Durable Object hibernates and holds no invocation. The runtime resumes the tool when the bound signal arrives or the deadline passes.

Immediate control:
- persist the park reason, tool-call identity, deadline, and expected signal;
- deliver signals idempotently;
- resume from durable session history;
- test duplicate signals, timeout, cancellation, and authorization renewal;
- version the conversation schema because Pi 1.6 sessions cannot roll back to Pi 1.5.

Evidence caveat: this is a Cloudflare-specific release and was not executed in this scan. The semantics are portable, while the exact hibernation and migration behavior is platform-specific.

Implementability score: 0.85

Source: [Cloudflare Agents SDK Pi 1.6 changelog](https://developers.cloudflare.com/changelog/post/2026-11-20-pi-harness-pi-1-6/)

## November 24, 2026 update: score the serving substrate

MASSys shows that multi-agent quality depends on queueing, backend, load, cache pressure, tool latency, retry policy, and deadlines. Evaluated-only quality can stay stable while useful quality over all submitted jobs collapses.

Practical lesson:
- replay identical candidate-task assignments across serving cells;
- count submitted, completed, execution-successful, evaluated, and correct jobs separately;
- measure queue wait, P95 runtime, deadline termination, tool latency, tokens, and KV-cache pressure;
- bind every score to exact runtime, hardware, model, load, and policy identities;
- use effective quality over all submissions as the production metric.

Evidence caveat: the public repository is newly released, has no tagged release, and was inspected read-only. The paper's strongest sweeps use H200 serving cells and may not transfer directly to smaller deployments.

Implementability score: 0.62

Sources: [MASSys paper v1](https://arxiv.org/abs/2611.28671v1), [repository](https://github.com/MAS-Sys-Bench/MAS-Sys), [trace dataset](https://huggingface.co/datasets/MAS-Sys/MAS-Sys-Traces)

## November 29, 2026 update: settle pending memory work on cancellation

agentproto fixed a worker-close race that could strand an index request, retain a process-wide build lock, and make later memory queries time out empty.

Practical lesson:
- resolve or reject every worker request exactly once;
- converge close, exit, timeout, and cancellation on one cleanup path;
- release global locks under every terminal path;
- test dispose during build and reconcile;
- verify immediate rebuild and query recovery after cancellation.

Implementability score: 0.92

Source: [agentproto November 27 release](https://github.com/agentproto/ts/releases/tag/release%2F2026-11-27)

## December 18, 2026 update: admit sessions against all-miss capacity

Prefix-cache hits can disappear under a short multi-turn surge, leaving queues and uncached prefill work growing after the surge ends. Calibrate each pool's cache-disabled throughput, then cap, pause, park, or shed sessions before active load crosses that stability boundary. Make spillover routing aware of the destination pool's cache pressure.

Implementability score: 0.76

Source: [Prefix-Cache Thrashing v1](https://arxiv.org/abs/2612.29390v1)

## December 20, 2026 update: expose readiness per capability

agentproto now separates source checkout, dependency installation, and type checking into typed states. Sessions can begin with sources ready while commands wait for the exact capabilities they require.

Practical lesson:
- model source, dependency, type-check, credential, sandbox, and network readiness separately;
- bind each command to explicit prerequisites;
- preserve failed and cancelled states with recovery messages;
- test scheduler-slot release and reacquisition around waits.

Implementability score: 0.88

Source: [agentproto December 19 release](https://github.com/agentproto/ts/releases/tag/release/2026-12-19)

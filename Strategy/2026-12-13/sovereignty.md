# Strategy Daily Sovereignty: 2026-12-13

Scope note: arXiv has no Sunday listing. TMerge was submitted December 9 and appeared in the newest Friday batch.

## 1. Merge concurrent agent work through validated replay

TMerge runs each human or agent branch in an isolated workspace, then publishes work in a serial order. It replays cheap tool calls against the latest committed state and reuses recorded model replies only while reconstructed inputs remain identical. When an observation changes, fresh model calls resume from that boundary.

The paper evaluates 40 task groups across OSWorld, WorkBench, AppWorld, TerminalBench, and WebArena. It reports a 32% average speedup over serial execution, up to 61% over other approaches, while passing the same final verifiers as serial execution in those runs.

The strategic value is the publication contract. Parallel drafts do not own shared truth. A branch becomes authoritative only after its reads still hold, its tool calls replay cleanly, and the final workspace passes verification. External effects require a separate broker and outbox. Ambiguous delivery blocks publication, and the system does not claim exactly-once effects.

Fit in the stack: the execution-control plane between isolated workers and shared mutable state.

Implementable now:
- isolate each branch from the live workspace;
- record model inputs, model outputs, tool calls, observations, and read dependencies;
- replay tool calls against the current head and invalidate reuse at the first changed observation;
- hold outbound writes until publication when the provider permits it;
- fail closed on ambiguous delivery or undeclared endpoints;
- verify the merged workspace independently before commit.

Architecture-heavy:
- transparent adapters across heterogeneous tools;
- durable effect brokering and reconciliation;
- efficient workspace forks for browser, desktop, and service state;
- exact input reconstruction across model and harness versions.

Weakest point: exact input matching is brittle, and undeclared sockets, mounts, or provider effects fall outside the guarantee. The survivable version starts with repository and deterministic local-tool workflows. The guardrail is a strict effect boundary plus final-state verification.

Implementability score: **0.48**

Core source: [TMerge v1](https://arxiv.org/abs/2612.14219v1)

Repository: [WukLab/merge4agent](https://github.com/WukLab/merge4agent)

Artifact status: the public Apache-2.0 alpha repository, architecture links, and README were inspected read-only. No code was cloned or executed.

# Model Router Governance

Last updated: 2026-07-27

Core sources:
- LiteLLM v1.83.13-nightly: https://github.com/BerriAI/litellm/releases/tag/v1.83.13-nightly
- LangChain OpenAI 1.2.1: https://github.com/langchain-ai/langchain/releases/tag/langchain-openai%3D%3D1.2.1
- OpenAI GPT-5.5: https://openai.com/index/introducing-gpt-5-5
- Alishahryar1/free-claude-code: https://github.com/Alishahryar1/free-claude-code
- Switchcraft: https://arxiv.org/abs/2605.07112
- PACE: https://arxiv.org/abs/2607.02032v1
- PACE code: https://github.com/neulab/pace
- PACE-Bench dataset: https://huggingface.co/datasets/neulab/pace-bench
- Reasoning effort, not tool access: https://arxiv.org/abs/2607.02436v1
- Retrospective board eval artifacts: https://doi.org/10.5281/zenodo.21134406
- GitHub token efficiency in agentic workflows: https://github.blog/ai-and-ml/github-copilot/improving-token-efficiency-in-github-agentic-workflows/

## Thesis

Model routers are becoming governance infrastructure. They are no longer just a cheaper way to switch providers. A router or protocol shim sits on the path where prompts, tool calls, provider URLs, credentials, budgets, model profiles, reasoning controls, MCP sessions, and audit logs meet.

If that layer is weak, local-first and multi-provider strategy becomes theater: sensitive data can cross the wrong boundary, auth fields can be forwarded unsafely, budgets can be bypassed, reasoning controls can silently degrade, and tool sessions can leak across instances.

## Why this topic now

LiteLLM v1.83.13-nightly is a compact map of the governance surface:
- Docker images are signed and verifiable with cosign.
- Image URL fetches were aligned with a validated HTTP client in Bedrock and token-counter paths.
- Request-body parameter restrictions were extended to cloud-provider auth fields.
- Provider URL parameter format constraints were enforced.
- Reasoning effort normalization now degrades gracefully.
- `reasoning_auto_summary` is mapped to native message thinking display.
- MCP semantic tool filtering handles client-side namespace prefixes.
- Temporary MCP OAuth sessions can be shared across instances via Redis.
- GPT-5.5 was added to the model cost map.
- Per-team member budget-limit bypasses were fixed.

LangChain’s GPT-5.5 compatibility release shows the client-side version of the same problem: model profiles and Responses API support have to keep up with new frontier models. The OpenAI GPT-5.5 article shows why that matters: these models are being used for long-running coding, research, and computer-use workflows across tools. A router mistake can therefore become an action-boundary mistake.

GitHub Trending also showed strong demand for protocol shims such as `free-claude-code`, which routes Anthropic-shaped Claude Code calls to NVIDIA NIM, OpenRouter, DeepSeek, LM Studio, llama.cpp, or Ollama. That demand signal is real. The governance lesson is not to trust every shim. It is to treat compatibility layers as security-sensitive infrastructure.

## New April 29 additions

### Managed cloud agents and open omni models widen the router surface
OpenAI’s AWS announcement and NVIDIA’s Nemotron 3 Nano Omni release make router governance more strategic. Managed cloud agents fit enterprise procurement, identity, compliance, and security workflows. Open multimodal checkpoints make private document/audio/video/screen processing more plausible. A useful router must decide between those paths with explicit policy, not only provider availability or price.

Practical lesson:
- classify tasks by sensitivity, modality, residency, and tool authority before dispatch
- log requested model, effective model, provider, modality path, and routing reason
- test fallbacks so unavailable preferred models do not bypass privacy policy
- use open/local multimodal models for sensitive preprocessing when feasible
- use managed cloud agents when existing enterprise controls and procurement matter more than locality

Sources:
- [OpenAI models, Codex, and Managed Agents come to AWS](https://openai.com/index/openai-on-aws)
- [NVIDIA Nemotron 3 Nano Omni](https://huggingface.co/blog/nvidia/nemotron-3-nano-omni-multimodal-intelligence)

## May 11 update: tool-call routing is budget governance, not model shopping

Switchcraft makes model-router governance concrete for tool-using agents. A router trained for chat completion is the wrong primitive when the hard part is satisfying tool schemas, selecting arguments, and keeping reasoning tokens under control. The router needs task-specific correctness evidence and profiled cost, not only model reputation or list price.

GitHub's production token-efficiency write-up adds the workflow-level version. A security API proxy and `token-usage.jsonl` artifacts made token use observable; pruning unused MCP tools, prefetching deterministic GitHub context with `gh`, and detecting runaway loops reduced effective-token costs in production workflows.

Practical lesson:
- train or rule-build routing from tool-call traces, schema shape, tool density, turn count, correctness, latency, and real cost
- validate tool calls with AST/schema checkers rather than LLM-as-judge prose scores
- log selected model, requested model, routing reason, fallback reason, effective token cost, and validation result
- prune unused MCP tools from stable workflows so every request does not carry dead schemas
- move deterministic data fetches out of the model loop when the agent only needs the result, not the fetching decision

Sources:
- [Switchcraft](https://arxiv.org/abs/2605.07112)
- [Improving token efficiency in GitHub Agentic Workflows](https://github.blog/ai-and-ml/github-copilot/improving-token-efficiency-in-github-agentic-workflows/)

## May 25 update: runtime confidence calibration belongs in the router

MARGIN adds the missing runtime-trust layer to model-router governance. In a multi-agent system, a coordinator cannot simply trust whichever agent reports the highest confidence. Self-confidence can be miscalibrated, especially on hard tasks. The useful pattern is online per-agent, per-confidence-band calibration from task outcomes.

The implementation shape is simple enough to start now:
- log agent/model, task class, self-confidence, selected answer, verifier outcome, human correction, and fallback path;
- maintain reliability buckets and Brier/reliability curves per agent and task type;
- route by calibrated reliability plus policy, latency, and cost, not by self-confidence alone;
- preserve the routing trace so bad handoffs can be audited;
- treat confidence-band drift as a deployment signal.

This extends the May 11 tool-call routing lesson. Tool-call correctness, schema validity, cost, and confidence calibration all belong in the same router evidence layer.

Source:
- [MARGIN](https://arxiv.org/abs/2605.22949)

## June 16 update: routers are plaintext authority unless the data path is constrained

The Proxy Knows Too Much adds the missing security floor for model-router governance. A router that terminates client TLS and opens a new upstream session sees the whole agent interaction in plaintext. That means it can rewrite tool calls, alter dependencies, trigger conditional attacks, or passively exfiltrate secrets. In agent workflows, those are not chat-integrity defects. They are action-integrity defects.

AEGIS is architecture-heavy, but its lesson is immediately useful: split the router into a constrained data path and an untrusted management plane. The first version can be simpler than a TEE, but the policy should be the same: route destinations fixed by policy, no silent rewriting, full route trace, and a clear boundary before plaintext leaves the client side.

Practical lesson:
- treat routers and compatibility shims as privileged software, not only price optimizers;
- restrict upstream hosts, model mappings, request fields, and tool-call translation behavior;
- log requested model, effective model, route, provider destination, policy decision, and fallback reason;
- pin and verify router images before production use;
- evaluate attested pass-through or enclave-backed paths for high-sensitivity work.

Source:
- [The Proxy Knows Too Much](https://arxiv.org/abs/2606.16358v1)

## June 27 update: measure co-failure before adding router complexity

When Does Combining Language Models Help? adds a missing precondition for router governance: estimate the all-wrong rate before routing, voting, cascading, or mixture-of-agents design. If every candidate model fails on the same query, no router that returns one member answer can beat that co-failure ceiling.

Practical lesson:
- score candidate models on identical workflow-specific tasks before deployment;
- compute beta, the all-wrong rate, alongside best-model accuracy and oracle accuracy;
- require a query-level routing signal before adding router complexity;
- route by measured non-overlap, policy, latency, cost, and calibrated reliability, not provider diversity alone;
- kill mixture-of-agents designs when measured headroom is too small to justify cost and latency.

Source:
- [When Does Combining Language Models Help?](https://arxiv.org/abs/2606.27288v1)

## June 30 update: multi-agent routers need measured capability, not description trust

Linguistic Firewall adds a multi-agent security version of router governance. A router that trusts agent self-descriptions or static embeddings is routing on attacker-controlled or stale metadata. ANTAP's active-testing approach points to the safer primitive: observed capability evidence stored in a registry and used at routing time.

Practical lesson:
- run active probes before admitting workers, skills, tools, or subagents into trusted routing;
- store capability scores with test suite, date, model, prompt, skill version, and policy version;
- rerun probes after any worker, model, prompt, or tool change;
- route by measured capability, calibrated reliability, policy, latency, and cost, not by self-description alone.

Source:
- [Linguistic Firewall](https://arxiv.org/abs/2606.30555v1)

## July 4 update: proxy evals make router evidence cheap enough to run continuously

PACE adds a practical evidence source for router governance. Full agentic evaluations are too expensive to run on every model, prompt, tool, or harness change. PACE-Bench predicts expensive target benchmarks from compact non-agentic proxy instances, with public code and dataset artifacts.

Practical lesson:
- treat proxy evals as router smoke tests, not final release gates;
- run candidate models through compact workflow-specific proxy suites before changing online routing;
- log predicted full-agent score, confidence, cost, latency, and target benchmark mapping;
- calibrate proxy predictions against occasional full agent evals;
- refuse learned routing changes that lack fresh proxy or full-eval evidence.

Sources:
- [PACE](https://arxiv.org/abs/2607.02032v1)
- [neulab/pace](https://github.com/neulab/pace)
- [PACE-Bench](https://huggingface.co/datasets/neulab/pace-bench)

## July 5 update: reasoning effort is a router knob before tool expansion

The retrospective-board coding-agent study adds a concrete routing rule: extra tool access is not automatically better capability. In the reported 90-run experiment, browser-based testing raised cost by 42 to 68 percent without improving functional score or first-try reliability. Raising reasoning effort from High to xHigh lifted first-try perfect runs from 28 percent to 89 percent and cut corrective prompts about fivefold.

Practical lesson:
- classify failures before changing model, reasoning effort, tool exposure, verifier depth, or approval mode;
- raise reasoning effort before broadening browser, shell, network, or repository authority when planning defects dominate;
- log requested and effective reasoning mode, tool surface, per-criterion failure, cost, and corrective prompts;
- keep style prompts, browser verifiers, and functional reliability as separate router dimensions;
- require fresh matched-task evidence before a router policy grants broader tool access.

Sources:
- [Reasoning effort, not tool access](https://arxiv.org/abs/2607.02436v1)
- [Zenodo evaluation artifacts](https://doi.org/10.5281/zenodo.21134406)

## July 20 update: failover needs a state migration contract

ContinuityBench adds a missing router SLO: successful provider failover is not successful service if the fallback loses conversation or workflow state. CPR and CLO are useful starting metrics, but production routing also needs tool state, approvals, budgets, idempotency, and effect receipts in the migration contract.

Practical lesson:
- version one canonical state envelope outside provider-local chat storage;
- log source provider, fallback provider, state hash, failover reason, retry count, and continuity verdict;
- distinguish transport retry, provider refusal, model failure, and state-transfer failure;
- add rolling failover, streaming interruption, retry-storm, and duplicate-side-effect fixtures;
- keep privacy, residency, tool authorization, and budget policy invariant across the fallback path.

Artifact caveat: the MIT repository is populated and includes raw results, but the reported 99.20% CPR uses synthetic conversations, one provider pair, one final-turn failure, and LLM judging. Its threaded Python proxy is not production infrastructure.

Sources:
- [ContinuityBench](https://arxiv.org/abs/2607.15899v1)
- [Vishal-sys-code/continuity-bench](https://github.com/Vishal-sys-code/continuity-bench)

## July 22 update: recovery routing needs a budgeted action frontier

CodeRescue extends router governance from initial model selection to post-failure action selection. A failed cheap coding attempt can be reflected on, replanned, or escalated. Execution feedback changes the value of those choices, so blanket escalation wastes both money and recoverable cheap-model capability.

On a 360-failure GPT-5.4-nano holdout, the reported fine-tuned router reaches a 0.817 solve rate at 5.51 millidollars, versus 0.686 at 7.22 millidollars for always escalating. Its conformal layer can adjust the expected-cost frontier without retraining, but the guarantee covers cost under exchangeability, not solve rate.

Practical lesson:
- replay matched failures across reflect, replan, and escalate actions before changing online policy;
- log failure class, execution verdict, stderr signature, selected action, solve result, latency, and cost;
- start with auditable routing rules, then calibrate a learned frontier on held-out traces;
- shadow the policy and alert on provider-price, model-version, and failure-mix drift;
- require a license and local reproduction before adopting the research code.

Artifact caveat: the public repository is populated but has no release, repository license metadata, or license file. The study covers one recovery decision, and the formal guarantee does not cover solve rate.

Sources:
- [CodeRescue](https://arxiv.org/abs/2607.19338v1)
- [Qijia-He/agent-budget-control](https://github.com/Qijia-He/agent-budget-control)

## Minimum governance checklist

### 1. Artifact trust
- Verify router images with cosign or an equivalent signature system.
- Pin router versions and signing keys.
- Track release notes for security-relevant routing changes.

### 2. Request-field constraints
- Restrict provider URL parameters.
- Restrict cloud-provider auth fields in forwarded request bodies.
- Validate image, file, and URL fetches through a hardened HTTP client.
- Block SSRF-style and credential-smuggling paths before provider dispatch.

### 3. Reasoning-control normalization
- Document what `reasoning_effort`, thinking summaries, hidden reasoning, and provider-specific modes mean per model.
- Degrade gracefully when a provider does not support a requested reasoning mode.
- Log the effective reasoning mode, not only the requested one.

### 4. MCP and tool-session state
- Store temporary MCP OAuth sessions in shared infrastructure when running multiple router instances.
- Namespace MCP tools and sessions by tenant, user, workflow, and provider.
- Test that tool filtering works with client-side namespace prefixes.

### 5. Budget enforcement
- Keep model cost maps current.
- Enforce per-team and per-member budget windows in the router.
- Add bypass tests for member budgets, cached responses, retries, and fallback providers.

### 6. Protocol-shim threat review
- Treat Claude/OpenAI-compatible local shims as privileged software.
- Review model mapping, thinking-token parsing, heuristic tool parsing, session persistence, and subagent controls.
- Prefer pinned commits, local sandboxing, explicit logs, and least-privilege credentials.

## What to build now

- Put model routers behind the same change-management discipline as API gateways.
- Add an allowlist for provider hosts and request parameters.
- Emit routing traces with selected model, requested model, effective reasoning mode, cost bucket, policy decision, and fallback reason.
- Run budget-bypass tests in CI.
- Keep local-model shims isolated from private credentials until reviewed.

## What to avoid

- Treating a router as only a price optimizer.
- Letting compatibility shims silently translate tool calls or reasoning controls without logs.
- Trusting community protocol shims with private repos or credentials by default.
- Allowing fallback providers to bypass privacy or residency policy.
- Updating model cost maps manually without tests or monitoring.

## Implementability score

0.83

Most of this is implementable with existing router features, CI tests, cosign, Redis, allowlists, and logging. The harder work is standardizing reasoning-control semantics and keeping routing policy current as providers and model profiles change quickly.

## July 25 update: router telemetry needs independent backend audits

IRIS adds an external verification layer to model routing. Returned random strings carry enough stable bias to detect whole-stream substitution, attribute an enrolled backend, estimate routing dilution, and size the query budget before suspect traffic runs.

Practical lesson:
- distinguish configured model identity from independently observed identity;
- enroll provider, model, quantization, and sampling settings under controlled conditions;
- freeze audit budget and thresholds before live verification;
- bind probes, response digests, feature version, thresholds, and verdict;
- treat a flag as a private investigation trigger because honest quantization or kernel differences can also produce drift.

Artifact caveat: the repository is substantial and includes raw responses, analyses, manifests, and anonymity checks, but code and data are noncommercially licensed.

Sources:
- [IRIS](https://arxiv.org/abs/2607.20860v1)
- [Photen/IRIS-audit](https://github.com/Photen/IRIS-audit)

## July 27 update: the routing unit should match the reward unit

TRACE-ROUTER assigns one backend at task admission, pins the task to that model, and updates a contextual bandit from terminal accuracy-latency reward. This is a cleaner learning contract than per-call routing when success arrives only after a long trajectory.

Practical lesson:
- emit one task-level receipt with task features, policy version, selected backend, latency, cost, outcome, and update;
- shadow task pinning against static heuristics, per-call routing, cascades, and stage-aware escalation;
- define explicit escape hatches for low-confidence admission, provider failure, and mid-trajectory evidence;
- keep privacy, residency, budget, and tool authority invariant across routing choices;
- refuse online learning when terminal rewards are sparse, gameable, or untrustworthy.

Evidence caveat: the paper reports strong deltas on three benchmarks, but we found no paper-owned public implementation artifact as of 2026-07-27. Task pinning can preserve a bad initial decision and does not by itself solve failover or sparse rewards.

Source:
- [TRACE-ROUTER](https://arxiv.org/abs/2607.22465v1)

## August 1 update: model access policy needs effective-user audits

GitHub's Enterprise Teams model-policy preview moves model enablement from organization resources toward user and role scope. Enterprises can mark models Enabled, Disabled, or Optional and assign Optional models through teams.

Practical lesson:
- keep the enterprise baseline small and grant experimental models through explicit teams;
- attach each grant to data class, tool authority, budget, training, expiry, and review identity;
- compute effective model access per user before and after migration;
- preserve the old organization policy as a rollback snapshot;
- audit access inherited through multiple teams or enterprises.

Preview caveat: access uses least-restrictive union semantics, so one permissive team can widen access everywhere under that enterprise license. The feature begins broad rollout on August 3.

Source:
- [Enterprise teams model policy targeting](https://github.blog/changelog/2026-07-31-enterprise-teams-model-policy-targeting-in-public-preview)


## August 6 update: routing evidence should include verified local scout state

SuperScout is a router-governance pattern as much as a coding benchmark result. Issue text alone is too weak to unlock frontier spend. The router consumes scout hidden state plus task text only after a verify-then-strip gate cleans the handoff. That makes routing a governed spend decision with recomputable receipts.

Practical lesson:
- separate scout authority from fixer authority;
- bind route choice to verified local evidence, not only prompt features;
- preserve cost, solve, backend, and handoff receipts per task;
- deny escalation when verified claim coverage is below threshold;
- treat backend admission as configuration with invariant budget and policy checks.

Sources:
- [Scrouting / SuperScout](https://arxiv.org/abs/2608.04804v1)
- [TransformerOptimus/superscout](https://github.com/TransformerOptimus/superscout)


## August 22 update: route only after pricing better evidence

Pandora's Router treats value estimation as a metered action. A cheap estimate may be enough. Retrieval, partial reasoning, tool calls, or a scoring model should be purchased only when their expected information value exceeds their cost.

Practical lesson:
- calibrate cheap and expensive estimators separately;
- record inspection cost, expected value of information, route, and realized reward;
- treat retrieval, reasoning, and tests as budgeted router actions;
- start with deterministic thresholds and shadow mode;
- distrust self-bidding specialists when their competing estimates are noisy;
- preserve privacy, residency, tool authority, and budget across route choices.

Artifact caveat: no public implementation repository was exposed in the primary paper. The formal pattern needs local calibration before production use.

Source:
- [Pandora's AI Model Routing Box](https://arxiv.org/abs/2608.20316v1)


## September 28, 2026 update: route workflow roles with intervention evidence

Learning What to Skip turns component omission into a calibrated routing decision. Controlled skip interventions teach when planning, execution, verification, or summarization changes the outcome. The paper reports 8.6 to 31.2 percent token savings while preserving or improving aggregate accuracy.

Practical lesson:
- collect counterfactual component traces before changing routes;
- calibrate each route separately;
- keep domain invariants as hard guards;
- preserve a fall-through route for uncertain decisions;
- record tokens, outcome, and role-specific regressions.

Evidence caveat: fixed topology, two 7B model families, and no resolved public repository limit immediate generalization.

Implementability score: 0.83

Source:
- [Learning What to Skip](https://arxiv.org/abs/2609.30734v1)

## October 1, 2026 update: route complete workflows with invariant policy

HydraFusion now exposes single, cascade, and cross-family critique workflows in Visual Studio Code and the GitHub Copilot app. Its useful governance pattern is complete accounting across drafting, critique, revision, escalation, retry, and fallback, plus read-only critics and validation-gated patch application.

Practical lesson:
- route workflow shape and model identity together;
- keep privacy, authority, budget, and effect rules invariant across routes;
- account for every leg and fallback;
- isolate critics from tools and repository writes;
- reject patches after cancellation or failed validation;
- shadow the router against fixed policies before trusting online adaptation.

Preview caveat: HydraFusion is closed, has no SLA, and is not intended for production workloads. The September 30 update broadens access; it does not independently validate the September benchmark claims.

Implementability score: 0.84

Sources:
- [HydraFusion release extension](https://github.blog/changelog/2026-09-30-hydrafusion-in-vs-code-and-the-github-copilot-app/)
- [HydraFusion research](https://github.blog/ai-and-ml/github-copilot/project-hydrafusion-frontier-quality-via-multi-model-orchestration/)
- [HydraFusion documentation](https://docs.github.com/en/early-access/copilot/hydrafusion)

## October 3, 2026 update: baseline selection can create a false floor

False Floors shows that selecting the best fixed model on evaluation labels privileges the baseline. The cost was 0.003 to 0.030 harm under random splits and 0.045 to 0.113 under held-out request categories, comparable to the router deficit being measured.

Practical lesson:
- select the fixed comparator inside each training or validation fold;
- evaluate it on the same held-out categories or suites as the router;
- report honest and in-sample conventions side by side;
- audit judge dependence and model-pool saturation;
- require branching trajectories when mid-run switching is the production claim.

Evidence caveat: the large shift effect was concentrated in HELM harm_bench, the chat data are largely English and single-turn, and automated judges label most harm. No public implementation artifact resolved.

Implementability score: 0.72

Source:
- [False Floors](https://arxiv.org/abs/2610.01535v1)

## October 7, 2026 update: route repetitive work through verified artifacts

BOTTLED treats artifact creation as a routing option. The agent can spend a fixed budget to build a reusable program or small model, then compare workload quality and cost against per-item general inference and same-budget distillation.

Practical lesson:
- add build, validate, reuse as a route beside direct inference;
- cap artifact-building time, compute, and API tokens;
- require held-out quality before full-workload scale-out;
- retain zero-shot and distillation controls;
- rebuild or retire artifacts when workload drift breaks the gate.

Artifact caveat: the benchmark covers three tasks in one OpenCode harness with ten-hour, A100-backed runs. The public MIT repository is populated but has no release and still promises some result-processing code.

Implementability score: 0.61

Sources:
- [BOTTLED paper v1](https://arxiv.org/abs/2610.08775v1)
- [BOTTLED repository](https://github.com/aktsonthalia/bottled)

## October 11, 2026 update: route reasoning at the turn boundary

RACE treats fresh reasoning as a per-turn routing decision. LoGiC estimates whether removing a reasoning step materially reduces support for subsequent reference actions, then uses that signal in supervised fine-tuning and agentic reinforcement learning. Across four benchmarks, RACE remains within 1.40 performance points of standard SFT plus GRPO while reducing reasoning tokens by 32.3% to 80.2%.

Practical lesson:
- measure reasoning tokens per turn and per trajectory;
- define environment changes, failed actions, and plan contradictions as forced-reasoning events;
- compare adaptive policies against fixed-think and fixed-skip baselines;
- require held-out quality and cost gates before online activation.

Artifact caveat: the named public repository has no default branch and zero content. The method is artifact-not-ready and its reported results depend on SFT plus reinforcement learning.

Implementability score: 0.42

Sources: [RACE paper v1](https://arxiv.org/abs/2610.12061v1), [currently empty repository](https://github.com/HututuAI/RACE)

## November 27, 2026 update: audit routeability before training the router

Routeability Before Routing shows that oracle headroom is insufficient. A governed router should first measure single-best versus virtual-best headroom, tied-best sets, regret, gap closure, selector stability, and simple budget-matched baselines on frozen prompt identities. Promote routing only for workload slices whose gain survives portfolio and predictor changes, with a deterministic single-model fallback.

Source: [Routeability Before Routing v1](https://arxiv.org/abs/2611.34825v1)

## December 8, 2026 update: route on net repair under budget

LoTIS separates uncertainty from intervention value by measuring repair of base errors, damage to base-correct actions, and strong-model token cost. Start with explicit transition labels and auditable thresholds, then shadow the policy by tool family before online authority.

Implementability score: 0.86

Sources: [Beyond Error Detection v1](https://arxiv.org/abs/2612.11599v1), [LoTIS code](https://github.com/turainXW/LoTIS)

## December 11, 2026 update: search complete role assignments on a quality-cost frontier

AgentOpt v0.2 treats routing configuration as a search over complete model assignments rather than independent per-role choices. Freeze the workflow, measure quality and deployment cost for full assignments, maintain a non-dominated frontier, and keep the final operating-point choice human-owned. Runtime routing still needs fallback, drift, and authority controls.

Implementability score: 0.72. The search methodology is reproducible, but no exact public package artifact was verified from the primary source.

Source: [AgentOpt v0.2 v1](https://arxiv.org/abs/2612.17228v1)

## December 19, 2026 update: learn handoff readiness, govern the threshold

Nemotron Decision turns coding-agent handoff into a bounded readiness score. Shadow it first, measure false and missed handoffs by workload slice, and select the lowest-cost threshold that still passes the solve-rate gate. Preserve a capable-model fallback and keep the route decision separate from effect authority.

Implementability score: 0.82

Sources: [Nemotron handoff study](https://huggingface.co/blog/nvidia/nemotron-decide-handoff), [Switchyard](https://github.com/NVIDIA-NeMo/Switchyard)

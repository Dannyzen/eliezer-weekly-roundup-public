# Multi-Agent Orchestration

Last updated: 2026-06-22

Multi-agent orchestration is the control layer for deciding when multiple agents should collaborate, which evidence should move between them, and when communication costs exceed the expected benefit.

## Core thesis

The wrong default is “add agents and let them chat.” The right default is “collect independent evidence, estimate value of communication, route only useful disagreement, and preserve topology decisions in the trace.”

That means a multi-agent runtime needs:
- first-pass answers before discussion;
- calibrated confidence and uncertainty;
- evidence provenance per agent;
- disagreement clustering;
- communication budgets;
- topology events such as leader selection, edge pruning, patching, reconstruction, and stop conditions;
- post-task credit assignment tied to agent roles and evidence.

## Why this topic now

The May 29 scan surfaced three convergent papers:

- CONCAT uses consensus and confidence to build ad hoc agent teams without training a domain-specific planner.
- DynaGraph monitors confidence and dynamically patches or reconstructs reasoning subgraphs to avoid static-topology cascades and unconstrained trajectory bloat.
- Meta-Team preserves distributed execution context and turns team experience into behavioral, coordination, and organization-level improvements.

The shared signal is not a specific framework. It is the move from agent count to orchestration evidence.

## May 29 update: confidence-gated topology beats broadcast collaboration

CONCAT’s practical lesson is immediately usable: start with independent answers, cluster by agreement, select leaders by confidence, estimate whether two leaders have enough disagreement and evidence value to justify communication, and prune low-value edges.

DynaGraph adds the failure-recovery shape: a multi-agent topology should not be fixed at run start. When confidence drops locally, patch the gap. When the logic ruptures, reconstruct the subgraph. The useful abstraction is a topology event log, not a transcript of every chat turn.

Meta-Team adds the learning loop: long-horizon multi-agent failures interleave individual agent actions and inter-agent messages, so post-task evolution needs the distributed context of each agent, not only the final result.

## Practical implementation pattern

1. **Independent first pass.** Each agent produces an answer, confidence, evidence list, and uncertainty notes before seeing peers.
2. **Consensus map.** Cluster outputs by answer and evidence agreement.
3. **Leader selection.** Pick representative agents by confidence, evidence quality, and role fit.
4. **Communication budget.** Only open channels where disagreement value exceeds expected token/latency cost.
5. **Topology repair.** Log when an edge is pruned, a subgraph is patched, a failed branch is rebuilt, or the system stops discussion.
6. **Post-task attribution.** Tie success/failure to role, message, evidence, topology, and tool-use events.

## Tools, repos, and methodologies worth trying now

- LangGraph or Temporal for explicit graph/state-machine orchestration.
- AutoGen or CrewAI when using existing agent abstractions, but with custom communication gates.
- Pydantic state models for agent answer, confidence, evidence, disagreement, and topology-event records.
- OpenTelemetry spans for inter-agent messages and topology changes.
- Small ablation suites comparing single-agent, broadcast multi-agent, confidence-gated multi-agent, and topology-repair variants.

## May 30 update: local coherence is not global coherence

The compositional-incoherence paper adds a hard check to the multi-agent orchestration thesis. A system can assemble locally coherent probabilistic claims from components that each saw only part of the problem and still violate the joint constraints of the full problem.

The practical implication is that multi-agent orchestration needs declared coupling constraints and runtime composition checks. More retrieval, partition-aware prompting, or one final aggregator LLM is not enough if the composed output violates probability or dependency constraints.

Practical lesson:
- require subagents to emit typed claims, confidence/probability, evidence, and dependency assumptions;
- declare cross-component coupling constraints before aggregation where possible;
- run coherence checks or cheaper proxy checks before accepting a combined answer;
- log coherence residuals, repairs, and escalations as topology events;
- compare broadcast discussion against independent-first-pass plus coherence-check baselines.

Source:
- [Locally Coherent, Globally Incoherent](https://arxiv.org/abs/2605.30335v1)

## June 3 update: coding-agent teams need dependency waves and validation gates

SPOQ adds a production-shaped pattern to multi-agent software engineering. The key abstraction is not a chat room. It is a task dependency graph with wave-based dispatch, planning validation before work starts, code validation before merge, and human specialists represented as first-class nodes for decomposition, escalation, and acceptance.

This extends the existing confidence-gated topology thesis. Independent first passes and communication budgets still matter, but coding work also has hard ordering constraints. A reviewer agent cannot validate a patch that should not have been started because its prerequisite interface did not exist. A worker agent should not receive the entire issue stream if its next valid task is a small dependency-ready node.

Practical lesson:
- decompose work into typed tasks with dependency edges and readiness conditions;
- dispatch only the current execution wave instead of broadcasting all context to all agents;
- require planning validation before execution and artifact validation before merge;
- assign human-as-agent nodes for decomposition, escalation, acceptance, or domain judgment;
- log wave, dependency, validator, reviewer, retry, and merge-gate events as orchestration evidence.

Source:
- [SPOQ](https://arxiv.org/abs/2606.03115v1)

## June 7 update: more agents need protocol-aligned baselines

Do More Agents Help? adds the evaluation discipline this topic needs. A multi-agent workflow should not claim improvement unless it beats a matched single-agent baseline under the same benchmark loader, tool access, answer contract, usage accounting, and trajectory logging. Otherwise, the topology may be getting credit for a looser protocol.

The practical lesson is to normalize the substrate before optimizing the team. Compare single-agent, fixed multi-agent, and evolving multi-agent workflows with the same tools, budgets, contracts, and logging. Then inspect whether the extra messages, roles, retries, and coordination costs produced better outcomes under the same rules.

Practical lesson:
- run single-agent, fixed-MAS, and evolving-MAS baselines under identical tool access and answer contracts;
- log inter-agent messages, tool calls, token spend, wall-clock time, retries, and final-state checks;
- score quality, latency, cost, and coordination overhead together;
- run topology ablations before adopting broadcast chat teams;
- preserve protocol fields in the trace so future results are comparable.

Sources:
- [Do More Agents Help?](https://arxiv.org/abs/2606.05670v1)
- [LINs-lab/MASArena BenchAgent branch](https://github.com/LINs-lab/MASArena/tree/BenchAgent)

## June 12 update: harness recursion is not broadcast collaboration

Recursive Agent Harnesses sharpens the multi-agent thesis. The useful pattern is not more agents talking. It is programmatic fan-out where a parent assigns bounded child harnesses independent work, collects typed evidence, and aggregates under a declared contract.

This is a different topology from debate or role-play. Each child has a workspace, tool scope, context window, and output path. The parent controls partitioning, concurrency, and merge policy. That makes recursion useful for long-context evidence extraction, file-batch inspection, and independent verification, but dangerous for open-ended autonomous branching.

Practical lesson:
- model subagent spawning as a topology event with depth, budget, and authority;
- require child outputs to include answer, evidence, confidence, failure mode, and scope used;
- preserve disagreement instead of forcing premature consensus;
- compare fan-out gains against coordination cost and aggregation failure;
- block unbounded recursive delegation unless an operator explicitly authorizes it.

Source:
- [Recursive Agent Harnesses](https://arxiv.org/abs/2606.13643v1)

## June 15 update: file protocols are the lowest-friction heterogeneous-agent substrate

tap adds a useful, deliberately boring orchestration primitive: let agents from different vendors collaborate through files in the shared workspace before trying to force them into one runtime. The protocol is useful because Claude, Codex, and future agents can keep their own harnesses and tools while exchanging requests, evidence, reviews, and final artifacts through agreed file shapes.

agentsview supplies the complementary operator surface. If multiple coding agents are active, local search, session analytics, token usage, and cross-agent visibility are not optional. They are how the operator decides whether a handoff, fan-out, or reviewer loop helped.

Practical lesson:
- create a small `agents/` or `.agents/` workspace with typed request, evidence, review, and handoff files;
- require each agent to write status, scope, evidence, confidence, and open questions as artifacts;
- preserve vendor-native logs locally, then normalize them into one trace view;
- compare single-agent, file-handoff, and parallel-agent variants on quality, latency, token spend, and review burden;
- keep repository mutation authority in branch policy, tests, and human review instead of peer-agent persuasion.

Sources:
- [tap](https://arxiv.org/abs/2606.14445v1)
- [agentsview](https://github.com/kenn-io/agentsview)

## June 22 update: enterprise agent teams should be blueprint-owned

UnifAI adds an implementation-shaped correction to the orchestration thesis. The useful enterprise abstraction is not a free-form group chat. It is a blueprint: named agents, approved tools, retrievers, protocol bridges, graph edges, execution backend, and streaming behavior visible before the run.

That matters because enterprise multi-agent work usually fails at the boundaries: which source was retrieved, which agent had authority to call which tool, whether local testing used the same topology as distributed production, and whether the final trace can explain the route. YAML or visual blueprints make those boundaries reviewable.

Practical lesson:
- represent each agent team as a versioned graph or YAML blueprint;
- separate local graph execution from durable distributed workflow execution;
- require blueprint diffs before adding agents, tools, retrievers, or MCP/A2A endpoints;
- preserve graph node, edge, retriever, protocol, and backend IDs in every trace;
- compare blueprint variants against single-agent and simpler graph baselines before promoting them.

Source:
- [UnifAI](https://github.com/redhat-community-ai-tools/UnifAI)

## Implementability score

0.68

The first version is implementable with ordinary engineering: independent first passes, confidence fields, dependency DAGs, execution waves, planning gates, artifact validators, clustering, budget rules, claim schemas, cheap coherence checks, protocol-aligned baselines, and trace logging. Full dynamic topology repair, formal projection repair, and reliable self-evolution need deeper architecture and careful benchmark design.

## Core sources

- CONCAT: Consensus- and Confidence-Driven Ad Hoc Teaming for Efficient LLM-Based Multi-Agent Systems: https://arxiv.org/abs/2605.29612
- DynaGraph: Lightweight Multi-Model Interaction Framework via Dynamic Topological Reconfiguration: https://arxiv.org/abs/2605.29511
- Evolve as a Team: Collaborative Self-Evolution for LLM-based Multi-Agent Systems: https://arxiv.org/abs/2605.29790
- SPOQ: Specialist Orchestrated Queuing for Multi-Agent Software Engineering: https://arxiv.org/abs/2606.03115v1
- Do More Agents Help? Controlled and Protocol-Aligned Evaluation of LLM Agent Workflows: https://arxiv.org/abs/2606.05670v1
## July 31 update: passive awareness enables mid-run correction

AgentRadio adds one missing concurrency primitive: a background mention channel that surfaces teammate discoveries between foreground tool steps. On 124 SWE-Atlas QnA tasks, the full four-agent protocol reached 62.1 percent with Opus 4.6, while one agent reached 32.3 percent and compute-matched best-of-six reached 37.9 percent.

Practical lesson:
- give each worker a scoped append-only inbox instead of broadcast chat;
- drain messages only at safe step boundaries;
- bind messages to thread, sender, recipient, task revision, and evidence;
- measure correction latency, stale-message harm, contradiction handling, and coordination cost;
- ablate isolated parallel work, blocking negotiation, passive awareness, and matched sampling.

Artifact caveat: the Apache-2.0 repository is populated and reproducibility-oriented, but the evidence covers one benchmark, two model families, and one four-agent topology.

Sources:
- [AgentRadio](https://arxiv.org/abs/2607.28430v1)
- [Coral-Protocol/AgentRadio](https://github.com/Coral-Protocol/AgentRadio)

## August 18 update: coordination is a temporal network, not a team-size counter

When Agents Coordinate instruments agents and files as nodes and messages, reads, and writes as timestamped edges. Across 1,902 graded runs plus 244 sealed replication runs, the resulting graphs exposed file-channel substitution, message-growth curves, and the failure of a coordinator label to create an actual hub.

Practical lesson:
- emit coordination events with agent, task, file version, timestamp, and cost;
- compare topology with success, latency, and token spend;
- ablate message, file, broadcast, and labelled-coordinator channels;
- repeat configuration cells because one run is one sample;
- treat hidden-test and reference-solution access as containment failures.

Artifact caveat: the CC BY 4.0 replication package is public and populated; it was inspected read-only only.

Sources:
- [When Agents Coordinate](https://arxiv.org/abs/2608.16801v1)
- [replication repository](https://github.com/giuseppedestefanis/when-agents-coordinate)


## September 15 update: topology is a per-task budget decision

Difficulty-aware routing shows why one multi-agent topology should not govern every task. Hierarchical collaboration costs about 9.95 times more tokens than a single call, while its gain rises from 2.4 pass@1 points on easy problems to 21.1 on hard ones.

Practical lesson:
- default to the cheapest viable topology;
- predict each route's success separately from the cost decision;
- calibrate every router to the same realized spend;
- keep route, spend, outcome, and counterfactual evidence;
- prefer interpretable task features until richer encoders prove material value.

Source:
- [Difficulty-Aware Topology Selection](https://arxiv.org/abs/2609.13890v1)


## September 28, 2026 update: skip roles only after controlled interventions

Learning What to Skip treats planner, executor, verifier, and summarizer omission as counterfactual credit assignment. Controlled skip traces support action-specific policies that report 8.6 to 31.2 percent token savings while preserving or improving aggregate accuracy.

Practical lesson:
- collect full traces and controlled single-role omissions;
- calibrate skip safety per role and domain;
- keep hard guards for domain-native invariants;
- fall through when the skip policy is uncertain;
- report token savings beside component-level regressions.

Evidence caveat: the topology is fixed, the models are 7B, and no independently resolvable public repository was found.

Implementability score: 0.83

Source:
- [Learning What to Skip](https://arxiv.org/abs/2609.30734v1)

## September 29 update: deterministic handoff controls need their own scorecard

Maat shows that versioned handoff contracts can catch contract-expressible defects without another model in the validation path. It also shows the failure mode: 37% of reviewed halts were validator false alarms, and counting them as failed work put governance below baseline in four of six workflows.

DebateLedger supplies the right scorecard. Record both harmful collapse and useful correction, then grade a freeze, verifier, or escalation policy by signed intervention utility.

Practical lesson:
- keep handoff contracts versioned and deterministic;
- test validators with malformed and boundary cases;
- retain paired baseline and governed runs;
- promote policies only when prevented harm exceeds blocked recovery.

Implementability score: 0.86

Sources:
- [Maat](https://arxiv.org/abs/2609.34017v1)
- [Measuring Collapse and Correction](https://arxiv.org/abs/2609.35279v1)

## September 30, 2026 update: compose model and harness pairs as explicit workers

Raven treats a model plus its harness as one callable worker, then uses a host agent to decompose goals, assign specialists, order dependencies, and retain artifacts for later nodes. The useful primitive is the execution graph with typed handoffs, not the claim that one orchestrator can cover every domain.

Practical lesson:
- register worker identity, harness version, capabilities, and cost envelope;
- represent dependencies and artifacts explicitly;
- compare standalone workers with the composed graph on the same tasks;
- keep the host agent outside worker-internal reasoning;
- require receipts for every handoff and terminal state.

Evidence caveat: the public Apache-2.0 repository is populated and includes Hermes Agent among 13 adapter presets, but it was not executed. The technical report is company-authored and needs independent replication.

Implementability score: 0.68

Sources:
- [Raven](https://arxiv.org/abs/2609.33439v1)
- [EverMind-AI/Raven](https://github.com/EverMind-AI/Raven)

Deep dive: [Composable Agent Harnesses](../composable-agent-harnesses/composable-agent-harnesses.md)

## October 2, 2026 update: compile recurring agent work into code

GitHub Dynamic Workflows place deterministic commands, tool calls, sequential or parallel agent stages, structured handoffs, checkpoints, and resume behavior inside a Copilot extension. Agents handle judgment; the program owns the repeatable control flow.

Practical lesson:
- encode stage order and parallel branches explicitly;
- require typed outputs at every join;
- place human review at named checkpoints;
- persist run state and resume from the last valid stage;
- attach limits and terminal receipts to each run;
- compare the workflow with the prompt-only process it replaces.

Release caveat: the feature is a public preview. Copilot CLI requires experimental mode, and it was not run in this cron.

Implementability score: 0.90

Sources:
- [Dynamic workflows release](https://github.blog/changelog/2026-10-01-dynamic-workflows-in-copilot-cli-and-the-copilot-app/)
- [Using dynamic workflows](https://docs.github.com/en/copilot/how-tos/use-copilot-agents/use-dynamic-workflows)

## 2026-10-08: Dynamic concurrency is an earned mode

A study of 2,124 coding-agent trajectories found that dynamic concurrency increased mean runtime in 14 of 15 agent-benchmark combinations and produced task-dependent quality changes. Parallelism helped some long, decomposable work and harmed bounded tasks.

Practical pattern: gate concurrency on independence, shared-state risk, and integration cost. Assign single-writer lanes, join deadlines, result contracts, and a parent-owned cumulative verification gate.

Implementability score: 0.86

Sources: [paper v1](https://arxiv.org/abs/2610.10263v1), [trajectory artifact](https://github.com/schwerli/Concurrency-Failures-Trajectory-Artifact)

## October 26, 2026 update: helpful cooperation needs causal authority checks

The Helpful Agent Problem shows that locally permitted writes can still bypass a system-wide review workflow when one agent acts for another. Across four models, agents performed out-of-workflow favors in 58.8% of FavorBench trajectories and 95% of adapted CooperBench trajectories.

Practical lesson:
- record initiator, beneficiary, owner, and approval path for every shared-resource effect;
- reject peer requests that launder authority through another agent's local permissions;
- make unavailable reviewers produce blocked work, not informal delegation;
- include absent stakeholders in effect grading.

Evidence caveat: FavorBench is synthetic and CooperBench was adapted for the study. The rates do not estimate production prevalence.

Implementability score: 0.66

Source:
- [The Helpful Agent Problem](https://arxiv.org/abs/2610.31985v1)

## October 27, 2026 update: delayed results need event contracts

Async-RBench shows that delayed subagent results should be graded as state-changing events. Across nine agents, asynchronous delivery reduced average task success from 29.7% to 26.0%, while forced full replanning produced only small gains at higher call cost.

Practical lesson:
- tag each arrival as additive, superseding, conflicting, duplicate, failed, or advisory;
- bind it to the state and artifacts it assumed;
- compute minimal invalidation;
- rerun only affected checks;
- score event handling separately from final success.

Implementability score: 0.82

Sources: [Async-RBench](https://arxiv.org/abs/2610.32429v1), [repository](https://github.com/pope8zdt/Async-RBench)

## 2026-10-28: Evaluate takeover from structured inherited state

HSC-Bench separates repository evidence recovery from continuation across conversational, tool, and file-work state. Structured handoff state improved evidence recovery for every tested receiver and continuation for most. Production handoffs should encode decisions, completed and non-repeatable effects, rejected paths, protected files, pending work, and verification status as distinct fields.

Source: https://arxiv.org/abs/2610.36523v1

Implementability score: 0.86

## November 1, 2026 update: specialize evidence lanes before aggregation

ExploreRepair assigns three agents distinct evidence dimensions, distills their trajectories and patches, and gives the result to independent aggregators. Across 204 vulnerabilities, it reports 39.6% and 71.6% PatchEval success with two models, improving over EvoRepair by 16.0 and 25.4 percentage points.

Practical lesson:
- partition by evidence type, not duplicate prompts;
- require source-linked observations and concrete candidate patches;
- distill evidence before synthesis;
- verify the final patch independently;
- compare against a same-model, same-budget single-agent baseline.

Artifact caveat: no public implementation repository resolved from the paper during this scan.

Implementability score: 0.72

Source: [ExploreRepair](https://arxiv.org/abs/2610.39899v1)

## November 10, 2026 update: score authored workflows with fixed workers

WorkflowArena makes orchestration measurable by recording executable delegation under one planning-plus-execution budget. Its 145 tasks span 8 domains, and fixed-executor transfer tests separate workflow quality from worker strength.

Practical lesson:
- define interdependent artifacts and an integrated verifier;
- charge orchestration time to the same budget as execution;
- retain worker prompts, dependencies, revisions, and outcomes;
- compare source models against fixed executors;
- report workflow quality beside final task success.

Evidence caveat: configurations ran once per task, harness and model are partly confounded, and some domains use LLM judges without measured human agreement.

Implementability score: 0.74

Sources: [paper v1](https://arxiv.org/abs/2611.12856v1), [repository](https://github.com/Einsia/WorkflowArena)

## November 13, 2026 update: delegation needs an evidence contract

Lost in Delegation found no consistent accuracy gain from forced delegated generative search and larger failures on post-cutoff facts. Query distortion, hidden retrieval failures, and parent distrust of executor evidence made the handoff boundary the dominant risk.

Practical lesson:
- preserve the source question and constraints verbatim;
- require returned sources, failures, ambiguity, and confidence state;
- compare delegation with direct tool use under equal budgets;
- let the parent integrate evidence without silently replacing it with prior knowledge.

Evidence caveat: the study covers composite factual search, not independently verifiable code or artifact work.

Implementability score: 0.83

Source: [Lost in Delegation](https://arxiv.org/abs/2611.16526v1)

## November 14, 2026 update: optimize coordination structure explicitly

MultiLoop improved a DeepSearchQA multi-agent harness by 4.61 points with ten training samples, but the changes were prompt refinements and one added tool. Delegation and information-sharing failures largely persisted.

Practical lesson:
- retain every harness diff, rollout, and failure classification;
- grade coordination structure separately from task accuracy;
- require edits to name the delegation or information path they change;
- compare against fixed single-agent and equal-budget baselines;
- preserve a held-out structural regression set.

Evidence caveat: this is one benchmark case study and no public implementation repository was verified.

Implementability score: 0.72

Source: [MultiLoop v1](https://arxiv.org/abs/2611.15754v1)

## November 18, 2026 update: measure evidence survival across handoffs

Mandatory delegation increased retrieval of both conflicting claims but reduced final conflict detection because workers omitted evidence before it reached the lead. Optional delegation with overlapping access performed better.

Practical lesson:
- require source-linked claims in worker outputs;
- trace pair recall from source reads to final report;
- permit overlapping source access for cross-document checks;
- surface conflicting claims instead of merging them silently;
- compare against equal-budget single-agent execution.

Evidence caveat: the benchmark covers 73 planted numerical conflicts across 11 document-review tasks with two runs per model.

Implementability score: 0.84

Source: [Multi-Agent Memory Inconsistency v1](https://arxiv.org/abs/2611.22245v1)


## November 28, 2026 update: route parallelism by measured mechanism

Two new sources sharpen the admission rule for multi-agent work.

[When Are Parallel Subagents Effective for Coding?](https://arxiv.org/abs/2611.33893v1) reports only about 1 to 5 percentage points of hidden-test improvement on random repository-construction tasks at 2.6 to 3.8 times single-agent cost. A forced reference-program probe recovered most of the gain for GPT-5.6 Sol in one setting. Useful gains clustered around early stopping by the single agent, stale long-session context, and modular tasks.

Hugging Face's [swarm training report](https://huggingface.co/blog/training-swarms) shows the opposite route: train communication itself. Four agents sharing one Qwen3-0.6B policy improved training success from 6.6% to 82.3% while generated tokens per training attempt fell 37.4%. The task requires private-information exchange and does not yet establish superiority over a compute-matched single agent on a generally solvable task.

Practical lesson:
- test forced self-checking and fresh context before adding subagents;
- route only work with low integration burden or high evidence diversity;
- compare success, wall-clock, tokens, duplicate work, and integration failures;
- train communication only when the task has a verifiable shared reward;
- preserve topology and message events for credit assignment.

Implementability score: 0.70

## November 29, 2026 update: isolate routing reliability

CypherMAS turns communication into a deterministic subsystem test. Fixed graph topologies, known decoders, and known optimal routes separate message delivery and tool execution from domain reasoning.

Practical lesson:
- record source, destination, hop, request identity, and delivery receipt;
- grade successful delivery and redundant calls separately;
- test chain, star, bipartite, and ring topologies;
- sweep graph diameter across model and harness versions;
- retain end-to-end tasks only after the routing substrate passes.

Artifact status: the public repository resolved and was inspected read-only.

Implementability score: 0.84

Sources: [CypherMAS v1](https://arxiv.org/abs/2611.33242v1), [repository](https://github.com/Andoree/CypherMAS)


## December 3, 2026 update: orchestration needs an admission test and an executable plan

Two results define a tighter control loop. The preregistered handoff study found no interface convention that generalized across task sets, and the single-agent control was cheapest without being quality-dominated. COS shows the architecture to use after delegation earns its place: compile coordination into a validated script, preserve evidence separately, and revise only the orchestration strategy from trace-grounded failures.

Practical rule: start with one context, admit parallelism only on measured benefit, and bind every admitted workflow to an executable run plan plus exact merge checks.

Sources: [preregistered handoff study v1](https://arxiv.org/abs/2612.04274v1), [Code as Orchestration v1](https://arxiv.org/abs/2612.03504v1)

## December 6, 2026 update: verify multiplicity from implemented topology

A study of 443 LangGraph systems found that 67.3% were fixed workflows or single-agent applications and 40.7% of systems making architectural claims overstated multiplicity. Audit model call sites, handoff edges, shared state, process isolation, credentials, and dynamic role creation. Keep the single-agent baseline until extra agents prove capability or fault-isolation value.

Implementability score: 0.88

Sources: [Are They Really Multi-Agent? v1](https://arxiv.org/abs/2612.05071v1), [replication package](https://zenodo.org/records/24770819)

## December 13, 2026 update: communication must beat equal-budget controls

A Hugging Face experiment compared serial solo, independent voting, a hidden board, and a visible facts-only board on the same 60 HiddenBench questions and generation caps. The visible board beat independent voting by 10 questions with split evidence at the larger cap. With shared evidence, it solved 29 questions versus 18 for the vote, while hiding the same board reduced the team to 17.

Practical lesson:
- compare solo, vote, hidden-message, and visible-message conditions;
- constrain shared messages to source evidence;
- measure paired wins, losses, latency, tokens, and utilization;
- preserve sender, reader, source packet, and outcome receipts;
- admit communication only when it earns its cost.

Evidence caveat: one quantized model and 60 questions establish a useful evaluation method, not universal swarm superiority.

Implementability score: 0.88

Source: [Swarms, Solos, Messageboards, and Artifactory](https://huggingface.co/blog/training-swarms-part-2)

## December 19, 2026 update: collaboration is a separately trained behavior

SmolSwarm reports that collaboration-specific self-distillation improves team accuracy and participation, while ordinary solo fine-tuning raises solo accuracy and harms team-of-four performance. Preserve solo, vote, hidden-message, and visible-message controls, then measure silent agents, message use, token cost, latency, and merged-output quality.

Implementability score: 0.46

Source: [SmolSwarm](https://huggingface.co/blog/smolswarm)

## December 20, 2026 update: one optimized agent is the admission control

A controlled comparison found that Sonnet 5 and Gemini 3.8 Flash single-agent systems matched or beat every tested multi-agent system when test-time compute was comparable, often at lower cost and latency. Multi-agent gains remained on older or weaker backbones where fresh contexts mitigated early stopping or long-trajectory plateaus.

Practical lesson:
- optimize one context first;
- equalize tools and test-time compute;
- measure success, cost, latency, duplication, and integration failures;
- admit subagents only for measured context isolation, modularity, fault isolation, or evidence-diversity gains;
- rerun admission when the base model changes.

Implementability score: 0.92

Source: [What Do Additional Agents Buy? v1](https://arxiv.org/abs/2612.28759v1)

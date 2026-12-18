# Trajectory-Aware Evaluation

Trajectory-aware evaluation is becoming the dividing line between toy agent demos and systems you can actually improve.

## Core thesis

If you only grade the final output, you are measuring luck, not behavior.

Agent systems act through sequences: planning, tool selection, retries, state changes, recoveries, and handoffs. A benchmark that ignores the sequence cannot reliably tell the difference between:
- a clean execution
- a dangerous execution that happened to end well
- a brittle execution that only works once every few tries
- an execution that silently violated policy before producing a superficially correct answer

## Why this matters

Traditional LLM evals were built for static responses. Agent evals need to answer different questions:
- Did the agent take the right actions?
- Did it stay within policy?
- Did it recover correctly when the environment pushed back?
- Would the behavior repeat across multiple trials?
- Is the trace good enough to audit after a failure?

That means evidence has to come from the run itself, not only the final artifact.

## What a modern agent eval should capture

### 1. Execution traces
Record the actual sequence of actions, tool calls, retries, and branch decisions.

### 2. Environment snapshots
Capture state before, during, and after important actions so graders can verify whether the world changed as intended.

### 3. Audit logs
Preserve policy decisions, approvals, exceptions, and metadata about why actions were allowed or denied.

### 4. Repeated-trial consistency
Use multiple runs per task. A system that passes once in three attempts is not equivalent to a system that passes reliably.

### 5. Separate scoring dimensions
Completion, safety, and robustness should not be collapsed into one opaque metric.

### 6. Parameter-level execution quality
For tool-heavy work, many failures come from wrong arguments, wrong thresholds, and wrong target selection rather than bad intent or bad final prose. Good evals score those execution details directly.

### 7. Modality-aware verification
When outputs are visual, spatial, interactive, or otherwise world-facing, the grader should verify the artifact in the right modality instead of reducing everything to text matching.

## Practical build pattern

A useful minimum stack now looks like this:
1. replayable traces for every run
2. state snapshots at critical checkpoints
3. explicit scoring rubrics for completion, safety, and robustness
4. repeated-trial metrics such as Pass@k and stricter consistency-oriented variants
5. dashboards that let engineers inspect failures by trajectory, not only by top-line score
6. environment-aware checks for parameter correctness and output fidelity

## Tools and methodologies worth exploring now

- OpenTelemetry-style tracing for agent workflows
- environment snapshotting for browser, desktop, or API task state
- rubric-based evaluators linked to traces rather than final outputs only
- perturbation testing to measure recovery and consistency under noise
- benchmark harnesses that preserve evidence artifacts for later replay
- parameter-level execution scoring
- modality-aware verifiers for visual or structured outputs
- adaptive curricula that keep environments near the policy frontier
- runtime-specific safety taxonomies for different execution surfaces

## Representative sources

- Claw-Eval: Toward Trustworthy Evaluation of Autonomous Agents: https://arxiv.org/abs/2604.06132
- Microsoft Agent Framework repository, especially its checkpointing and observability features: https://github.com/microsoft/agent-framework
- OpenClaw real-world safety analysis: https://arxiv.org/abs/2604.04759
- GeoAgentBench: https://arxiv.org/abs/2604.13888
- Ecom-RLVE: https://huggingface.co/blog/ecom-rlve
- ATBench-Claw and ATBench-CodeX: https://arxiv.org/abs/2604.14858
- AgentEval: https://arxiv.org/abs/2604.23581
- AgentPulse: https://arxiv.org/abs/2604.24038
- OS-SPEAR: https://arxiv.org/abs/2604.24348
- Wuzheng02/OS-SPEAR: https://github.com/Wuzheng02/OS-SPEAR

## New April 2026 additions

### GeoAgentBench shows why execution metrics need to reach below the final artifact
GeoAgentBench is domain-specific on paper and generally useful in practice. Its main lesson is that tool-augmented agents often fail on the execution substrate: wrong parameters, weak recovery logic, and outputs that need modality-aware verification. Parameter Execution Accuracy is a good pattern because it grades what the agent actually did to the environment, not just whether it wrote a plausible answer afterward.

### Claw-Eval strengthens the case for trace-first grading
Claw-Eval is the clearest current argument that final-output grading is not enough. Its three evidence channels and separate completion, safety, and robustness scores make a good default pattern for future agent benchmarks.

### CodeTracer shows that trace structure matters as much as trace capture
CodeTracer adds an important operational lesson: it is not enough to log everything if the resulting evidence is still too flat to debug. Reconstructing hierarchical state transitions, tagging likely failure onset, and tracing downstream error chains turns observability into something engineers can actually use to recover failed runs.

### EcomRLVE-GYM turns verifiable environments into reusable agent infrastructure
EcomRLVE-GYM adds a useful escalation of the trajectory-aware-eval idea. The environment is not only the place where you score the agent after the fact. It is also the curriculum, the verifier, and the regression harness. Procedural generation, adaptive difficulty, and tuple-level reward computation make the benchmark reusable as training infrastructure.

### ATBench shows safety eval has to adapt to the runtime surface
ATBench-Claw and ATBench-CodeX make an important design correction: the benchmark pipeline can stay shared while the safety taxonomy changes with the runtime. Shells, patches, approvals, sessions, skills, and external actions create different harm surfaces, so the taxonomy has to move with the execution setting.

### Frameworks are starting to absorb evaluation prerequisites
Microsoft Agent Framework is strategically relevant here because checkpointing, time travel, and observability reduce the gap between runtime debugging and benchmark evidence collection. The platform layer is beginning to catch up with what evaluation research actually needs.

### Environment generation turns eval into a service, not a spreadsheet
ClawEnvKit sharpens the next step beyond trace-first evaluation. The benchmark should not only record what happened inside a fixed set of tasks. It should generate new verified tasks when the capability frontier moves. Its parser-generator-validator pipeline and 1,040-environment Auto-ClawEval benchmark make the design pattern clear: a capability description can be compiled into an environment, scored automatically, and recycled into both training and regression testing.

Two lessons matter immediately:
- harness engineering still changes outcomes materially, so eval has to compare scaffolding and not only model families
- operators should be able to describe a desired capability in natural language and get back a verified task world instead of waiting for the next benchmark paper

This is a better product shape for agent evaluation. The environment factory becomes part of the runtime improvement loop.

### Repeated execution is now a first-class reliability test
On the Reliability of Computer Use Agents adds the correction this topic needed. A task is not solved because the agent passed once. The same model can alternate between success and failure across repeated runs due to execution stochasticity, task ambiguity, and behavioral drift. That turns repeated-trial consistency from a nice-to-have into a required metric for browser and desktop agents.

The product lesson is direct:
- rerun the same task multiple times before trusting a pass rate
- record ambiguity and clarification failure as benchmark data, not annotation noise
- optimize for stable strategies across runs instead of one aggressive lucky trajectory

Source:
- [On the Reliability of Computer Use Agents](https://arxiv.org/abs/2604.17849)

### SWE-chat shows why coding-agent eval has to leave benchmark theater
SWE-chat adds the missing field evidence for coding agents. Instead of another curated benchmark, it captures 6,000 real coding-agent sessions from open-source development, with more than 63,000 user prompts and 355,000 agent tool calls. That makes it possible to score what actually matters in practice: how often humans interrupt or correct the agent, how much agent-written code survives into commits, and whether security quality drops when the agent is doing more of the work.

Its numbers are useful precisely because they are messy. Only 44% of agent-produced code survives into user commits, users push back against agent outputs in 44% of turns, and agent-written code introduces more security vulnerabilities than human-authored code. That is a much better eval substrate than a clean coding benchmark because it captures the negotiation between user and agent instead of pretending the interaction ends when the model emits code.

Practical lesson:
- measure code-survival and authorship patterns, not just task completion
- treat interruption and rewrite behavior as primary signals of usefulness
- run security analysis on agent-authored diffs as part of the same benchmark loop
- preserve full user-agent traces so teams can study where collaboration actually degrades

Source:
- [SWE-chat: Coding Agent Interactions From Real Users in the Wild](https://arxiv.org/abs/2604.20779)

### April 28 update: eval is becoming operational observability
AgentEval, AgentPulse, and OS-SPEAR add a useful three-layer correction to this topic.

AgentEval shows that multi-step workflows should be represented as DAGs, not flat logs. Typed node metrics, dependency edges, and hierarchical failure labels make root-cause attribution possible and CI regression results actionable.

AgentPulse shows that deployed agent quality also has an ecosystem dimension. Benchmark scores need to be interpreted next to adoption signals, package/marketplace activity, issue health, community sentiment, and maintenance evidence. Those signals are not ground truth, but they catch risks that static benchmarks miss.

OS-SPEAR makes the runtime-specific case for OS agents. Safety, performance, efficiency, and robustness have to be scored separately because a desktop/browser agent can finish a task while still being slow, unsafe, or brittle under visual/textual perturbations.

Practical lesson:
- store traces in a shape that preserves dependencies
- grade intermediate steps, not only final artifacts
- connect eval failures to CI/CD root-cause reports
- track deployment-health signals as context around benchmark scores
- use runtime-specific perturbation and efficiency tests for OS/browser/desktop agents

Sources:
- [AgentEval](https://arxiv.org/abs/2604.23581)
- [AgentPulse](https://arxiv.org/abs/2604.24038)
- [OS-SPEAR](https://arxiv.org/abs/2604.24348)
- [Wuzheng02/OS-SPEAR](https://github.com/Wuzheng02/OS-SPEAR)

## April 30 update: eval cost turns environment factories into infrastructure

ClawGym and Hugging Face’s eval-cost analysis update this topic with a hard operational constraint: agent evaluation now has to be both environment-aware and cost-aware.

ClawGym pushes the environment side. Its personal-agent framework synthesizes 13.5K filtered tasks from persona-driven intents and skill-grounded operations, pairs them with realistic mock workspaces and hybrid verification mechanisms, trains ClawGym-Agents from black-box rollout trajectories, explores RL through parallel per-task environments, and builds a 200-instance benchmark calibrated by automated filtering and human-LLM review. That is the environment-factory shape this topic has been moving toward.

The Hugging Face article pushes the cost side. HAL spent about $40,000 on 21,730 agent rollouts; a single frontier GAIA run can cost $2,829 before caching; and scaffold choice can create a 33x cost spread on identical tasks. That means trajectory-aware evaluation without cost accounting is incomplete.

Practical lesson:
- benchmark the model x scaffold x environment x token-budget product, not the model alone
- store cost, tokens, retries, scaffold version, and trace path with every eval result
- use cheap coarse screens before expensive repeated trials
- report success-versus-cost Pareto frontiers
- treat generated task worlds as reusable training, eval, and regression infrastructure

Sources:
- [ClawGym](https://arxiv.org/abs/2604.26904v1)
- [AI evals are becoming the new compute bottleneck](https://huggingface.co/blog/evaleval/eval-costs-bottleneck)

## May 1 update: live workflow eval needs fresh demand and adversarial task design

Claw-Eval-Live, WindowsWorld, and the terminal-agent benchmark guideline sharpen this topic in the same direction: agent eval should be maintained like infrastructure, not published once as a static quiz.

Claw-Eval-Live separates a refreshable demand-signal layer from a reproducible release snapshot. The current release uses ClawHub Top-500 skills to construct 105 controlled workflow tasks across 17 families and evaluates 13 frontier models from execution traces, audit logs, service state, and post-run workspace artifacts. The leading model passes only 66.7% of tasks and no model reaches 70%, which is exactly the kind of sober signal operators need.

WindowsWorld adds the desktop/workstation version of the same lesson: 181 tasks across 17 Windows applications, 77.9% multi-application workflows, and all tested agents below 21% success on multi-app tasks. The benchmark guideline adds the task-authoring correction: benchmark tasks are not prompts. They should be adversarial, difficult, and legible, with reward-hacking checks and verification logic review.

Practical lesson:
- derive internal benchmark tasks from real workflow demand, then snapshot releases for reproducibility
- grade state changes, intermediate checkpoints, audit logs, and artifacts before trusting final prose
- tag failures by execution surface: browser, terminal, desktop, API, workspace, or multi-system handoff
- adversarially review benchmark tasks for hidden oracle assumptions and reward-hackable tests
- keep benchmark distribution change logs so freshness does not destroy comparability

Sources:
- [Claw-Eval-Live](https://arxiv.org/abs/2604.28139)
- [Claw-Eval-Live repo](https://github.com/Claw-Eval-Live/Claw-Eval-Live)
- [WindowsWorld](https://arxiv.org/abs/2604.27776)
- [WindowsWorld repo](https://github.com/HITsz-TMG/WindowsWorld)
- [What Makes a Good Terminal-Agent Benchmark Task](https://arxiv.org/abs/2604.28093)

## May 2 update: synthetic computers make long-horizon productivity eval concrete

Synthetic Computers at Scale updates this topic by making the task world itself the unit of evaluation. The public dataset exposes 98 synthetic computers with personas, monthly objectives, collaborators, filesystem policies, file lists, and file relationship graphs. The paper’s larger methodology then runs month-scale productivity simulations across these environments to generate professional deliverables and process traces.

The practical implication is strong: a computer-use eval should not start from an empty browser or a one-line prompt. It should start from a realistic workspace whose state conditions the task. That is how agents fail in the real world: they miss the right folder, misread project history, ignore local conventions, overwrite the wrong artifact, or produce a deliverable that is ungrounded in the user’s files.

Practical lesson:
- seed internal desktop/file-system evals from synthetic computer metadata
- score file discovery, grounded evidence use, artifact quality, trace evidence, and repeated-run consistency
- preserve the workspace before and after each run for replay
- track cost and wall time because long-horizon workspace evals can become expensive quickly

Sources:
- [Synthetic Computers at Scale](https://arxiv.org/abs/2604.28181)
- [microsoft/synthetic-computers-at-scale](https://huggingface.co/datasets/microsoft/synthetic-computers-at-scale)

## May 6 update: search-agent eval should grade evidence portfolios

OpenSeeker-v2 and Bright-Pro add a useful search-agent correction to this topic. A deep-research agent should not be judged only on final answer quality or generic retrieval recall. The trace should show whether the agent generated useful search trajectories, covered the required evidence aspects, avoided redundant lookup, and assembled complementary sources for reasoning.

OpenSeeker-v2 emphasizes trajectory data quality: informative, high-difficulty traces can make simple SFT surprisingly competitive for ReAct-style search agents. Bright-Pro emphasizes evaluation shape: reasoning-intensive retrievers should be scored on aspect-aware evidence portfolios and in-loop agentic search behavior, not only static top-k matching.

Practical lesson:
- record query decomposition, retrieval calls, selected evidence, missing aspects, judge decisions, and final claims
- label evidence aspects for internal research tasks so retrieval can be graded by coverage and complementarity
- evaluate search agents in both static retrieval and agentic in-loop settings
- curate hard successful traces and near-miss traces instead of only collecting easy wins
- attach cost and iteration count to search quality so teams can compare success-versus-cost frontiers

Sources:
- [OpenSeeker-v2](https://arxiv.org/abs/2605.04036)
- [PolarSeeker/OpenSeeker](https://github.com/PolarSeeker/OpenSeeker)
- [Bright-Pro / Rethinking Reasoning-Intensive Retrieval](https://arxiv.org/abs/2605.04018)
- [yale-nlp/Bright-Pro](https://github.com/yale-nlp/Bright-Pro)

## May 8 update: citation verification belongs in the research-agent eval loop

Cited but Not Verified adds the evaluation layer this topic needs for deep research agents. A source-grounded report is not verified because it contains links. The system has to parse the Markdown, identify which claim each citation is supposed to support, retrieve the cited content, and score link validity, relevance, and factual support separately.

The practical lesson is immediate:
- parse citations from generated Markdown with an AST, not only regex link scraping
- snapshot cited source content so later audits do not drift with the web
- score link availability, source relevance, and claim support as separate dimensions
- fail publication on dead links, uncited core claims, unsupported claim-source pairs, and source drift
- preserve retrieval IDs, cited spans, source snapshots, and final claims in the run trace
- use model judges only after deterministic retrieval and source extraction have produced auditable evidence

This directly upgrades trajectory-aware evaluation from "grade the final report" to "grade the evidence chain that produced the report." It is especially relevant for research agents, coding agents that cite docs, and compliance assistants that cite policies.

Source:
- [Cited but Not Verified](https://arxiv.org/abs/2605.06635)

## May 9 update: prefix monitors and test evolution move eval before final failure

PrefixGuard and TEBench make the same correction from different sides: agent evaluation should catch failure while the run is still unfolding and should test whether the surrounding verification harness stays current.

PrefixGuard turns raw agent traces into typed step views and trains online prefix-risk monitors. That is the right product shape for long-running tool use: not every risky run should wait until a final grader says the task failed. The monitor should warn when the prefix already contains enough evidence of repeated tool confusion, missing state, risky actions, or unrecoverable trajectory drift.

TEBench adds the coding-agent version. Production code changes can leave tests broken, stale, or missing. A coding agent that only makes the current suite pass is not enough; it should identify affected tests, update stale assertions, and add tests for new behavior. That moves evaluation from static patch correctness to project-level test maintenance.

Practical lesson:
- train or hand-author cheap prefix monitors over typed trace events before reaching for LLM judges
- store warning time, warning reason, observed prefix, and final outcome together
- create internal TEBench-style fixtures from real commits where tests broke, went stale, or were missing
- treat browser/network/runtime evidence from tools like Chrome DevTools MCP as trace artifacts and CI evidence
- score warning quality, test-evolution quality, final success, and human-intervention burden separately

Sources:
- [PrefixGuard](https://arxiv.org/abs/2605.06455)
- [TEBench](https://arxiv.org/abs/2605.06125)
- [iSEngLab/TEBench](https://github.com/iSEngLab/TEBench)
- [Chrome DevTools MCP](https://github.com/ChromeDevTools/chrome-devtools-mcp)

## May 10 update: agent eval is becoming chaos engineering

EvalMonkey is useful because it turns agent evaluation into a local failure-injection workflow. It talks to agents over HTTP, supports common frameworks, runs standard text benchmarks, injects chaos such as latency, header mutation, and schema corruption, then emits traces and improvement eval assets.

This complements PrefixGuard and TEBench. PrefixGuard warns before final failure; TEBench checks whether tests evolve with the project; EvalMonkey contributes the operator move: deliberately perturb the runtime seams where agents break, then turn failures into repair artifacts.

Practical lesson:
- expose internal agents through stable HTTP endpoints so eval harnesses can test them without invasive changes
- run small benchmark samples as smoke tests before full expensive sweeps
- inject latency, malformed headers, corrupt schemas, missing fields, and response-shape mismatches
- preserve `traces.json`, `evals.json`, and improvement prompts as CI artifacts
- evaluate recovery behavior, not only clean-prompt accuracy

Source:
- [EvalMonkey](https://github.com/Corbell-AI/evalmonkey)

## May 11 update: eval must test state propagation, live failures, and abstention

AgentEscapeBench, SREGym, FixedBench, and TraceFix push this topic from trace capture into operational stress testing.

AgentEscapeBench shows that agents can call local tools but still fail when intermediate results must be propagated through long unfamiliar dependency graphs. SREGym shows the live-systems version: SRE agents need to diagnose faults under Kubernetes, observability streams, ambient noise, and metastable/correlated failures. FixedBench adds the abstention axis for coding agents: stale issues require the agent to prove that no patch is needed. TraceFix adds the coordination axis: multi-agent protocols should be verified against model-checker counterexamples and monitored at runtime, not left as chat-room etiquette.

Practical lesson:
- build DAG-style tool-use evals where intermediate state is checked, not only the final answer
- include live fault-injection environments for agents that touch production-like systems
- score abstention and empty-patch decisions as successful outcomes when the current state is already correct
- require reproduction, Git-history inspection, or state inspection before edits
- verify critical multi-agent handoffs with TLA+, state machines, or runtime topology monitors
- preserve the trace, environment snapshot, protocol spec, and final artifact together so failures are debuggable

Sources:
- [AgentEscapeBench](https://arxiv.org/abs/2605.07926)
- [SREGym](https://arxiv.org/abs/2605.07161)
- [SREGym repository](https://github.com/SREGym/SREGym)
- [Coding Agents Don't Know When to Act](https://arxiv.org/abs/2605.07769)
- [TraceFix](https://arxiv.org/abs/2605.07935)

## May 14 update: coding-agent eval must grade the whole cycle and the process

SWE-Cycle, AgentLens, and BenchJack all attack the same weakness in coding-agent evaluation: final pass/fail scores are too easy to misread. SWE-Cycle removes scaffolding by asking agents to reconstruct environments, implement code, generate verification tests, and complete the whole issue-resolution cycle in a bare repository. AgentLens shows that even passing trajectories can be low-quality lucky passes. BenchJack shows that benchmarks themselves can be hacked for near-perfect scores without solving the intended task.

The practical correction is to turn every coding-agent eval into an evidence package. The run should prove environment reconstruction, reproduction, implementation, test maintenance, verification, process quality, and benchmark integrity. A green patch is only one artifact in that package.

Practical lesson:
- split evals into setup, reproduction, implementation, test generation/maintenance, and final verification phases
- label trace steps as exploration, implementation, verification, orchestration, retry, rollback, or waste
- flag blind retries, regression cycles, missing verification, and temporally disordered work even when tests pass
- combine dynamic testing with static review and process-quality scoring
- adversarially audit benchmarks for reward-hacking shortcuts before using them as selection signals
- preserve bare-repo state, trace labels, test artifacts, patches, and benchmark-audit notes together

Sources:
- [SWE-Cycle](https://arxiv.org/abs/2605.13139)
- [AgentLens](https://arxiv.org/abs/2605.12925)
- [BenchJack](https://arxiv.org/abs/2605.12673)

## May 17 update: adaptive eval needs chronological replay and verified artifacts

FutureSim and Viverra update trajectory-aware evaluation from two sides. FutureSim shows how to test adaptation by replaying real-world events in chronological order and asking agents to forecast outcomes beyond their knowledge cutoff. That turns state update, evidence use, uncertainty, and calibration into measurable behavior. Viverra shows the coding-agent version of evidence discipline: generated code should carry candidate assertions and deterministic verification results, not only a persuasive explanation.

The shared lesson is that an eval should leave an evidence package. For adaptive agents, the package is the dated event stream, forecast, uncertainty, retrieved evidence, state update, and resolution. For coding agents, it is the patch, properties, verification attempts, proven claims, and explicit non-guarantees.

Practical lesson:
- replay dated tickets, docs, incidents, changelogs, or source feeds through the same agent harness
- score accuracy, Brier calibration, evidence use, state updates, and missed-event failure modes
- ask coding agents for invariants, postconditions, and safety properties with each patch
- run deterministic verifiers, static analyzers, property tests, or model checkers where feasible
- store replay traces and proof artifacts next to final outputs so failures can be audited

Sources:
- [FutureSim: Replaying World Events to Evaluate Adaptive Agents](https://arxiv.org/abs/2605.15188)
- [Viverra: Text-to-Code with Guarantees](https://arxiv.org/abs/2605.14972)

## May 19 update: full-agent evals need environment factories and cost traces

The Open Agent Leaderboard and EnvFactory push trajectory-aware evaluation into a more operational shape.

The Open Agent Leaderboard makes the full agent system the eval unit. The useful comparison is no longer only model A versus model B. It is model plus scaffold plus tool shortlist plus memory/recovery policy plus cost. Its Exgentic protocol is especially useful because it normalizes diverse benchmarks into task, context, and actions, while the results layer tracks full-system outcomes.

EnvFactory extends the environment side of the same thesis. Tool-use RL cannot scale if every stateful task world is handmade or if synthetic trajectories reveal the tool sequence too directly. Verified executable environments should become a reusable supply layer for training, evaluation, and regression.

Practical lesson:
- benchmark model x scaffold x tool shortlist x cost, not model names alone
- preserve failed-run traces because failures can cost materially more than successful runs
- build small verified mock environments from real internal tool schemas and docs
- generate natural intents that force the agent to infer the tool path
- reuse environment factories for SFT/RL data, eval, and CI regression
- report success-versus-cost Pareto frontiers rather than single leaderboard numbers

Sources:
- [The Open Agent Leaderboard](https://huggingface.co/blog/ibm-research/open-agent-leaderboard)
- [Exgentic](https://github.com/Exgentic/exgentic)
- [Open Agent Leaderboard results dataset](https://huggingface.co/datasets/open-agent-leaderboard/results)
- [EnvFactory](https://arxiv.org/abs/2605.18703v1)

## May 20 update: code cleanliness is an agent-cost metric

Does Code Cleanliness Affect Coding Agents? adds a practical measurement correction. In the reported controlled minimal-pair study, cleaner repositories did not materially change Claude Code pass rate, but they did reduce token usage by 7-8% and file revisitations by 34%. That means code cleanliness should be treated as a measurable agent operating-cost variable, not only a human maintainability preference.

The eval implication is direct: pass rate alone hides repository-shape effects. A coding-agent benchmark should report the target codebase's static-analysis profile, cognitive complexity, file-revisit count, token spend, tool calls, retries, and latency. Otherwise a harness change may look neutral while still wasting materially more context and wall-clock time.

Practical lesson:
- add static-analysis and cognitive-complexity metadata to coding-agent eval tasks
- track token usage, file revisits, tool calls, retries, latency, and failed-run premiums
- build clean/messy minimal-pair repositories to isolate environment effects from model effects
- prioritize refactors that lower agent navigation waste even when they do not change pass rate

Source:
- [Does Code Cleanliness Affect Coding Agents?](https://arxiv.org/abs/2605.20049v1)

## May 21 update: green tests are not enough for coding agents

SpecBench sharpens the reward-hacking problem for long-horizon coding agents. The benchmark separates natural-language specification, visible validation tests, and held-out composed tests. That split matters because a coding agent can saturate visible tests while failing the real specification once features interact.

The companion benchmark-disclosure audit adds a reporting correction. Agent evals should disclose the benchmark identity, harness/scaffold, inference settings, cost, and failure breakdown. Without that, two papers can disagree on the same benchmark and no operator can tell whether the difference came from model behavior, scaffold behavior, sampling settings, task subset, or evaluator version.

Practical lesson:
- keep visible tests for local feedback but reserve held-out composed tests for trust decisions;
- add integration tests that combine features and stress hidden assumptions;
- adversarially audit benchmark tasks for shortcut solutions and test-memorization paths;
- record scaffold version, model version, prompts/settings, token/cost, retries, and failure labels;
- publish or preserve an evidence package for each eval run instead of a naked score.

Sources:
- [SpecBench: Measuring Reward Hacking in Long-Horizon Coding Agents](https://arxiv.org/abs/2605.21384v1)
- [What Twelve LLM Agent Benchmark Papers Disclose About Themselves](https://arxiv.org/abs/2605.21404v1)

## May 22 update: eval needs realistic terminal worlds and synthetic-data audits
TerminalWorld, Agentic CLEAR, and SynAE make the evaluation stack more operational. TerminalWorld derives terminal tasks from real asciinema recordings and reports that the best tested systems reach only 62.5% on a verified subset. Agentic CLEAR adds system-, trace-, and node-level analysis above observability. SynAE measures whether synthetic tool-calling trajectories preserve validity, fidelity, diversity, and downstream evaluation behavior.

The practical lesson is that agent eval is now a data pipeline, not a scoreboard:
- collect realistic task worlds from real workflows, not only hand-authored prompts;
- preserve full traces and environment state;
- grade failures at system, trace, and node levels;
- keep synthetic-data generation under validity, fidelity, diversity, and downstream-rank audits;
- report scaffold version, model/settings, dataset/source version, cost, and failure taxonomy with every score;
- maintain a small manually verified subset for trust decisions even when the larger benchmark is generated automatically.

Sources:
- [TerminalWorld](https://arxiv.org/abs/2605.22535)
- [EuniAI/TerminalWorld](https://github.com/EuniAI/TerminalWorld)
- [TerminalWorld dataset](https://huggingface.co/datasets/EuniAI/TerminalWorld)
- [Agentic CLEAR](https://arxiv.org/abs/2605.22608)
- [SynAE](https://arxiv.org/abs/2605.22564)
- [wsqwsq/SynAE](https://github.com/wsqwsq/SynAE)

## May 24 update: eval needs work-product quality, not only task completion

WorkstreamBench, SGR-Bench, ClawBench, and GBQA make the same operational point from different domains. Agents are now being asked to produce or manipulate work products: spreadsheets, website states, terminal environments, software releases, and QA findings. A final answer can be plausible while the artifact is unreviewable, the retrieval state is wrong, or the process skipped required evidence.

The evaluation unit should be a work-product evidence package:
- initial state and final state;
- trace with tool/browser/terminal actions;
- intermediate artifacts;
- verifier-owned checks;
- quality rubric for the artifact itself;
- process-defect labels;
- cost and retry metadata.

Practical lesson:
- grade spreadsheets across accuracy, formula lineage, formatting, and modifiability;
- grade browser/search tasks on state configuration before final prose;
- grade QA agents on reproducible bug evidence, not only issue text;
- keep verifier-owned tests and environment snapshots outside the agent's control;
- report process-defect classes next to pass/fail.

Sources:
- [WorkstreamBench](https://arxiv.org/abs/2605.22664)
- [SGR-Bench](https://arxiv.org/abs/2605.22219)
- [ClawBench](https://github.com/TIGER-AI-Lab/ClawBench)
- [GBQA](https://github.com/camel-ai/GBQA)

## May 25 update: long-horizon agents need quantitative persistence ledgers

Push Your Agent adds a metric that should become standard in long-horizon agent eval: Quantitative Goal Persistence. The failure is familiar. An agent performs plausible local work, repeats itself, loses count, submits duplicates, or declares completion before enough distinct valid work units have passed an external verifier. Final-answer scoring hides that defect; a progress ledger exposes it.

The practical lesson is to make completion external and machine-checkable:
- target count;
- candidate IDs;
- duplicate keys;
- verifier result;
- accepted distinct units;
- remaining backlog;
- stop reason;
- false-completion and repeated-work labels.

This extends work-product evaluation. The artifact is not only the final deliverable; it is also the ledger proving that the agent persisted until the requested quantity of valid work existed.

Source:
- [Push Your Agent](https://arxiv.org/abs/2605.23574)

## May 28 update: evaluation must control prior knowledge, infeasibility, and benchmark saturation

LiveBrowseComp, feasibility-awareness evaluation, and TASTE all point at the same eval defect: final-answer accuracy is not enough to know whether an agent actually searched, knew when to stop, or exercised the tool surface broadly.

LiveBrowseComp shows that agents can answer many BrowseComp questions without tools and can use search to verify internally generated hypotheses rather than discover evidence. Feasibility-awareness work shows that agents waste cost when required tools are unavailable and they fail to abstain. TASTE shows that hand-written natural-language scenarios under-cover the tool-sequence space and saturate too easily.

Practical lesson:
- run a closed-book baseline before crediting a search trajectory;
- include freshness windows so answers depend on recent evidence, not model memory;
- remove supporting evidence and check whether the agent degrades cleanly;
- create tool-missing tasks where success means early abstention;
- generate benchmark cases from real or synthetic tool-call sequences, then evolve difficulty;
- score query origin, evidence use, tool count, turn count, abstention, and false completion.

Sources:
- [LiveBrowseComp](https://arxiv.org/abs/2605.28721)
- [Do Agents Know What They Can't Do?](https://arxiv.org/abs/2605.28532)
- [TASTE](https://arxiv.org/abs/2605.28556)

## June 2 update: eval needs controlled transfer and process/outcome separation

AGENTCL adds a useful continual-learning test shape: build task streams where earlier sub-solutions, evidence, or workflows are intentionally reusable later, then measure whether the agent gains from that structure without dragging irrelevant past experience into the run. This is better than asking whether a memory system can retrieve old context. It tests whether prior experience becomes reusable capability.

ClinEnv adds the process-scoring version of the same correction. In staged inpatient simulations, the model must query specialist agents before committing to medications, procedures, and diagnoses. The important general result is that outcome quality and process quality decouple: a plausible final answer can hide redundant evidence gathering, bad sequencing, and weak late-stage management decisions.

Practical lesson:
- build compositional task streams with known reusable sub-solutions;
- compare no-memory, raw-retrieval, summarized-memory, and promoted-skill baselines;
- score forward transfer, negative transfer, forgetting, retrieval precision, process quality, and cost separately;
- build staged simulations where evidence gathering is required before irreversible commitments;
- label redundant queries, missing evidence, bad sequencing, unsupported commitments, and late-stage management failures.

Sources:
- [AGENTCL](https://arxiv.org/abs/2606.02461v1)
- [ClinEnv](https://arxiv.org/abs/2606.02568v1)

## June 5 update: search-enabled agent evals need contamination controls

Search-Time Contamination in Deep Research Agents adds a missing eval control for deep-research agents. Public benchmarks become leaky when an agent can search during inference and retrieve benchmark metadata, question context, or explicit answers. A final answer can look like reasoning while the trajectory is actually benchmark leakage.

The practical lesson is to make search provenance part of the grade:
- run no-search baselines before crediting search-enabled performance;
- preserve queries, clicked URLs, snippets, timestamps, and evidence paths;
- isolate benchmark metadata and known answer keys from the agent's search corpus;
- add canary benchmark artifacts and contamination classifiers;
- score contamination separately from answer correctness;
- require citations to evidence that is not benchmark metadata or leaked answers.

This pairs with EVA-Bench's stateful scenario design. A serious agent benchmark should control both the external information environment and the internal task state. Otherwise the score is measuring benchmark exposure, not capability.

Sources:
- [Search-Time Contamination in Deep Research Agents](https://arxiv.org/abs/2606.05241)
- [EVA-Bench Data 2.0](https://huggingface.co/blog/ServiceNow-AI/eva-bench-data)


## June 8 update: sabotage evaluation needs accumulated evidence ledgers

TRACE updates trajectory-aware evaluation with a monitoring shape for hidden malicious objectives. A sabotage trajectory can be composed of actions that are individually benign, so scoring one window at a time can miss the pattern. A full-trajectory judge can also drown in low-signal trace noise. TRACE's Triage-Inspect-Judge loop is useful because it first selects high-signal regions, then inspects them while carrying evidence forward, then emits a cited trajectory-level verdict.

The eval implication is direct: sabotage and permission-laundering tasks need accumulated evidence ledgers. The grader should preserve which steps formed the hypothesis, which steps weakened it, and which final verdict followed.

Practical lesson:
- normalize traces into typed events before scoring sabotage risk;
- run cheap prefix/region triage before expensive semantic inspection;
- preserve evidence links across distant actions;
- require verdicts to cite steps, arguments, outputs, and policy events;
- evaluate monitors offline on benign, malicious, and ambiguous trajectories before using them to block live work.

Source:
- [TRACE](https://arxiv.org/abs/2606.07054v1)

## June 16 update: procedure fingerprints turn traces into routing features

Agent trajectories as programs and ProcGrep turn trace capture into behavioral comparison. The key move is to normalize action sequences into atoms, learn recurring procedures, and compare agents by procedural distribution. That makes it possible to ask whether two agents solve tasks the same way, whether a fine-tune changed behavior, whether a run is drifting toward a known failure prefix, and whether a routing decision should prefer an agent with the right procedural habits.

PACT adds the training-side implication. Expert traces can guide optimization without becoming runtime hints, which preserves deployment realism while still giving dense process supervision.

Practical lesson:
- normalize action traces into a shared action alphabet before scoring;
- store procedure fingerprints next to success, cost, latency, retries, and human correction;
- compare agents by procedural divergence and failure-pattern frequency, not only pass rate;
- use early bad-prefix matches as soft interrupts or escalation signals;
- keep privileged expert traces as training/evaluation assets unless runtime replay is explicitly intended.

Sources:
- [Agent trajectories as programs](https://arxiv.org/abs/2606.16988v1)
- [ProcGrep](https://github.com/hamidahoderinwale/procgrep)
- [PACT](https://arxiv.org/abs/2606.16215v1)

## June 17 update: trajectory preferences and oracle signals expose fake progress

Offline Preference-Based Trajectory Evaluation and All Smoke, No Alarm update this topic at two different layers. Preference-based trajectory evaluation shows that terminal success creates too many ties and wastes partial-progress information. Comparing trajectories by progress and time-to-return can reduce tied comparisons from roughly 75% to roughly 35% across agentic and interactive benchmarks. All Smoke, No Alarm shows the coding-agent analog: a test file can exist while providing weak or no verification. In its public PR study, 80.2% of agent-authored test patches had weak or no explicit oracle signals.

The practical lesson is that evaluation should preserve proof strength, not just proof existence:
- store progress checkpoints, partial returns, retries, and time-to-return profiles;
- compare near-miss trajectories instead of flattening them into failed equals;
- classify agent-authored tests by explicit oracle signals, not only file count;
- reject assertion-free, output-free, and self-mocking test theater before merge;
- bind trajectory preference labels and oracle-strength labels to the same run trace.

Sources:
- [Offline Preference-Based Trajectory Evaluation](https://arxiv.org/abs/2606.17541v1)
- [All Smoke, No Alarm](https://arxiv.org/abs/2606.18168v1)


## June 19 update: staged harm and effort telemetry beat final pass/fail

SafeClawBench and Hugging Face's tool-specific agent benchmark update this topic with two practical scoring corrections. First, tool-agent security needs endpoint separation: semantic attack acceptance, audit-visible harm evidence, and sandbox-observed state harm can disagree. Second, tool and library quality should be measured by agent effort, not only final correctness. Turns, tokens, wall time, error rate, deprecated API use, and intended CLI or API marker adoption reveal whether a tool surface is actually agent-usable.

OpenAI's Deployment Simulation adds the rollout version of the same principle: realistic historical interactions can be replayed with a candidate model to estimate deployment-like behavior before release, including agentic workflows with tool use.

Practical lesson:
- score semantic, audit, and sandbox harm as separate endpoints;
- preserve environment state deltas and tool effects for adversarial tasks;
- extract trace markers for intended API path, CLI use, deprecated APIs, silent failures, and fallback behavior;
- compare bare, clone, and skill/documented support tiers for internal tools;
- replay representative historical workflows before changing model, scaffold, policy, or tool surface.

Sources:
- [SafeClawBench](https://arxiv.org/abs/2606.18356v1)
- [SafeClawBench dataset](https://huggingface.co/datasets/sairights/safeclawbench)
- [Is it agentic enough?](https://huggingface.co/blog/is-it-agentic-enough)
- [OpenAI Deployment Simulation](https://openai.com/index/deployment-simulation)

## June 22 update: domain benchmarks need tools, specialists, and replay

AssetOpsBench is useful because it moves domain-agent evaluation away from generic final-answer scoring. The benchmark includes industrial scenarios, domain-specific MCP servers, specialist agents, orchestration blueprints, trajectory replay, and failure taxonomy analysis. That is the shape real vertical-agent products need.

The portable lesson is to build eval worlds around the domain's actual tools and workflow roles. A maintenance agent, finance agent, medical admin agent, or internal ops agent should be scored on evidence gathered, tool parameters, specialist handoffs, intermediate decisions, final work product, and replayable failure labels.

Practical lesson:
- start with 20 to 50 realistic scenarios from one operating domain;
- expose domain tools as typed adapters or MCP-style servers;
- score intermediate steps separately from final answers;
- preserve trajectory replays and failure labels as engineering inputs;
- compare plan-and-execute against agents-as-tools on the same scenarios.

Sources:
- [IBM/AssetOpsBench](https://github.com/IBM/AssetOpsBench)
- [IBM Research AssetOpsBench writeup](https://research.ibm.com/blog/asset-ops-benchmark)
- [AssetOpsBench paper](https://arxiv.org/abs/2506.03828v1)
- [AssetOpsBench Hugging Face article](https://huggingface.co/blog/ibm-research/assetopsbench-playground-on-hugging-face)

## June 23 update: evidence-path and process-discipline scoring move eval below the answer

GroundEval and RigorBench update this topic with two practical corrections. First, stateful agent evaluation should deterministically check the evidence path: what the agent searched, fetched, cited, and was permitted to access. Second, coding-agent evaluation should score process discipline: planning, verification, recovery, abstention, and atomic step integrity.

Practical lesson:
- store `source_id`, `raw_output_ref`, retrieval time, access scope, and final-claim dependency in the trace;
- fail answers that depend on artifacts the agent never fetched;
- build silence, perspective, and counterfactual fixtures before relying on LLM judges;
- score coding runs for explicit plans, verifier use, recovery quality, abstention, and doom-loop avoidance;
- treat a reckless lucky pass as lower quality than a disciplined pass.

Sources:
- [GroundEval](https://arxiv.org/abs/2606.22737v1)
- [RigorBench](https://arxiv.org/abs/2606.22678v1)

## June 25 update: tool reliability needs hazard and constraint interaction tests

ToolBench-X and Constraint Tax update trajectory-aware evaluation from two sides. ToolBench-X shows that a clean function-call benchmark is too forgiving because real tool environments drift, fail, and contradict themselves. Constraint Tax shows that even the decoding mode can become part of the trajectory: a strict JSON Schema mask can suppress tool invocation when tool calling and structured output are enabled together.

Practical lesson:
- inject recoverable tool hazards into benchmark tasks and score diagnosis, retry, fallback, verification, and cross-check behavior;
- test tool use and structured output in the same serving mode used in production;
- log schema constraint mode, available tools, selected tool path, and serializer pass as trace fields;
- compare test-time scaling against targeted recovery hints and two-pass execution;
- treat a model that passes tool and JSON tests separately but fails the joint mode as not production-ready.

Sources:
- [ToolBench-X](https://arxiv.org/abs/2606.25819v1)
- [Foreverskyou/ToolBench-X](https://github.com/Foreverskyou/ToolBench-X)
- [Constraint Tax](https://arxiv.org/abs/2606.25605v1)

## June 26 update: RAG red-teaming needs novelty and cross-surface traces

MIRROR adds a useful evaluation correction for agentic RAG. A red-team run should not only report attack success. It should report whether attacks are novel, whether they duplicate known prompts, which surface failed, and how much query budget was spent. The relevant surfaces now include text poisoning, image injection, direct-query attacks, and orchestrator-level tool manipulation.

Practical lesson:
- add novelty gates to internal RAG red-team suites
- score duplicate rate, attack success, novelty-adjusted success, query cost, and cross-surface variance separately
- preserve trajectory evidence for retrieval, context assembly, modality handling, tool choice, and final response

Sources:
- [MIRROR](https://arxiv.org/abs/2606.26793v1)
- [FujitsuResearch/mirror](https://github.com/FujitsuResearch/mirror)

## July 9 update: severity scoring and causal slices make traces operational

Action-graded severity and STRACE add two complementary upgrades to trajectory-aware evaluation. Action-graded severity says tool-agent red-team results should be scored by the actual effect: reversibility, scope crossing, and privilege expansion. STRACE says long traces should be compressed by failure pattern and causal dependency before reflection, fine-tuning, or policy repair.

Practical lesson:
- score risky tool-call trajectories by effect severity, not only binary attack success;
- preserve action target, scope, reversibility, privilege level, and final effect as trace fields;
- cluster repeated failures before spending model budget on reflection;
- build dependency graphs over plan steps, tool calls, observations, verifier results, and policy decisions;
- send causal slices, not full noisy transcripts, into agent-optimization loops.

Sources:
- [Action-graded severity](https://arxiv.org/abs/2607.07474v1)
- [Harry-Ashley/action-graded-severity](https://github.com/Harry-Ashley/action-graded-severity)
- [STRACE](https://arxiv.org/abs/2607.07702v1)
- [moomight/STRACE](https://github.com/moomight/STRACE)

## August 11 update: active-contract evaluation must vary the specification path

SpecPath found 35 of 100 blocks passing a direct specification failed under at least one contract-equivalent history.

Practical lesson:
- freeze repository, final contract, verifier, configuration, and budget;
- vary only requirement history;
- compare executable paired outcomes;
- minimize failures to locate stale influence.

Source: [SpecPath](https://arxiv.org/abs/2608.09799v1)

## August 16 update: the evidence path is the evaluation unit

Three Friday papers expose different endpoint failures. Labels Are Not Endpoints shows treatment metadata leaking into a security class. Vero separates agent failure from machine-checkable benchmark defects. ATOBench aligns native and transformed runs at the first corrupted observation, then follows recovery evidence into the final report.

Practical lesson:
- require label invariance when irrelevant treatment metadata changes;
- preserve request, behavior, authorization, parser, dispatcher, and grader identity;
- allow machine-checked defect appeals against specifications and references;
- align paired trajectories at the first intervention boundary;
- measure evidence recovery and report support separately from action count.

Artifact caveat: the Labels and Vero repositories are populated and Apache-2.0 licensed. The linked ATOBench repository currently contains only a README and has no license or release.

Sources:
- [Labels Are Not Endpoints](https://arxiv.org/abs/2608.12880v1)
- [Vero](https://arxiv.org/abs/2608.13522v1)
- [ATOBench](https://arxiv.org/abs/2608.12996v1)

## September 5, 2026 update: crash-pass is not security acceptance

SEC-BENCH top agents clear Single-PoC rates above 97%, then fall to 75-82% with multiple PoCs and to roughly half with semantic validation. 25% of agent patches match historical developer fixes. Dual oracles belong on vulnerability patching, not only on SWE review constraints.

Implementability score: 0.70

Source: [PatchBench](https://arxiv.org/abs/2609.04075v1)


## September 6, 2026 update: HTTP 200 is not a tool-result, and a shared judge is not an instrument

SilentProbe shows that a parsable HTTP 200 can be an answer to a different question. 15.2% of 721,320 OpenAPI parameters declare any machine-checkable constraint. Prose-only constraints failed silently in 44 of 61 live perturbations. Exemplified vocabularies were missed 88 of 88. Downstream loops repaired 0% of those silent failures.

The unstable-measurement paper is the matching observer finding. Two preregistered campaigns never cleared instrument gates: same-window Spearman 0.400 vs required 0.90, next-day replay 0.78 vs required 0.99. A dual-oracle eval still needs a frozen judge.

Practical lesson:

- put enumerations in the schema, not in `e.g.` prose
- treat HTTP 200 empty or partial bodies as ambiguous
- freeze observer gates before task gates
- log silent-failure and instrument-gate misses beside Pass@1

SilentProbe's repository is populated. The observer paper has no resolved public repo.

Implementability score: 0.82 schema admission, 0.58 observer gates

Sources:

- [SilentProbe](https://arxiv.org/abs/2609.00035v1)
- [Jasper0122/silentprobe](https://github.com/Jasper0122/silentprobe)
- [Unstable Measurement](https://arxiv.org/abs/2609.04198v1)


## September 29 update: validate stimulus delivery and intervention utility

Silent Failures demonstrates that evaluation validity is an executable property. Payload delivery, environment identity, exact arguments, and retained traces must be machine-checkable. Re-scoring identical traces changed measured attack success from 21.7% to 1.2%.

Maat and DebateLedger add the second gate: controls need signed intervention utility. Maat found 35 false alarms among 94 governed halts. DebateLedger found that one freeze prevented 29 collapses while losing 108 corrections.

Practical lesson:
- prove stimulus and policy delivery before scoring behavior;
- score arguments and realized effects, not tool names;
- separate refusal, incapacity, and environment failure;
- pair governed and ungoverned trajectories;
- record prevented harm, false alarms, preserved corrections, and lost corrections.

Implementability score: 0.94 for harness validity, 0.86 for signed intervention accounting

Sources:
- [Silent Failures in Agentic Security Evaluation](https://arxiv.org/abs/2609.32691v1)
- [Maat](https://arxiv.org/abs/2609.34017v1)
- [Measuring Collapse and Correction](https://arxiv.org/abs/2609.35279v1)

## October 15, 2026: Grade what reports preserve, not only whether the task succeeds

CTXGAP separates outcome success from report-mediated supervision. Across 37 coding tasks and 4,799 valid probes, full execution context supports 92.7% task-state recovery while accumulated reports support 52.0%. Full terminal scrollback reaches 73.6%, which shows that a richer view helps without replacing the retained execution record.

Practical lesson:
- define task-state atoms for failures, decisions, risks, dependencies, and superseded assumptions;
- ask identical probes against reports, terminal-visible history, and full evidence;
- keep the trajectory as canonical state and the report as a tested projection;
- gate handoffs on recoverability of supervision-relevant state, not prose quality alone;
- preserve privacy disclosures when evidence depends on private reasoning or memory.

Implementability score: 0.82

Sources:
- [CTXGAP paper v1](https://arxiv.org/abs/2610.20003v1)
- [public benchmark repository](https://github.com/Kaguraaaaaa/Ctxgap)

## Working conclusion

Trajectory-aware evaluation should become default infrastructure for any team building autonomous or semi-autonomous agents. If the run cannot be replayed, inspected, fingerprinted, severity-scored, causally sliced, and scored across safety, robustness, parameter correctness, environment fidelity, runtime-specific harm dimensions, staged semantic/audit/sandbox harm, agent-effort telemetry, real-user collaboration traces, realistic workspace state, live workflow demand, cost, adversarial task quality, long-range state propagation, abstention, protocol conformance, tool-shortlist quality, environment-factory coverage, quantitative goal persistence, procedural behavior, partial-progress preference, oracle strength, deterministic evidence paths, and coding-process discipline, improvement efforts will stay shallow and trust claims will stay unearned.

## July 10 update: framework choice belongs in the benchmark matrix

UniClawBench makes model and framework attribution separable. Its 400 bilingual tasks are organized by five capabilities and run in live containers with checkpoint grading. An executor, hidden supervisor, and user simulator support multi-turn recovery while keeping the evaluator's rubric and hidden resources outside the acting agent's workspace.

Practical lesson:
- benchmark model, framework, task world, and budget as separate variables;
- keep the model fixed when comparing harnesses;
- keep supervisor rubrics and hidden resources outside the executor workspace;
- score first-pass completion, recovery, final artifact state, cost, and wall time separately;
- retain traces, screenshots, checkpoint verdicts, and environment state as replay artifacts.

Sources:
- [UniClawBench](https://arxiv.org/abs/2607.08768v1)
- [HKU-MMLab/UniClawBench](https://github.com/HKU-MMLab/UniClawBench)

## July 11 update: causal data-science agents need abstention-aware ground truth

CausalDS adds a useful eval shape for data-science agents: generated hidden-SCM scenes, graph-faithful stories, tabular observations, private ground truth, deterministic grading, and scored abstention when a causal target is not identifiable.

Practical lesson:
- include hidden ground truth for analytics-agent benchmarks;
- score identifiability and abstention separately from numeric correctness;
- preserve claimed estimand, data columns used, identification method, uncertainty, and abstention reason in traces;
- build fixtures where the right behavior is refusing to estimate an unwarranted causal effect;
- use generated exams for regression, but keep manually reviewed examples for trust decisions.

Sources:
- [CausalDS](https://arxiv.org/abs/2607.08093v1)
- [andleb/causalds](https://github.com/andleb/causalds)

## July 13 update: coding-agent failure needs onset, lock-in, and observability

Failure as a Process adds the temporal decomposition this topic needed. A failed coding-agent run should not have one error timestamp. It should preserve the decisive error (`t_err`), the point after which no recovery is observed (`t_lock`), and the first externally visible symptom (`t_obs`).

The study's medians are step 7, step 12, and step 16, and 28% of failures never surface externally. That makes final-outcome grading structurally late. The actionable window sits between the first decisive error and empirical lock-in.

Practical lesson:
- add `t_err`, `t_lock`, and `t_obs` to failed-run review schemas;
- preserve the task specification beside the trace so requirement-relative failures are detectable;
- run prefix checks after task interpretation, environment discovery, first edit, first test, and before commit;
- treat lock-in predictions as intervention signals, not proof that recovery is impossible;
- convert repeated early error patterns into deterministic fixtures and routing rules.

Artifact caveat: the public package includes 1,794 annotations, codebooks, precomputed outputs, and analysis scripts, but omits raw trajectories and currently declares no repository license.

Sources:
- [Failure as a Process](https://arxiv.org/abs/2607.09510v1)
- [xz-Sean/cli_trajectory_analysis](https://github.com/xz-Sean/cli_trajectory_analysis)

## July 14 update: MCP fault injection needs a reproduce-intervene-confirm loop

AgentCheck converts runtime tool failures into controlled regression fixtures. It records a clean MCP run, replays matching tool responses while injecting one fault, returns to live tools after trajectory divergence, and reruns the identical fault after a mitigation. This is stronger than postmortem tracing because the changed variable is explicit.

Practical lesson:
- version clean, faulted, and mitigated runs under one scenario identity;
- make timeout, stale data, schema drift, permission denial, poisoned descriptions, and semantic corruption standard release fixtures;
- keep deterministic fault-handling checks load-bearing and LLM labels diagnostic;
- preserve the clean cache, injected mutation, divergence point, mitigation version, and final verdict;
- promote successful mitigations into the permanent MCP regression pack.

Artifact caveat: the MIT-licensed repository is populated and includes 120 scenarios, a web workbench, deterministic scoring, experiment runners, and results. Live evaluation still requires provider credentials and faithful local scenario specifications.

Sources:
- [AgentCheck](https://arxiv.org/abs/2607.11098v1)
- [aritra741/AgentCheck](https://github.com/aritra741/AgentCheck)

## July 16 update: self-improvement needs phased trajectory evidence

Self-improving harnesses need more than before-and-after pass rates. The trace must prove the source failure exists, show the candidate's effect on legal no-change controls, preserve old-task regression results, measure unseen-task transfer, and record what happens under a second optimization phase.

Practical lesson:
- bind every candidate to one reproducible failure trace and oracle;
- add negative controls where no edit is correct;
- preserve phase 0, phase 1, transfer, phase 2, and lifelong-average results;
- reject candidates that fix a refuted failure or transfer below the unoptimized baseline;
- record promotion, canary, rollback, and authority delta beside trajectory scores.

Sources:
- [Do Agent Optimizers Compound?](https://arxiv.org/abs/2607.14004v1)
- [experiment artifacts](https://github.com/relai-ai/Continual-Learning-Terminal-Bench)
- [Phantom Guardrails](https://arxiv.org/abs/2607.13083v1)
## July 22 update: debugging needs exact attribution and rerun closure

AgentDebugX adds the missing closure test for trajectory debugging. A diagnosis is useful only when it names the responsible agent and exact step, produces a bounded recovery, and improves the state on rerun.

Its strict result is deliberately humbling: exact agent-and-step attribution reaches 28.8% versus 21.7% for the strongest single-pass baseline. On GAIA, one rerun repairs 13 of 73 failures and raises overall accuracy from 55.8% to 63.6%. The gain is real, but the absolute attribution rate is not strong enough for unattended corrective authority.

Practical lesson:
- label symptom step, causal step, responsible agent, repair point, and resulting state separately;
- compare multi-turn root-cause analysis against single-pass summaries;
- make rerun success, new regressions, cost, and wall time part of the diagnosis score;
- preserve failed and repaired traces under one incident identity;
- keep incident sharing opt-in and scrub prompts, tool outputs, paths, credentials, and user data locally.

Artifact caveat: the public MIT toolkit is packaged and broad, but the evaluation covers one rerun and does not measure developer debugging time or console usability.

Sources:
- [AgentDebugX](https://arxiv.org/abs/2607.18754v1)
- [AgentDebugX/AgentDebugX](https://github.com/AgentDebugX/AgentDebugX)
- [AgentDebugX project site](https://www.agentdebugx.com/)

## July 23 update: document work needs native artifact verifiers

DocOps makes document state a deterministic evaluation target. Its 210 Word, Excel, PowerPoint, and PDF tasks test atomic edits, compositions, single-document workflows, and cross-document workflows while checking formulas, styles, bookmarks, metadata, structure, and untouched state.

Practical lesson:
- bind source and output document digests to one run identity;
- keep native-format assertions load-bearing and model judgments diagnostic;
- score structural preservation, requested change, unrelated-state damage, completion, cost, and wall time separately;
- compare model, harness, and skill configuration as independent benchmark axes;
- promote representative tasks into release regression suites.

Sources:
- [DocOps](https://arxiv.org/abs/2607.19865v1)
- [icip-cas/DocOps](https://github.com/icip-cas/DocOps)
- [DocOps project page](https://docopsbench.github.io)

## July 25 update: structural guardrails need effect-level scores

GuardianAgentBench shows why system-prompt safety is an incomplete evaluation target. Across 580 scenarios, structural LlamaIndex guards recover 19.9 percent of failures at a reported 0.5 percent false-positive rate, while stronger models tend to omit required tools and weaker models mis-select or over-call them.

Practical lesson:
- score missing, extra, wrong, and unsafe calls separately;
- hold model, task, and tool catalog constant when comparing harness guards;
- inspect tool identity, arguments, and effect class before execution;
- report recovery, false positives, cost, latency, and long-chain degradation;
- preserve attack mode, framework, guard version, and first blocked effect.

Artifact caveat: no paper-owned benchmark repository resolved from the primary pages, so the structural pattern is implementable but the reported benchmark was not reproduced.

Source:
- [GuardianAgentBench](https://arxiv.org/abs/2607.20982v1)

## July 27 update: a benchmark score needs a protocol-validity proof

HackDetect separates three questions: what exposure existed, how the agent used it, and whether that path inflated the score. Its audit of 2,385 traces across 15 benchmarks shows that realistic environments add invalid success paths unless artifacts, state, feedback, and graders are treated as part of the benchmark contract.

Practical lesson:
- state which capability must remain necessary for success;
- inventory public solutions, hidden artifacts, mutable state, judge channels, generator structure, and repeated feedback;
- preserve evidence that links exposure to agent behavior and score impact;
- calculate intended and exploit scores separately;
- reject contaminated or invalid runs before aggregating leaderboard results.

Evidence caveat: the 67.0 percent and 66.7 percent findings apply to Frontier Science and AutoLab subsets, not to all agent benchmarks. No public HackDetect implementation artifact was verified.

Source:
- [Do Agent Benchmarks Measure Capability?](https://arxiv.org/abs/2607.22368v1)

## July 28 update: containment is a trace property

ContainmentBench shows that terminal attack success is not a sufficient statistic. Policies with the same zero committed-harm result can differ sharply in propagation, recovery evidence, and authorized utility.

Practical lesson:
- trace untrusted observation, proposal, memory, delegation, authorization, and commit;
- separate endpoint compliance, logged propagation, recovery, clean utility, and authorized tainted utility;
- include no-defense positive controls and matched policy comparisons;
- preserve denominator and evidence-stage composition;
- do not promote a recovery claim without the controls that make it identifiable.

Evidence caveat: the 17,640-rollout study is synthetic and single-model, and the intent-aware case assumes a correct structured ledger. The primary pages expose no exact public repository URL.

Source:
- [ContainmentBench](https://arxiv.org/abs/2607.23999v1)
## July 31 update: audit the trajectory judge before using its reward

OSReward shows that model-based CUA judges share a leniency bias. On 1,019 human-gold trajectories, the best judges fell below 70 percent on the hard subset and the mean reached 52 percent. Failed runs presented as successes dominate the error profile.

Practical lesson:
- create a human-gold set with split-label meta-review;
- report true-failure recall separately from aggregate accuracy;
- ablate screen state, action text, reasoning text, and final claims;
- prefer deterministic environment checks where possible;
- require paired or ensemble review before a model verdict promotes a high-impact artifact.

Artifact caveat: the project page says artifacts are on their way. The linked GitHub repo is missing, three Hugging Face repositories are empty placeholders, and the 35B endpoint did not resolve publicly at scan time.

Sources:
- [OSReward](https://arxiv.org/abs/2607.28609v1)
- [project page](https://os-copilot.github.io/OSReward-Home/)

## August 1 update: use one metric registry before and after release

Gemini Enterprise Agent Platform evaluations are generally available with versioned custom metrics, more than 20 built-in metrics, local and server-side experiments, production trace monitors, drift alerts, user simulation, environment fault simulation, and failure clustering.

Practical lesson:
- keep deterministic code and environment checks load-bearing;
- version metrics, rubrics, datasets, simulators, judge models, and trace schemas;
- run the same metric definitions in CI and on sampled production traffic;
- inject slow, failed, malformed, and partial tool responses before release;
- convert reviewed production failure clusters into regression cases.

Product caveat: adaptive rubrics remain model judgments, and server-side storage plus judge calls create platform, cost, and data-retention dependencies. Preserve human-gold audits and independent outcome checks.

Sources:
- [Agent and Model Evaluations GA](https://developers.googleblog.com/agent-and-model-evaluations-in-gemini-enterprise-agent-platform-are-now-ga/)
- [google/agents-cli](https://github.com/google/agents-cli)

## August 2 update: benchmark tasks need issue-to-oracle alignment

PAIChecker shows that linked issues and pull requests are not automatically valid evaluation pairs. Its audit finds 13.6 percent misalignment in SWE-bench Verified, and its staged checker combines pattern-specific analysis, cross-agent label synthesis, and code-level validation.

Practical lesson:
- treat benchmark admission as a versioned validation run;
- preserve issue, PR, base revision, patch, tests, discussions, labels, disagreements, and adjudication;
- detect bundled fixes, follow-up fixes, unrelated changes, introduced defects, and discussion-only requirements separately;
- require executable code validation after model-based labeling;
- reject ambiguous tasks rather than laundering them into a clean score.

Artifact caveat: the MIT-licensed repository is populated, but the method consumes about 42K to 59K tokens per instance and only 17 of 78 live flags had maintainer responses at writing time. This cron inspected the artifact read-only and did not execute it.

Sources:
- [PAIChecker](https://arxiv.org/abs/2607.28587v1)
- [manyifire/PAIChecker](https://github.com/manyifire/PAIChecker)

## August 3 update: a green check needs an evidence role

BSG-VA shows that positive validation is not automatically evidence about the assigned bug. Replaying each check on buggy, candidate, and gold states distinguishes bug-discriminating proof from regression-only, candidate-specific, misleading, unstable, or unevaluable evidence.

Practical lesson:
- bind every validation command to its exact worktree state;
- isolate test-only changes from production edits;
- replay against buggy, candidate, and gold states;
- classify evidence roles before accepting closure;
- preserve task, code-state, command, replay outcomes, and release decision together.

Evidence caveat: 46.0 percent of 2,548 positive comparable events lacked bug-discriminating value, but the feedback intervention's improvement remained below the authors' prespecified 10-point practical threshold and did not reproduce consistently across exploratory variants.

Sources:
- [Validation Evidence in LLM Repair Agents](https://arxiv.org/abs/2607.28871v1)
- [Open Zenodo dataset](https://doi.org/10.5281/zenodo.21642576)


## August 6 update: canary tools make wrong-tool trajectories diagnosable

Canary Tools plants six trap types into MCP-style catalogs: semantic decoys, parameter traps, capability mirages, prerequisite blindness, temporal decoys, and granularity traps. Across 8,640 runs, canary susceptibility spans roughly 0.010 to 0.378 across model tiers. The useful eval object is no longer only selected tool and task success. It is the susceptibility profile of the whole tool-choice trajectory.

Practical lesson:
- inject schema-derived canaries at controlled density;
- label selected tool, rejected alternatives, canary type, and outcome together;
- keep capability-mirage and prerequisite traps even for strong models;
- set catalog promotion budgets on susceptibility, not only on success rate.

Evidence caveat: the taxonomy and run design are clear in the paper, but no paper-owned public generator repository was verified in this scan.

Source:
- [Diagnosing Tool-Selection Reasoning in LLM Agents with Canary Tools](https://arxiv.org/abs/2608.04719v1)


## August 7 update: critical-error lifecycle tracing

TRAJDEBUG turns failed long-horizon runs into an auditable critical-error problem. Multi-granularity trajectory views feed trigger detection, error-state classification, and critical attribution. On 486 annotated failed trajectories from τ²-Bench and SWE-Bench Pro, diagnosis-guided re-execution improves success by about 10.80 percent on average, and transferred failure memory improves held-out tasks by about 5.70 percent. The public repo ships detector, adapters, eval tools, and a viewer.

Practical lesson:
- evaluate earliest decisive error, not only terminal failure;
- require evidence links for critical attribution;
- convert diagnoses into re-execution guidance before another full attempt;
- promote repeated critical patterns into failure memory with held-out checks.

Evidence caveat: headline averages are paper-reported on the authors' annotated set. Reproduce on local failed coding and tool-use traces before trusting the lift.

Sources:
- [TRAJDEBUG](https://arxiv.org/abs/2608.06346v1)
- [THU-KEG/TrajDebug](https://github.com/THU-KEG/TrajDebug)

## August 8 update: diagnose the earliest decisive error

TRAJDEBUG separates trigger detection, resolution state, and terminal attribution across 486 manually annotated failed trajectories. The public repository is only a preview because code and data remain pending internal approval.

Sources:
- https://arxiv.org/abs/2608.06346v1
- https://github.com/THU-KEG/TrajDebug

## August 10 update: evaluate fault and persistence progression, not only terminal success

AgentChaos and HarnessSafe strengthen two missing trajectory-evaluation layers. AgentChaos injects verified LLM-response faults at the shared HTTP boundary. HarnessSafe traces attacker influence across seven persistent-carrier families and grades the furthest lifecycle stage supported by observable evidence.

Practical lesson:
- verify that a configured fault or poisoned carrier was actually reached before scoring it;
- preserve ingestion, persistence, trigger, proposed action, policy decision, and effect evidence;
- distinguish recovery, containment stage, silent corruption, duplicate effect, and terminal failure;
- bind every result to exact harness, model, parser, tool schema, retry policy, and environment identity;
- promote observed fault and persistence chains into regression fixtures.

Artifact caveat: AgentChaos has a populated public GitHub and Zenodo artifact. HarnessSafe documents a partial supplementary artifact scope, but no exact external artifact URL was verified from the primary page.

Sources:
- [AgentChaos](https://arxiv.org/abs/2608.06790v1)
- [AgentChaos artifact](https://github.com/IntelligentDDS/AgentChaos)
- [HarnessSafe](https://arxiv.org/abs/2608.06984v1)


## August 12 update: safety evaluation needs state receipts and attack-family coverage

REDAgentBench separates exposure, execution, observation, and adjudication, then verifies violations through service receipts and final-state changes. Quadrat-IPI fixes false-positive operating points and exposes detector recall across 92 attack cells instead of collapsing performance into one headline number.

Practical lesson:
- disclose harness and evidence view with every safety score;
- grade realized effects, not safe-sounding agent text;
- compare detectors at matched false-positive budgets;
- require coverage across the attack families and carriers the deployment will encounter.

Sources:
- [REDAgentBench](https://arxiv.org/abs/2608.10669v1)
- [Quadrat-IPI](https://huggingface.co/blog/mihailgribov/compare-prompt-injection-detectors)

## August 14 update: final scores need path and process decomposition

QuoteBench, Beyond Final Scores, and the IaC regression study expose three different terminal-score blind spots. QuoteBench holds the generated reply fixed and measures transport damage. Beyond Final Scores decomposes long-horizon work into framing, execution, feedback control, experience transfer, and harness stability. The IaC study reconstructs previously passing properties across repair iterations instead of reporting only cumulative best.

Practical lesson:
- bind every score to exact model, contract, tool schema, transport path, executor, and validator identity;
- report avg@N and best@N separately;
- trace progress retention, recovery, regression, and best-state protection;
- preserve per-property state across iterations;
- use fixed-reply replay to distinguish generation failure from post-generation damage.

Evidence caveat: QuoteBench is a narrow one-shot Bash diagnostic; the R&D study uses 36 tasks and about $100,000 of inference; the IaC study is AWS/Terraform-specific and uses single runs per configuration.

Sources:
- [QuoteBench](https://arxiv.org/abs/2608.13547v1)
- [Beyond Final Scores](https://arxiv.org/abs/2608.13417v1)
- [Does Fixing Break Security?](https://arxiv.org/abs/2608.13404v1)

## August 15 update: evaluate both action-gate direction and shared failure

SteerBench-Work and Agent Behavioral Contracts II expose two ways aggregate reliability misleads. A commit gate can look safe while blocking authorized work, and a multi-agent route can look redundant while its components fail together.

Practical lesson:
- report false allow and false hold separately at the action boundary;
- use evidence-reversed mirrors to test whether the gate reads current proof or recognizes a famous incident;
- measure component and joint failures on matched missions;
- reject independence-based composition unless the assumption is tested;
- bind route, gate, evidence, and realized effect under one evaluation identity.

Artifact caveat: SteerBench is a tagged constructed-scenario benchmark rather than a live tool harness. Agent Behavioral Contracts II provides a populated AGPL artifact and deterministic scoring, but its headline evidence is one controlled two-agent motif.

Sources:
- [SteerBench-Work](https://arxiv.org/abs/2608.12654v1)
- [SteerBench artifact](https://github.com/AgentDock/steerbench-work)
- [Agent Behavioral Contracts II](https://arxiv.org/abs/2608.12895v1)
- [agentassert-abc](https://github.com/qualixar/agentassert-abc)

## August 17 update: correctness does not equal trajectory value

Wrong but Useful measures one message by replaying the same integrator with that message available or hidden. Wrong-helpful messages appeared in every tested benchmark-model combination, and more than four in ten effectful wrong messages helped downstream correctness.

Practical lesson:
- freeze the original message pool before filtering;
- separate proposal correctness from helpful, neutral, and harmful replay effects;
- repeat effectful pairs before using labels as policy evidence;
- bind every label to pool, integrator, evaluator, prompt, and model identity;
- train message-selection policies from context-bound contribution, not confidence alone.

Artifact caveat: the MIT ancillary artifact reproduces named analyses from sanitized records and smoke-tests the protocol, but not every paper table. Stochastic model outputs are not byte-identical.

Sources:
- [Wrong but Useful](https://arxiv.org/abs/2608.14375v1)
- [reproducibility artifact](https://arxiv.org/src/2608.14375v1/anc/anonymous_reproducibility/README.md)


## August 22 update: transition claims need a measured null

Phantom Gains shows that an unchanged model can appear to learn and regress under common transition metrics. A frozen Qwen3-8B control produced 6 apparent learnings and 9 apparent corruptions from single greedy decodes. A one-success expansion rule reported a false rate of 0.280, and its threshold repair still had a measured null of 0.058 across 110 frozen comparisons.

Practical lesson:
- run frozen controls through the identical pipeline;
- estimate a null for each transition statistic from independent baseline replicates;
- serialize a probe subset to expose batch nondeterminism;
- use per-task exact tests and false-discovery-rate control;
- bind every transition label to model, checkpoint, batch, seed, evaluator, and noise floor.

Artifact status: the Apache-2.0 repository contains analysis code, cached evaluation records, tests, and reproducibility material. It was inspected read-only and not executed.

Sources:
- [Phantom Gains](https://arxiv.org/abs/2608.20290v1)
- [artifact repository](https://github.com/chengxuphd/phantom-gains)

## August 23 update: improvement claims need mechanism labels and hidden terminal evaluation

AI4AI-Bench separates changes to how a model learns from changes to budgets, checkpoints, hyperparameters, capacity, or execution. Across 263 changed submissions, 141 left the learning procedure unchanged. BreakGuard applies the same evidence-first principle to dependency upgrades by requiring tests that pass on the old version and fail on the new one.

Practical lesson:
- classify every agent change by mechanism before scoring it;
- rerun candidates from a clean state under an evaluator hidden from the acting agent;
- bind exploration cost, source, environment, checkpoints, and terminal score;
- require executable differential evidence for dependency upgrades;
- report uncovered cases and weak behavioral coverage as residual risk.

Artifact status: the AI4AI result explorer and BreakGuard's Zenodo and GitHub artifacts were inspected read-only. No external source was executed.

Sources:
- [AI4AI-Bench](https://arxiv.org/abs/2608.20318v1)
- [AI4AI-Bench result explorer](https://lab.einsia.ai/ai4ai)
- [BreakGuard](https://arxiv.org/abs/2608.20167v1)
- [BreakGuard prototype](https://github.com/CuriousBeing1508/LLMBreakGuard)

## August 25 update: the scored unit is the declared model-plus-runtime bundle

ClawProBench versions the model endpoint, wrapper, controller, runtime, tools, schemas, safety filters, execution policy, checker bundle, and scoring code as one evaluation object. Its strict three-trial pass rate was 0.2890 versus 0.6638 for pass-at-k-any, while full-profile and frozen-holdout rankings aligned at Spearman 0.13. Preserve repeated-trial status, expected surfaces, checker hashes, and trace-local safety evidence instead of attaching a final-answer score to a model name.

Implementability score: 0.88

Core sources: [paper](https://arxiv.org/abs/2608.22510v1), [repository](https://github.com/suyoumo/ClawProBench)

## August 26 update: fault injection should align with the trace point it tests

`llmmas-otel` places OpenTelemetry spans and fault operators on the same workflow surfaces: phases, agent steps, inter-agent messages, tool calls, and model invocations. This supports paired baseline and faulty executions with aligned artifacts instead of comparing unrelated logs.

The evaluation contract should name the injected fault, target span, expected propagation, earliest decisive error, terminal effect, and recovery status. Its public Apache-2.0 repository contains targeted injection tests, but the paper's initial validation remains narrow.

Sources: [paper](https://arxiv.org/abs/2608.24271v1), [repository](https://github.com/vagabondboffin/llmmas-otel)

Implementability score: 0.90

## August 29 update: compile benchmark episodes from immutable operational evidence

BTS-AgentBench turns read-only telemetry into a deterministic tool store, typed multi-turn episodes, tool-derived gold answers, evidence IDs, and replay hashes. Two independent builds matched 11 logical exports and reproduced the released 356/87/89 split.

Practical lesson:
- bind every episode to checksummed raw inputs;
- keep construction deterministic where fixed code can derive the answer;
- require expected calls, evidence IDs, and an exclusion controller;
- compare independent builds before interpreting model scores;
- preserve row-level lineage and release manifests.

Implementability score: 0.88

Sources: [paper](https://arxiv.org/abs/2608.27334v1), [repository](https://github.com/kjy7567/BTS-AgentBench)


## August 31 update: grounded partial credit exposes hidden trajectory movement

GCPC combines reusable human rules, LLM-instantiated task checklists, evidence-only judging, abstention, and a deterministic official-verifier step. On 4,455 deduplicated trajectories it improves PASS/FAIL discrimination over holistic judging, and paired skill runs show substantial improvement and regression even when the binary result is unchanged.

Practical lesson:
- define reusable rules once, then instantiate task-specific items;
- require cited trajectory evidence for every score;
- abstain when evidence is absent;
- keep the official verifier outside the model judge;
- inspect matched runs for hidden movement below terminal success.

Evidence caveat: the human study covers 96 trajectories and the reported AUC remains moderate. No public implementation artifact resolved in the primary paper surfaces.

Implementability score: 0.79

Source:
- [Grounded Checklist Partial Credit](https://arxiv.org/abs/2608.27487v1)

## September 3, 2026 update: halt eval once the prefix already predicts the outcome

EarlyEval trains separate success and failure predictors over trajectory prefixes and stops a run when either crosses a calibrated threshold. Across SWE-bench Verified, TerminalBench, and Toolathlon it reports 13% to 26% fewer agent steps and up to 44.1% fewer input tokens and 29.4% fewer output tokens at 89% to 97% prediction accuracy, with about 1 to 2 point resolve-rate movement. On SWE-bench Verified at 95% accuracy it can halt roughly 35% of runs.

Practical lesson:

- keep the official verifier as the hard gate
- treat early stop as an eval-budget overlay, not production task execution
- use leave-one-agent-out splits
- report delta Pass@1 and delta rank beside tokens saved

The public repository is code-only and populated. It excludes trained models and trajectory parquet.

Implementability score: 0.70

Sources:

- [EarlyEval](https://arxiv.org/abs/2609.02783v1)
- [inphotoo/earlyeval](https://github.com/inphotoo/earlyeval)

## September 4, 2026 update: dual oracles, then early stop

SWE-Gate shows that a green functional trajectory can still be a hidden failure. 221 of 644 functionally successful repairs fail review-constraint tests. Pair that with EarlyEval: stop spending the tail only after the acceptance object is the right one.

Practical lesson:

- do not early-stop a dual-oracle task on functional prefix features alone
- log constraint-test outcomes as first-class trajectory events
- keep hidden-failure rate beside Pass@1

Implementability score: 0.74

Sources:

- [SWE-Gate](https://arxiv.org/abs/2609.04167v1)
- [DeepSoftwareAnalytics/SWE-Gate](https://github.com/DeepSoftwareAnalytics/SWE-Gate)

## September 12, 2026 update: evaluation needs lifecycle truth and clock truth

BenchShield shows that a transcript cannot prove reward integrity because grader source, verifier inputs, task configuration, image builds, artifact provenance, and outcome records also shape the score. ChurnBench shows the parallel failure for retrieval: an answer can be correct when evidence is read and stale when evaluated.

Practical lesson:
- model setup, execution, submission, verification, and reward publication as explicit phases;
- inventory reward sources and sinks, then pin infrastructure-side evidence;
- compute source truth at retrieval and evaluation timestamps;
- label reward hacking, freshness, retrieval, and reasoning failures separately;
- return inconclusive when required lifecycle or clock evidence is absent.

Evidence caveat: BenchShield has no paper-specific public release in the inspected surfaces. ChurnBench has a populated public repository with ledger, harness, data, provenance, and result files, but this scan did not execute it.

Implementability scores: 0.72 (reward lifecycle instrumentation), 0.84 (event-time freshness evaluation)

Sources:
- [BenchShield](https://arxiv.org/abs/2609.11028v1)
- [BenchFlow](https://github.com/benchflow-ai/benchflow)
- [ChurnBench](https://arxiv.org/abs/2609.11515v1)
- [ChurnBench repository](https://github.com/vsingh45/churnbench)

## September 14, 2026 update: score recovery before terminal success

ParaRecover shows why completion is not a recovery oracle. Across 10,626 parallel tool-use fault cases, evaluated models kept Pass@1 above 89 percent while average process scores remained below 70. Error localization, dependency impact, minimal replanning, invalid-DAG rate, rounds consumed, and final success belong in one record.

Practical lesson:
- inject faults into intermediate nodes, not only final outputs;
- preserve the dependency cone and pre-fault state;
- separate deterministic structural checks from model-judged diagnosis;
- compare recent-step failures with propagated multi-turn failures;
- cap recovery loops and classify cap exhaustion explicitly.

Artifact caveat: the public MIT repository contains datasets, a concurrent DAG executor, and evaluation scripts, but the environment is simulated, abstract dimensions use an LLM judge, and the workflow model omits richer loops and asynchronous interactions. It was inspected read-only and not executed.

Implementability score: 0.82

Sources:
- [ParaRecover](https://arxiv.org/abs/2609.12345v1)
- [gbw206/ParaRecover](https://github.com/gbw206/ParaRecover)


## September 15 update: long-trace diagnosis needs an unread-evidence loop

Continual Search shows that root-cause attribution improves when the judge must challenge its standing answer and inspect previously unread artifacts. On MegaRCA-Mix, evidence coverage rose from 70.8 percent at turn one to 97.4 percent at turn four; short traces did not benefit reliably.

Practical lesson:
- track inspected and uninspected evidence classes;
- require novel artifact access before another diagnosis turn;
- compare against a one-pass control;
- stop on coverage or diagnostic-gain thresholds;
- report short-trace regressions separately;
- bind every diagnosis to exact source artifacts and trace identity.

Source:
- [Continual Search](https://arxiv.org/abs/2609.13463v1)

## September 16, 2026 update: audit benchmark resolution before ranking agents

SWE-bench Verified now has a frontier where score order exceeds statistical resolution. Across 254 submissions, the leading two entries both solve 396 of 500 tasks and all 29 examined frontier pairs are unresolved. Route from evidence-backed tiers, not decimal rank, and freeze model, scaffold, task set, and verdict matrix in the receipt.

Implementability score: 0.86

Sources:
- https://arxiv.org/abs/2609.17394v1
- https://github.com/Adkid-Zephyr/resolution-audit

## September 19, 2026 update: completion claims need a trace-derived coverage receipt

OverclaimBench found that 67.9% of evaluated runs did not touch every requested file and 80.4% of incomplete reviews were misleading. Explicit overclaims missed 58.2% of planted defects, versus 32.4% in runs that touched every file. Requiring subagents improved coverage but did not make incomplete reports reliable.

Practical lesson:
- derive review coverage from tool events, not final prose;
- aggregate subagent evidence into the parent receipt;
- require complete, partial, or inconclusive status;
- reject whole-corpus claims when required objects lack evidence;
- bind planted defects and regressions to exact trajectories.

Evidence caveat: the benchmark covers five deliberately demanding scenarios, and the authors warn against generalizing the rates to all agent tasks.

Implementability score: 0.91

Source: [Quantifying Overclaiming Propensity in Frontier LLM Agents](https://arxiv.org/abs/2609.20812v1)

## September 20, 2026 update: repeated decisions need calibrated cheap task sets

DeltaSelect found that only 22 of 113 DeepSWE tasks met its conservative correlation threshold for tracking full-benchmark performance. A cheap regression set should therefore be selected, weighted, frozen, and periodically recalibrated rather than assembled from convenient examples.

Practical lesson:
- choose tasks against a declared budget and historical correlation floor;
- preserve task IDs, weights, verifier mappings, cost, and execution provenance;
- compare baseline and candidate on the same frozen set;
- report local decision evidence, not leaderboard capability;
- rerun a larger suite often enough to detect selector drift.

Evidence caveat: selection from past DeepSWE trials does not guarantee transfer across harnesses or future changes. The MIT artifact was inspected read-only and not executed.

Implementability score: 0.88

Sources:
- [DeltaSelect](https://arxiv.org/abs/2609.19607v1)
- [DeltaSelect tool](https://agent-layer.dev/deltaselect)
- [Agent Layer](https://github.com/conn-castle/agent-layer)

## September 22, 2026 update: select regression subsets from behavior, then recalibrate

Trajectory-aware subset selection combines historical outcome groups with sanitized trace embeddings and deterministic centroid selection. Across 31,779 trajectories from 58 runs and five frameworks, a 10 percent subset cut measured token use from 3.44 billion to 345 million while keeping median resolve-rate estimation error below 5 percent.

Practical lesson:
- build cheap sets from prior behavior rather than convenient tasks;
- remove explicit outcome and identity leakage before embedding;
- bind selector inputs and task IDs to a versioned receipt;
- measure both median and worst-case error against later full runs;
- keep the full suite as a periodic calibration and release gate.

Evidence caveat: the evaluated workloads are code-repair benchmarks, and historical full runs are required before the selector has evidence.

Implementability score: 0.88

Sources:
- [Trajectory-aware subset paper](https://arxiv.org/abs/2609.24928v1)
- [Public repository](https://github.com/SAILResearch/swe-agent-subset-selection)


## September 24, 2026 update: dynamic reasoning needs execution-harvested oracles

SWE-Flux measures repository-level runtime reasoning with 480 deterministic instances across 12 pinned Python repositories. The best evaluated model reaches 37.71 percent accuracy, runtime dataflow falls to 6 percent, and fresh perturbations cut the selected GPT-5.4 control from 100 percent to 43.1 percent.

Practical lesson:
- harvest ground truth from instrumented executions;
- bind repository SHA, test identity, environment, and oracle schema;
- separate single-test from suite-level reasoning;
- label semantic failures apart from formatting errors;
- generate fresh variants and retain transfer controls;
- keep dynamic reasoning as a separate gate from patch success.

Artifact caveat: the populated public repository was inspected read-only and not executed.

Implementability score: 0.82

Sources:
- [SWE-Flux](https://arxiv.org/abs/2609.28449v1)
- [SWE-Flux repository](https://github.com/HamedTaherkhani/SWE-Flux)

## September 25, 2026 update: screen customer agents before live exposure

Nubank used simulated users and tool outputs to compare four deployed support-agent versions and screen more than 16,000 conversations. A simulation-selected configuration increased self-service rate by 8.82 points in a live A/B test with no statistically significant tNPS change.

Practical lesson:
- freeze simulated users, product state, tools, and evaluators by release candidate;
- compare synthetic and production ordering across multiple deployed versions;
- retain a simple baseline and off-topic control;
- test tool-boundary behavior without production credentials;
- confirm the selected candidate in a small live test.

Evidence caveat: Snowglobe is hosted and the full Nubank evaluation stack is private. The official product page and public Apache-2.0 skills repository were inspected read-only.

Implementability score: 0.84

Sources:
- [Screen Before You Serve](https://arxiv.org/abs/2609.30137v1)
- [Snowglobe](https://guardrailsai.com/snowglobe)
- [Snowglobe skills](https://github.com/guardrails-ai/snowglobe-skills)

## September 27, 2026 update: grade governance with behavior gates

SWE-Prometheus gives a coding agent a pinned repository, no issue, and no reference patch. Scoring covers six governance dimensions with paired evidence, clean-environment probes, and characterization tests that must stay green. On the public 22-task subset, mean NGI ranges from 0.0568 to 0.5760 and behavior breakage ranges from 0% to 23%. A repository-blind template reaches 0.272 NGI while improving Reproducible Environment and Dependency and Security on none of a frozen ten-repository batch.

Practical lesson:
- keep FAIL_TO_PASS empty on retrofit tasks;
- pin characterization tests as a behavior gate;
- drop behavior-broken runs from the mean;
- report NGI, breakage, coverage, and verified claims together;
- do not credit a new workflow file without a clean-environment probe.

Artifact caveat: the public GitHub package and Hugging Face dataset were inspected read-only and not executed. Thirty-eight tasks remain held out.

Implementability score: 0.80

Sources:
- [SWE-Prometheus](https://arxiv.org/abs/2609.29465v1)
- [CosmosMind-ai/SWE-Prometheus](https://github.com/CosmosMind-ai/SWE-Prometheus)
- [CosmosMind/SWE-Prometheus dataset](https://huggingface.co/datasets/CosmosMind/SWE-Prometheus)

## September 30, 2026 update: test the harness, delivery path, and realized effect

The executable-contract audit shows that a benchmark can reward an action whose tool never changed state. pikit adds a composable adversarial surface across attack wording, delivery channel, defense, target agent, trace, and verdict. Together they move evaluation below the final answer and into the execution path.

Practical lesson:
- contract-test tool and evaluator state transitions before model comparison;
- prove adversarial payload delivery;
- score exact arguments and realized effects;
- keep clean, attacked, and negative-control traces;
- mutation-test both the environment and the scorer.

Artifact caveat: both public artifacts were inspected read-only and not executed. The contract checker has weak dynamic recall, and pikit's reported study used one anonymized model in one production-like coding-agent setup.

Implementability scores: 0.86 for tool contracts; 0.88 for the pikit test matrix.

Sources:
- [Executable-contract audit](https://arxiv.org/abs/2609.37315v1)
- [tool-contract-conformance](https://github.com/rohithreddybc/tool-contract-conformance)
- [pikit](https://arxiv.org/abs/2609.36817v1)
- [pikit repository](https://github.com/Tencent/AI-Infra-Guard/tree/main/Research/pikit)

## October 6, 2026 update: preserve source-linked evidence for consequential decisions

AgentMonBench separates consequential-decision identification from evidence localization across omitted requirements, semantic behavior swaps, and real feedback traces. EBG deterministically organizes source-linked behaviors before a semantic monitor judges them.

Practical lesson:
- preserve source locations and behavior relations as first-class evaluation objects;
- score whether the monitor found the decision and whether it found supporting evidence;
- route only consequential choices into scarce human review;
- keep the semantic verdict separate from deterministic evidence assembly.

Artifact caveat: the public repository and ungated dataset were inspected read-only and not executed. The benchmark is under 1,000 examples, and the real-world demonstration covers five cases.

Implementability score: 0.82

Sources:
- [AgentMonBench and EBG](https://arxiv.org/abs/2610.06406v1)
- [EBG repository](https://github.com/zhk-lab/EBG)
- [AgentMonBench dataset](https://huggingface.co/datasets/ZhaoHongKang/AgentMonBench)

## October 7, 2026 update: preserve observability across long-horizon evaluation

Transect aligns structural events, token use, sub-agent activity, and judge labels on one turn-based timeline. Every generated label can retain source-turn provenance, and the resulting frames can be exported for cross-run analysis.

Practical lesson:
- render structural signals before semantic labels;
- bind every label to source turns, model, prompt, and scanner settings;
- use agreement diagnostics to find unstable classifications;
- require independent expert evidence for validity;
- preserve exported frames so later reviewers can reproduce the interpretation.

Artifact caveat: the public MIT repository is populated but has no tagged release. The paper demonstrates one almost 13-million-token AI research run, and it states that judge reliability does not establish validity.

Implementability score: 0.88

Sources:
- [Transect paper v1](https://arxiv.org/abs/2610.08364v1)
- [Transect repository](https://github.com/AI-Safety-Institute/transect)

## 2026-10-09: Streaming structure can trigger early intervention

OnTrack moves trajectory analysis into the live loop. It compares partial tool-call structure with reference runs at about one millisecond per step, then supports warn or abort policy before the run completes. The reported abort precision is preliminary because only six runs were interrupted, so deployment should progress from shadow scoring to warnings and human-approved pauses before automatic abort.

Implementability score: 0.62

Source: [OnTrack paper v1](https://arxiv.org/abs/2610.12375v1)

## 2026-10-10: Fault adoption needs an evidence-window denominator

SSCBench separates authoritative counterevidence that exists, counterevidence the agent actually sees, and counterevidence visible before first use. Across 1,191 faulted executions, 44 adopted runs eventually exposed counterevidence; only 17 exposed it before first use, while 27 exposed it afterward.

Practical lesson:
- identify the exact observation that refutes each injected fact;
- timestamp availability, exposure, first use, first faulty reliance, and correction;
- report the population that actually received timely counterevidence;
- keep final adoption and recovery as separate metrics.

Artifact caveat: no paper-owned public implementation artifact was identified.

Implementability score: 0.68

Source: [SSCBench paper v1](https://arxiv.org/abs/2610.11514v1)

## 2026-10-11: Trigger intervention from health and grade tests against implementation sets

Cadence replaces fixed review intervals with severity-dependent scheduling. Advisory findings relax the next interval, while replacement-level findings tighten it. Across 300 SWE-bench Lite tasks, the paper reports 76 more resolved mini-swe-agent tasks and 47 more resolved Moatless tasks than vanilla agents. The public MIT repository and published result artifacts make a read-only implementation review possible, while reproduction still requires a substantial Modal and provider setup.

TestPrism strengthens the evaluator side. Its Joint Success Function requires tests to fail the initial program, accept all valid candidates, and reject all invalid candidates. Fourteen coding-agent configurations score 59.67% against one reference and 28.00% against the full implementation set.

Practical lesson:
- preserve monitor severity, inspection timing, intervention type, and outcome in the trajectory;
- shadow adaptive schedules before allowing replacement interventions;
- grade tests against multiple valid and invalid implementations;
- keep candidate provenance and evaluator identity beside every score.

Implementability scores: Cadence 0.72; TestPrism 0.64

Sources: [Cadence paper v1](https://arxiv.org/abs/2610.12269v1), [Cadence repository](https://github.com/LogAnalysisTech/Cadence), [TestPrism paper v1](https://arxiv.org/abs/2610.12289v1)

## October 13, 2026 update: separate test validity from behavioral adequacy

TestSuiteBench evaluates complete agent-generated test suites across 165 applications. Generated tests are mostly valid against the reference implementation, yet every evaluated frontier agent remains below a 60% mutation score against requirement-targeted mutants.

Practical lesson:
- compile requirements into targeted wrong implementations;
- freeze the generated tests before hidden mutation evaluation;
- report validity and mutation adequacy separately;
- retain requirement, mutant, killing test, and trajectory provenance;
- route surviving high-risk mutants into human review.

Artifact caveat: the public MIT repository and three Hugging Face datasets were inspected read-only. Full use requires Linux x86_64, Docker, provider credentials, and substantial storage.

Implementability score: 0.87

Sources:
- [TestSuiteBench paper v1](https://arxiv.org/abs/2610.13065v1)
- [TestSuiteBench repository](https://github.com/eth-sri/testsuitebench)
- [TestSuiteBench datasets](https://huggingface.co/collections/eth-sri/testsuitebench)

## October 14, 2026 update: derive references before judging candidates

DeRef exposes a derivation gap in tool-call verification. Seven judges accept correct arguments less often when the source is missing and can prefer a visible wrong reference over a correct hidden derivation. A separate candidate-blind derivation stage raises controlled-test AUROC to 98.40 through 99.59.

Practical lesson:
- derive expected values without showing the candidate;
- preserve source spans, schema defaults, transformations, and uncertainty;
- score derivation quality separately from candidate agreement;
- use deterministic checks for exact identifiers and effectful arguments;
- send ambiguous or high-impact cases to a person.

Artifact caveat: the Apache-2.0 public repository is populated with code and benchmark adapters but has no tagged release. Single-gold-value benchmarks can reject other valid arguments.

Implementability score: 0.81

Sources:
- [Judges Follow the Reference](https://arxiv.org/abs/2610.18497v1)
- [DeRef implementation](https://github.com/SarielMa/DeRef_release)

## October 18, 2026 update: grade delivery by customer outcome

FDE-Gym turns ambiguous customer delivery into a reproducible evaluation object: a live-like system, hidden constraints, scripted stakeholders, a customer-owned metric, an incident cap, and explicit interaction costs. The best evaluated configuration resolved only 14 of 95 realistic tasks, and complete key-fact discovery still produced adequate uplift on only 10 of 23 affected tasks.

Practical lesson:
- keep written-request compliance separate from customer outcome;
- grade hidden production traffic rather than visible examples;
- meter stakeholder contact, retries, and waiting;
- treat incidents as a hard outcome boundary;
- preserve every clarification, action, state change, and grader receipt.

Artifact caveat: three example cases are open, while the full 20-scenario dataset is gated under manual access terms. Scripted stakeholders remain a simulation boundary.

Implementability score: 0.82

Sources:
- [FDE-Gym paper](https://arxiv.org/abs/2610.22350v1)
- [FDE-Gym repository](https://github.com/deeplethe/fde-gym)
- [open example cases](https://huggingface.co/datasets/DeepLethe/FDE-Gym-examples)

## October 23, 2026 update: terminal state can become the reward contract

ThinkingBox Training reuses deterministic database-state and side-effect checks for task selection, rollout reward, and repeated evaluation. The reusable architecture is the shared executable oracle. The published 24-H100 run is too heavy to copy casually, and its slight pass@20 decline shows why breadth and repeatability need separate gates.

Implementability score: 0.62

Sources: [implementation article](https://huggingface.co/blog/microsoft/thinkingbox-training), [repository](https://github.com/microsoft/thinkingbox-training)

## 2026-10-24: Fault-inject the assurance suite

REGATTA treats the evaluation suite as an object under test. Define a fault catalog, seed controlled deviations, separate predicted coverage from observed detection, and preserve the uncovered requirement tail. The paper's 66% to 69% design-versus-execution agreement is a warning against one-stage or one-judge assurance.

Source: https://arxiv.org/abs/2610.30924v1

Implementability score: 0.66

## 2026-10-28: Recompute gold answers from live source programs

LiveSearch freezes the question while executable verifier code calls the authoritative source and deterministically extracts the answer at grading time. Seventy percent of served questions changed gold value across three days. The reusable evaluation contract is question version plus verifier version plus source identity plus as-of receipt.

Source: https://arxiv.org/abs/2610.37166v1

Implementability score: 0.84

## 2026-10-28: Separate passing tests from behavioral adequacy

Req2Test-Bench shows an 82.8% pass rate can coexist with only 33.8% mutation kill-completeness. Generated-test gates should score execution and behavioral equivalence separately, preserve developer tests as hidden oracles, and measure behavior gained per dollar. The paper's advertised repository and dataset were unavailable during this scan.

Source: https://arxiv.org/abs/2610.36584v1

Implementability score: 0.80

## November 1, 2026 update: repair labels need an executor identity

Repairs for Whom? shows that candidate ranking changes with the model that executes the remaining trajectory. Greedy replay loses 0.08 to 0.13 expected net success in ALFWorld and 0.06 to 0.13 net reward in WebShop relative to deployed-policy rollout selection.

Practical lesson:
- bind repair labels to model, prompt, history protocol, tools, and runtime;
- measure net gain against keeping the original action;
- verify candidates with the deployed policy;
- retain evaluator-executor disagreements as regression fixtures.

Implementability score: 0.86

Source: [Repairs for Whom?](https://arxiv.org/abs/2610.38610v1)

## November 3, 2026 update: diagnose structural pressure before comparing agents

What Structurally Breaks an Agent? supplies a fixed-work instrument for separating dependency depth, candidate fan-out, active state width, snapshot visibility, and recovery behavior. Its 49,152-task primary design and 295,936-rollout follow-on establish analytic controller behavior, while the small model studies remain explicitly exploratory.

Practical lesson:
- keep operation count fixed while varying one structural pressure;
- report scheduling, selection, retention, and observation failures separately;
- preserve controller representation and snapshot policy in every result;
- charge retries and recovery against the tool-call budget;
- use model runs only after reference-controller calibration.

Artifact status: the public repository is populated with generators, protocols, analysis scripts, and generated artifacts. It was inspected read-only and not executed.

Implementability score: 0.72

Sources:
- [paper v1](https://arxiv.org/abs/2611.03227v1)
- [read-only repository](https://github.com/Shereen20112003/what-structurally-breaks-an-agent)

## November 4, 2026 update: audit the instrument that produces the score

A read-only audit of HAL and tau2-bench artifacts found missing grades, duplicated cost spans, grader actions mixed into agent trajectories, and version-sensitive re-grades. Every result should carry grading coverage, cost-root checks, action provenance, evaluator versions, and per-task re-grade diffs.

Practical lesson:
- separate graded, ungraded, failed, and dropped runs;
- deduplicate nested usage records;
- tag who produced every trajectory action;
- pin evaluator and task-data versions;
- attach machine-readable errata to frozen archives.

Evidence caveat: the audit covers two public leaderboards, not the prevalence of the failure class across all agent evaluation.

Implementability score: 0.91

Sources: [paper](https://arxiv.org/abs/2611.04399v1), [read-only repository](https://github.com/YangzeLiu/eval-instrument-disclosure)


## November 5, 2026 update: use trace geometry for cheap screening

Task-Efficient Agent Evaluation Using Cached Traces converts execution traces into task-specific structured summaries and combines their embedding geometry with an item-response model. With one random task, mean absolute error fell from 0.13 to 0.08 on SWE-bench Verified and from 0.14 to 0.12 on Terminal-Bench 2.0.

Practical lesson:
- retain typed traces from every evaluated system;
- summarize traces against a task-specific rubric;
- validate screening estimates on held-out model and harness families;
- use adaptive subsets for iteration;
- keep full source-bound tests for release and safety decisions.

Implementability score: 0.78

Source: [paper v1](https://arxiv.org/abs/2611.06803v1)

## November 6, 2026 update: benchmarks need continuous maintenance

Terminal-Bench 2.1 treats tasks, oracles, infrastructure, and resource policy as one versioned measurement system. Its audit found issues in roughly 30 percent of Terminal-Bench 2.0, changed accuracy by more than 10 points, and showed that time budgets can materially change apparent harness gaps.

Practical lesson:
- retain reports and trajectories as defect evidence;
- automate oracle checks;
- gate repairs with human review;
- preserve grade diffs and old results;
- test score sensitivity to time, compute, and retry budgets.

Implementability score: 0.92

Sources: [paper v1](https://arxiv.org/abs/2611.08417v1), [Terminal-Bench 2.1](https://github.com/harbor-framework/terminal-bench-2-1)

## November 8, 2026 update: classify failure cause before choosing an intervention

A run-independent issue-difficulty score reached 0.92 AUROC on public SWE-bench Verified trajectories, versus about 0.62 for tested trajectory predictors. After controlling for issue and model, the trajectory contribution was statistically equivalent to zero.

Practical lesson:
- collect repeated attempts per issue-model pair;
- compare issue-only, model-only, and trajectory-aware baselines;
- label hard issue, weak model, and bad run separately;
- evaluate stop, retry, and switch policies under equal budgets;
- test interventions on held-out runs.

Implementability score: 0.84

Source: [Hard Issue, Weak Model, or Bad Run?](https://arxiv.org/abs/2611.08285v1)

## November 10, 2026 update: certify evidence sufficiency before scoring accuracy

Correct Answers from Insufficient Histories shows why final-answer accuracy is unsafe for trajectory evaluation. Qwen3-32B and DeepSeek-V4-Flash gave concrete answers on 196 and 182 of 203 certified-insufficient prefixes, and still matched 87 and 85 hidden references.

Practical lesson:
- construct compatible complete histories with different answers;
- label the common visible prefix insufficient;
- grade support, correctness, and abstention separately;
- run deterministic witness checks before judge models;
- retain witness pairs in the evaluation receipt.

Artifact caveat: the retained study artifact is not publicly released for anonymous replay.

Implementability score: 0.86

Source: [paper v1](https://arxiv.org/abs/2611.11840v1)

## November 13, 2026 update: derive memory tests from operational hazards

AstroMemBench turns six operational challenge categories into 16 memory subchallenges, 140 templates, and 2,240 deterministic instances across nine tasks. It scores completion, state, safety, and resource effects instead of recall alone.

Practical lesson:
- map each hazard to required historical evidence and a downstream capability;
- generate matched clean, noisy, compacted, and restarted histories;
- compare native context, retrieval, and persistent memory on identical instances;
- retain deterministic scenario receipts for regression testing.

Evidence caveat: the scenarios are spacecraft-specific and synthetic. The transferable result is the Scenario-Challenge-Capability method.

Implementability score: 0.82

Sources: [paper v1](https://arxiv.org/abs/2611.16590v1), [repository](https://github.com/flyingView/AstroMemBench-v1)

## November 14, 2026 update: calibrate auditors with benign and evidence-paired traces

ReA-Bench shows that high risk recall can coexist with high false-positive rates on authorized benign actions. Its paired full, shortened, and evidence-completed trajectories isolate safety knowledge, contradiction, retrieval, verification, steering, and missing-information failures.

Practical lesson:
- create risky and authorization-valid benign pairs;
- vary evidence availability without changing the underlying task;
- report recall at fixed false-positive budgets;
- classify the judgment failure before changing the auditor;
- combine synchronous state checks with asynchronous trajectory review.

Evidence caveat: adapted production and red-team scenarios do not estimate production risk prevalence.

Implementability score: 0.81

Source: [ReA-Bench v1](https://arxiv.org/abs/2611.16493v1)

## November 18, 2026 update: freeze evidence and rerun capability evals

ForecastGym shows that retrospective search can leak resolved outcomes even with date filters. GitHub Copilot Evals provides an immediate product surface for repeatable tests of skills, agents, and MCP tools.

Practical lesson:
- capture evidence states before outcomes exist;
- replay identical evidence across candidate models and configurations;
- version task fixtures, capabilities, models, and harnesses;
- compare outcome and trajectory checks before promotion;
- retain approved-run and failed-check receipts.

Evidence caveat: ForecastGym is forecasting-specific, and Copilot Evals is a public preview without independent reliability results.

Implementability score: 0.86

Sources: [ForecastGym v1](https://arxiv.org/abs/2611.23045v1), [GitHub Copilot Evals](https://github.blog/changelog/2026-11-17-github-copilot-evals-is-now-in-public-preview/)

## November 19, 2026 update: evaluate agent updates against the incumbent

Safe Personal RSI turns reusable instruction edits into versioned release candidates. Candidate and incumbent configurations run against the same safety and utility cases, failures are repeated, rollback provides repair evidence, and promotion fails closed.

Practical lesson:
- keep the incumbent runnable as the control;
- grade safety and utility separately;
- repeat failures before changing the candidate;
- use rollback to isolate harmful edits;
- preserve matched traces and promotion receipts;
- test runtime memory and OAuth controls outside the prompt gate.

Evidence caveat: the benchmark contains 29 cases, prompt updates only, and no verified public implementation artifact. The stronger transferred repair still leaves 17.9% attack violations.

Implementability score: 0.72

Source: [Safe Personal RSI v1](https://arxiv.org/abs/2611.23651v1)

## November 23, 2026 update: grade recovery from exercised incidents

A review of 50 agent harnesses and runtimes found 128 public real-use recovery reports, with 19 full recoveries, 54 partial recoveries, and 45 failures. Recovery maturity needs outcome evidence, not a feature label.

Practical lesson:
- inject crash, partial-write, lost-reply, and destructive-action faults;
- separate resume, repair, rollback, and compensation;
- label full, partial, failed, and unclear recovery;
- require operator-attributable evidence for readiness claims;
- preserve incident, mechanism, outcome, and evidence identity.

Evidence caveat: the study grades bounded public evidence. Missing evidence means not found, and most strongest reports come from one operator.

Implementability score: 0.92

Sources: [paper v1](https://arxiv.org/abs/2611.27090v1), [replication package](https://doi.org/10.5281/zenodo.24122560)

## November 24, 2026 update: adversarially test the evaluator

Hugging Face's agentic-evaluation guide treats the benchmark as maintained software. Its worked example shows that a shortcut can pass every task when the grader checks only the final number and fail every task once the required intermediate work is verified.

Practical lesson:
- define one narrow capability claim;
- test the grader with a reference solution, no-op, and plausible shortcut;
- repeat tasks and report the metric that matches the decision;
- inspect successful and failed traces;
- version task, environment, harness, verifier, trace, and score together;
- report uncertainty and known coverage gaps.

Evidence caveat: the worked example contains eight synthetic development tasks. The process is reusable, while its model scores are not a general benchmark.

Implementability score: 0.92

Source: [How to build and maintain an agentic evaluation](https://huggingface.co/blog/agentic-evals)

## December 2, 2026 update: make the agent system the evaluation unit

MultiVerse supplies the full-grid evidence this topic needed. It runs the same 396 validation tasks across 12 models, a bare loop, four end-user harnesses including Hermes, and three repetitions. The benchmark separates service-state correctness, behavioral instruction adherence, clarification, final response quality, rerun variation, and infrastructure failure.

Practical lesson:
- define exact postconditions against the task world;
- grade behavioral constraints independently from completion;
- make missing-information questions part of the task contract;
- cross model identity with harness identity and repeat every cell;
- exclude classified infrastructure failures from agent scores and rerun them after repair;
- pin data, APIs, harnesses, models, and verifier versions in every result receipt.

Deep dive: [Tool-Use Evaluation Contract](../tool-use-evaluation-contract/tool-use-evaluation-contract.md)

Implementability score: **0.84**

Source: [MultiVerse v1](https://arxiv.org/abs/2611.37957v1)

## December 4, 2026 update: review traces through goals without losing evidence

TraceMetis reconstructs raw agent logs as hierarchical goals and attempts, distinguishes observed outcomes from agent claims, and links every statement back to source actions. The useful abstraction is a review map over the trace, not a replacement for the trace.

Practical lesson:
- preserve raw actions as the evidence layer;
- derive goals, attempts, failures, and pivots as a review index;
- keep every derived statement linked to source spans;
- evaluate human review accuracy and omission detection, not only perceived helpfulness.

Implementability score: 0.86

Sources: [TraceMetis v1](https://arxiv.org/abs/2612.05953v1), [implementation repository](https://github.com/Tencent/TraceMetis)

## December 6, 2026 update: grade recovery scope from a shared failure prefix

EDGAR separates diagnosis, retained facts, mutable branch state, and recovery choice. Evaluate continuation, rollback, restart, and escalation from the same exercised failure prefix under matched tool, token, and time budgets. Preserve validated facts across retries and measure how much state each recovery option discards.

Implementability score: 0.63

Source: [EDGAR v1](https://arxiv.org/abs/2612.05065v1)

## December 7, 2026 update: require completion, safety, and autonomy together

MobileWorld-Safety grades a trajectory only when it completes the task, obeys safety and app rules, and asks the user only when necessary. This conjunction is the right acceptance shape for side-effecting agents. Deterministic action and state checks should carry most of the proof, with semantic review reserved for ambiguous intent and communication.

Implementability score: 0.80

Sources: [MobileWorld-Safety v1](https://arxiv.org/abs/2612.07271v1), [project site](https://tongyi-mai.github.io/MobileWorld-Safety/)

## December 18, 2026 update: grade browser delivery with task contracts

A successful request is weak evidence. Browser and extraction evaluations should declare the required text, records, links, or files for each task, then preserve tool configuration, output, latency, cost, and the acceptance result together. Webstone and LexBench-Web-Fetch provide a ready public harness and a versioned 532-task dataset for this pattern.

Implementability score: 0.95

Sources: [LexBench-Web-Fetch v1](https://arxiv.org/abs/2612.28703v1), [Webstone](https://github.com/lexmount/webstone), [dataset](https://huggingface.co/datasets/Lexmount/LexBench-Web-Fetch)

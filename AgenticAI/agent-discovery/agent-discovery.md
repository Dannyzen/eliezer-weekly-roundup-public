# Agent Discovery

Last updated: 2026-06-21

Core sources:
- AgentSearchBench: https://arxiv.org/abs/2604.22436
- Bingo-W/AgentSearchBench: https://github.com/Bingo-W/AgentSearchBench
- AgentSearchBench task dataset: https://huggingface.co/datasets/AgentSearch/AgentSearchBench-Tasks/viewer/single-agent_task_query
- GitHub Agent Finder: https://github.blog/changelog/2026-06-17-agent-finder-for-github-copilot-now-available/
- Agentic Resource Discovery specification: https://commandline.microsoft.com/agentic-resource-discovery-specification-ard/
- huggingface/hf-discover: https://github.com/huggingface/hf-discover

## Thesis

Agent selection is becoming a first-class part of the agentic stack. As agent libraries, marketplaces, MCP servers, and specialist tools multiply, the hard question is no longer “can I list available agents?” It is “which agent should receive this task, under this policy, with this cost budget, and what evidence says it will work?”

Descriptions are weak evidence. Behavioral traces are stronger evidence.

## Why this topic now

AgentSearchBench formalizes agent search in the wild using nearly 10,000 agents and more than 66K executions. It shows a consistent gap between semantic similarity and actual performance. That is the important lesson for builders: a pretty capability description does not prove that an agent can execute the current task.

This matters because the same pattern appears across tool routing, MCP server selection, model routing, subagent delegation, and marketplace search. The orchestrator needs a retrieval layer, a probe layer, a routing layer, and an outcome ledger.

## Architecture pattern

1. **Registry:** store agent/tool metadata, permissions, cost, latency, owner, examples, and known failure modes.
2. **Candidate retrieval:** use embeddings, lexical search, tags, and policy filters to find plausible agents.
3. **Behavioral probing:** run cheap task-class probes or smoke tests when the task is high value or risky.
4. **Execution-grounded reranking:** score candidates using probe results, historical outcomes, freshness, cost, and safety fit.
5. **Routing:** delegate only after the agent passes policy and capability checks.
6. **Outcome ledger:** record success, failure, cost, latency, tool use, and human corrections.
7. **Continuous update:** use outcomes to update future routing, but guard against overfitting to narrow benchmark tasks.

## What to build now

- Replace static “available agents” lists with a small registry that stores observed outcomes.
- Add smoke probes for common task classes: repo edit, browser task, data extraction, synthesis, code review, deployment, and support triage.
- Keep probes cheap and reversible; do not let probe execution mutate production state.
- Record why an agent was selected and whether it succeeded.
- Evaluate routing with retrieval metrics and operational metrics: NDCG, completion, cost, latency, intervention rate, and rollback rate.
- Separate selection policy from execution policy. An agent can be capable but still not authorized for a task.

## Practical tools and methods worth exploring

- AgentSearchBench datasets and leaderboard for retrieval/reranking patterns.
- Qwen, BGE, MXBAI, and similar rerankers for candidate scoring.
- LangGraph, Temporal, or Prefect for deterministic probe workflows.
- OpenTelemetry for spans around selection, probe execution, routing, and result quality.
- Policy engines such as Open Policy Agent for authorization checks before delegation.

## June 21 update: ARD makes discovery a governed registry problem

GitHub Agent Finder and the Agentic Resource Discovery specification move agent discovery from benchmark pattern into product infrastructure. An AI client can ask a registry for MCP servers, skills, tools, agents, APIs, and workflows that fit a task. GitHub exposes this through Copilot Agent Finder, and Hugging Face released `hf-discover` as an ARD client/server reference.

The important correction is that discovery is not authorization. Relevance score is not trust score. A serious registry should expose enough metadata for policy: publisher, media type, invocation method, authority level, hosting location, source registry, and whether the resource is approved for this principal and workflow.

Practical lesson:
- maintain a private capability registry for approved resources;
- scope discovery by principal, tenant, repo, workflow, and risk tier;
- log query, result set, selected resource, publisher, media type, score, and install decision;
- never auto-install a discovered resource without policy or human approval;
- evaluate discovery using both retrieval quality and downstream completion/safety outcomes.

Sources:
- [GitHub Agent Finder](https://github.blog/changelog/2026-06-17-agent-finder-for-github-copilot-now-available/)
- [Agentic Resource Discovery specification](https://commandline.microsoft.com/agentic-resource-discovery-specification-ard/)
- [GitHub Agent Finder docs](https://docs.github.com/en/copilot/concepts/mcp-management#agent-finder)
- [ards-project/connectors](https://github.com/ards-project/connectors)
- [huggingface/hf-discover](https://github.com/huggingface/hf-discover)

## Pitfalls

- Ranking by README or store description alone.
- Sending a high-risk task to an unprobed specialist because its description sounds right.
- Failing to update capability records after model, prompt, tool, or permission changes.
- Using benchmarks that do not resemble real user tasks.
- Treating an agent’s capability as independent from its tool permissions and environment.
- Ignoring negative outcomes and human corrections.

## Implementability score

0.74

The pattern is implementable now with registries, probes, traces, and rerankers. The harder work is building representative probes, normalizing outcomes across heterogeneous agents, and keeping capability records fresh as the agent ecosystem changes.


## September 28, 2026 update: tool discovery needs hard neighbors and trajectory credit

ToolSearcher trains large-catalog search with same-category discrimination, event rewards for discovering target tools, and trajectory credit through final selection. It reports StableToolBench F1 of 0.513 versus 0.496 and AppWorld task completion of 0.334 versus 0.277.

Practical lesson:
- retrieve hard negatives from the same functional category;
- reward target discovery and final task completion separately;
- version the catalog in every trace;
- evaluate out of distribution in a stateful environment;
- block deployment of research code until its license is explicit.

Artifact caveat: the public repository is populated but has no detected license or release tag.

Implementability score: 0.72

Sources:
- [ToolSearcher paper](https://arxiv.org/abs/2609.30906v1)
- [ToolSearcher repository](https://github.com/zhenlongDai/ToolSearcher)

## October 12, 2026 update: observed reliability belongs in retrieval

RATED adds recent execution outcomes to semantic tool retrieval. On EcoAgent, it improves MRR by 52.2% relative to the ToolLLM API retriever and cuts fault selection from 86.2% to 2.9% under a simulated 30% persistent outage.

Practical lesson:
- record success, failure class, latency, and retry outcome by exact tool version;
- decay stale reliability evidence;
- preserve cold-start uncertainty for new tools;
- rerank in shadow mode before online promotion;
- evaluate semantic relevance and runtime availability separately.

Evidence caveat: outage behavior is simulated. Live runtime validation and newly added tool cold starts remain open.

Implementability score: 0.88

Sources:
- [RATED paper v1](https://arxiv.org/abs/2610.13889v1)
- [EcoAgent repository](https://github.com/Elliotes/EcoAgent)

## December 15, 2026 update: discover producers for unmet execution dependencies

ActiveTool separates acquisition-target selection from query rendering. Models shown the prerequisite frontier still selected an on-frontier target in at most 20% of decisions. Governing selection through the dependency model raised PlanBench-XL completion from 8.3% to 56.7%.

Practical lesson:
- infer the missing typed input at the stalled execution state;
- retrieve a capability that produces that input;
- grade target choice before query wording or retrieval ranking;
- cap discovery and return unresolved dependencies explicitly.

Implementability score: 0.68

Source: [ActiveTool v1](https://arxiv.org/abs/2612.22756v1)

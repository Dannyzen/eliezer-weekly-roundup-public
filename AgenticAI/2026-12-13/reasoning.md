# AgenticAI Daily Analysis: 2026-12-13

Scope note: arXiv has no Sunday listing. The newest category batch is Friday, December 11. The arXiv item below was submitted December 9 and first listed in that Friday batch. The GitHub and Hugging Face releases are from December 11 to 12.

## 1. Use decision models for bounded routing, not open-ended reasoning

GitHub added programmatic decision models to the Copilot SDK and headless Copilot CLI. A caller can ask up to 32 boolean, multiple-choice, or scoring questions over shared context and receive answer probabilities in one pass.

This is a useful runtime primitive for narrow gates: escalation, tool-family selection, workflow selection, rubric scoring, or deciding whether a full agent turn is warranted. It reduces the cost and variance of using a chat model for every classification. The probability output is evidence for policy, not authority by itself.

Fit in the stack: the model-routing and workflow-admission layer, before expensive planning or effectful tool execution.

Implementable now:
- define closed answer sets and abstention thresholds;
- calibrate probabilities on held-out examples;
- compare cost, latency, false routes, and downstream task success against the current router;
- route low-confidence or consequential cases to a stronger model or human;
- retain the question, model, probabilities, threshold, and final outcome as a receipt.

Practical tools:
- Copilot SDK `decisions.ask`;
- headless `copilot -p --decision` with JSONL output;
- a shadow evaluation before any online authority is granted.

Evidence caveat: the feature is in public preview. GitHub documents the interface and availability, not independent accuracy or calibration results.

Implementability score: **0.95**

Core source: [Decision models in GitHub Copilot](https://github.blog/changelog/2026-12-12-decision-models-in-github-copilot-cli-and-sdk/)

Artifact status: [Microsoft Copilot SDK](https://github.com/microsoft/copilot-sdk) was inspected read-only. It is public, maintained, and has active releases. No code was executed.

## 2. Make agent communication earn its token budget

Hugging Face compared serial solo reasoning, four independent voters, and a four-agent team using a facts-only blackboard. The held-out evaluation used 60 HiddenBench questions, one four-bit Qwen3-4B model, identical total generation caps, 7,200 completed model calls, and 3,120 valid final answers.

With split evidence at the larger cap, the visible board beat independent voting by 10 questions and produced a 16.7 percentage point gain, with a paired 95% interval from 3.3 to 30.0 points. With shared evidence, the board added no new facts but still solved 29 questions versus 18 for independent voting. Hiding the same board reduced the team from 29 to 17. The useful mechanism was evidence delivery and attention, not agent count alone.

Fit in the stack: the multi-agent orchestration and evaluation layer. Communication should be admitted only when it beats equal-budget independent attempts and when message content can be constrained and measured.

Implementable now:
- run solo, independent-vote, hidden-message, and visible-message controls at equal budgets;
- permit evidence on the shared board while rejecting recommendations and unsupported opinions;
- measure paired wins and losses, token cost, latency, and message utilization;
- retain message, source packet, sender, reader, and outcome receipts.

Practical tools:
- the public Hugging Face exercise and saved results;
- local `llama.cpp` for bounded reproduction;
- paired bootstrap or exact intervals over per-task deltas.

Evidence caveat: this is one 60-question laptop experiment with a single quantized model. It demonstrates an evaluation method and a plausible mechanism, not a general law that swarms outperform solo agents.

Implementability score: **0.88**

Core source: [Swarms, Solos, Messageboards, and Artifactory](https://huggingface.co/blog/training-swarms-part-2)

Artifact status: the public article source and reproducibility instructions were inspected read-only. No model or benchmark was downloaded or executed.

## 3. Package domain capability before building another orchestrator

Portable Units of Knowledge removes the domain-specific orchestration from four scientific multi-agent systems and exposes the remaining capability as MCP servers to one coding agent. The public repository includes the MCP servers, exact prompts, and experiment outputs for ports from AutoGen, LangGraph, and custom systems.

The paper reports that the single coding-agent ports reproduced the original experiments. The stronger design lesson is narrower: domain knowledge, procedures, tools, and evidence should be portable capability artifacts. General planning, recovery, and session management can stay in the harness unless a fixed workflow proves necessary.

Fit in the stack: the skills and capability layer below the general-purpose harness. A portable unit can be an MCP server, skill file, procedure, script, or source bundle, provided its authority and evidence are explicit.

Implementable now:
- extract domain procedures and tools from orchestration code;
- package them behind a narrow MCP or skill interface;
- retain exact prompts, source versions, output artifacts, and comparison checks;
- test the same capability with two harnesses before calling it portable;
- keep credentials, side-effect policy, and host grants outside the capability package.

Practical tools:
- MCP servers with narrow tool schemas;
- SKILL.md packages with cited procedures and verification commands;
- golden experiment fixtures and source-bound output comparisons.

Evidence caveat: the demonstrations are scientific workflows and use current coding agents. Complex approval, concurrency, and durable-wait requirements can still justify explicit orchestration.

Implementability score: **0.74**

Core source: [Portable Units of Knowledge v1](https://arxiv.org/abs/2612.15769v1)

Repository: [CFN-softbio/PUK](https://github.com/CFN-softbio/PUK)

Artifact status: repository contents and README were inspected read-only. The public repository contains four case studies and recorded experiment outputs. No code was cloned or executed.

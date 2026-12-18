# AgenticAI daily analysis: 2026-12-02

Today's daily scan identified delegation, harness configuration, and capability discovery as efficiency controls. The Wednesday deep dive adds the missing measurement contract: those interventions are trustworthy only when evaluation separates world state, behavioral constraints, clarification, harness effects, rerun variation, and infrastructure failure.

## Deep dive: evaluate agent systems as state transitions under harnesses

[MultiVerse](https://arxiv.org/abs/2611.37957v1) evaluates 12 models under a bare loop and four end-user harnesses, including Hermes, across 396 validation tasks, five harnesses, three runs, 35 simulated services, and 809 tools. The paper reports 71,280 scored attempts. The strongest model and harness pair reached 70.0%, no harness was consistently best, and individual model, harness, and task-setting combinations showed material gains and losses.

The deeper result is the evaluation shape. Service-state completion, behavioral instructions, clarification, response quality, harness identity, repeated-run variation, and infrastructure errors are separate evidence dimensions. In instruction-bearing tasks, 30.6% of failed attempts achieved the outcome while violating behavioral instructions. In the multi-turn setting, 29.5% ended without asking for information held only by the user.

This won the week because delegation, harness minimalism, harness configuration, and policy assurance all need this measurement surface. A blended success score cannot tell Danny whether an agent completed the right effect, respected the process, asked for missing facts, benefited from the harness, or merely survived a healthy infrastructure run.

The public code, dataset, benchmark site, and Hermes adapter documentation were inspected read-only. The paper experiments use the `v1.0.0` data and API surface, with 396 validation tasks and 809 tools. The current site also exposes a later `v1.1.0` release, so reproduction must pin the paper-aligned version.

Practical next step: build a 12 to 20 task internal matrix with fixed initial state, exact postconditions, process constraints, user-held facts, at least three repeated runs, and separate state, instruction, clarification, response, and infrastructure verdicts.

Implementability score: **0.84**

Durable analysis: [Tool-Use Evaluation Contract](../tool-use-evaluation-contract/tool-use-evaluation-contract.md)

Core sources: [paper v1](https://arxiv.org/abs/2611.37957v1), [code](https://github.com/google-deepmind/MultiVerse), [dataset](https://huggingface.co/datasets/google/MultiVerse), [Hermes harness documentation](https://github.com/google-deepmind/MultiVerse/blob/v1.0.1/docs/harnesses.md)

## 1. Use training-free delegation as a measured cost-control primitive

A controlled study compared software-engineering agents with and without access to cheaper, read-only, ephemeral delegates. The orchestrator could choose when and what to delegate without a learned router or fixed roles. Across issue resolution on SWE-Bench Pro and code review on c-CRAB, median execution cost fell by 13.0% to 13.6% and 44.8% to 82.6%, respectively, with no statistically significant performance change in the tested configurations.

The important mechanism was shorter orchestrator trajectories, less command repetition, and less closing-step looping. Delegation worked as context and trajectory relief, not merely as cheaper token substitution.

Fit in the stack: model routing and multi-agent orchestration. Start with read-only, bounded delegates for search, summarization, repository inspection, and evidence extraction. Keep mutation, integration, and final acceptance with the orchestrator.

Worth exploring now:
- read-only ephemeral delegate contracts
- per-delegate token, latency, and cost receipts
- trajectory comparisons against a no-delegation baseline
- task-aware offload rules before learned routing
- deterministic integration and final acceptance gates

Caveat: the study covers two software-engineering tasks and a small model pool. It supports a practical pilot, not a universal claim that delegation preserves quality.

Implementability score: **0.86**

Core source: [Training-free delegation, arXiv:2612.02273v1](https://arxiv.org/abs/2612.02273v1)

## 2. Treat harness configuration as a first-class experimental surface

IBM's CUGA work held GPT-OSS-120B fixed and changed three harness controls: native function calling, configurable tool shortlisting, and a final-answer pipeline with strict formatting, deterministic cleanup, and retry gates. On VAKRA multihop tasks, the reported success rate rose from 19% to 52.8%. The core changes landed as reusable configuration in the open cuga-agent project, while benchmark-specific integration stayed in a separate adapter.

The result reinforces a useful engineering rule: evaluate model and harness identities together. Tool exposure, call protocol, and finalization policy can dominate the outcome even when the model does not change.

Fit in the stack: harness architecture and deterministic evaluation. Build a configuration matrix over tool selection, native calls versus code-first execution, retry policy, context budget, and final-answer normalization.

Worth exploring now:
- [cuga-project/cuga-agent](https://github.com/cuga-project/cuga-agent), inspected read-only through the primary article links
- [IBM VAKRA](https://github.com/IBM/vakra), benchmark adapter surface
- hybrid embedding plus model tool shortlisting
- strict final-answer schemas with deterministic cleanup
- regression gates that compare one model across harness configurations

Caveat: the blog reports one run per score. The 19% to 52.8% change is a strong implementation lead, but repeated trials are needed before treating it as a stable effect size.

Implementability score: **0.91**

Core source: [Harness Engineering Through Configuration](https://huggingface.co/blog/ibm-research/cuga-lessons-from-vakra)

## 3. Evaluate skill metadata separately from skill procedure quality

A new skill-selection study evaluates three vision-language models across two embodied skill libraries. Selectors chose the correct skill only 43% of the time on average, even though the correct skill remained linearly decodable from hidden states for 64% to 86% of tasks. Removing skills that could never be correct improved accuracy by 13 to 24 points, while swapping names showed that models often followed the name more than the description.

The practical lesson is immediate: a skill can contain a correct procedure and still fail because its discovery metadata or candidate set is poor. Skill evaluation must separate task understanding, candidate retrieval, metadata interpretation, procedure execution, and outcome verification.

Fit in the stack: capability discovery and skills-as-control. Treat names and descriptions as tested routing interfaces, not documentation.

Worth exploring now:
- confusion matrices for skill names and descriptions
- negative-candidate pruning before loading procedures
- candidate-set and metadata ablations
- selected-versus-considered skill receipts
- procedure tests that run only after routing quality is measured

Caveat: the tasks are embodied and the paper was submitted on October 31 but first listed in the December 2 cs.AI batch. Transfer to coding and business-agent skill libraries needs direct measurement.

Implementability score: **0.79**

Core source: [From Internal Evidence to Behavioral Commitment in Embodied Skill Selection, arXiv:2612.00018v1](https://arxiv.org/abs/2612.00018v1)

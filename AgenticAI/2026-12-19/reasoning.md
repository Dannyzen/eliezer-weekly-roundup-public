# AgenticAI Daily Analysis: 2026-12-19

## Scope note

Saturday has no new arXiv announcement batch. The newest category headings remain Friday, December 18, and the relevant Friday papers were already represented in the December 18 synthesis. Today's incremental signal comes from newly published Hugging Face artifacts and read-only repository evidence.

## 1. Train the model inside the harness and grade cost per solved task

Hugging Face released one LoRA adapter for Qwen4-35B-A3B that is trained across Pi's `low`, `high`, and `xhigh` reasoning modes. The useful measurement is output tokens per solved attempt inside the real harness, not generic token length. The model card reports 2% to 13% fewer output tokens per solved task across two agent benchmarks and all three effort levels. On SWE-bench Pro Hard, the accompanying article reports that the adapted model at `high` used 21% fewer output tokens per solved attempt than the base model at `low`, while both reached 69.3% avg@3 at `high`.

Why it matters: reasoning effort is part of the harness contract. A model tuned at one effort setting may not transfer cleanly to another because the harness changes prompts, tool use, and trajectory length. Training and evaluation should cover the actual runtime modes that production exposes.

Fit in the stack: model and harness co-design, agent evaluation, and local inference cost control.

Implementable now:
- measure task success, tool calls, output tokens, latency, and cost per solved attempt by effort level;
- evaluate adapter checkpoints inside the target harness rather than from training loss alone;
- start with the released LoRA or merged GGUF in an isolated Pi evaluation;
- retain the unadapted model as the matched control.

Evidence caveat: the adapter is public and populated, but individual benchmark differences are noisy. Reproducing the training used four NVIDIA B300 GPUs and long packed rollouts, which is materially heavier than testing the released adapter.

Implementability score: **0.72**

Core sources:
- [Qwen4 harness adapters article](https://huggingface.co/blog/qwen4-harness-adapters)
- [Qwen4-35B-A3B Pi adapter model card](https://huggingface.co/harness-hub/Qwen4-35B-A3B-pi-adapted)

## 2. Put narrow control decisions into dedicated scoring models

Two releases use dedicated decision models for bounded agent control.

NVIDIA fine-tuned Nemotron 3.5 Decision to predict when a coding agent can hand off from a capable model to an efficient model. In first-party tests, Switchyard handoffs cut actor API spend by 44.2% on Terminal-Bench 2.1 with a similar solve rate, and by 39.0% on DeepSWE 1.1 with a 2.95 percentage-point solve-rate loss. The router sees only the task and trajectory available at each turn, then emits a readiness score against a configurable threshold.

Tazo's audio decision model accepts audio, a question, and fixed answer options, then returns scores only for those options. On AudioDecisionBench, replacing audio with silence dropped its score from 63.5 to 36.7, which supports the claim that it uses the audio signal. Its strongest reported EARS-bench slices are close to voice-agent control, including 79.4 on turn-taking while a caller reads a number and 67.4 on deciding whether a caller has finished answering.

Why it matters: bounded scoring heads are easier to threshold, shadow, and audit than free-text model judgments. They also fail in measurable ways.

Fit in the stack: model routing, turn-taking, interruption handling, and typed control signals.

Implementable now:
- shadow a readiness score beside the current coding-agent model route;
- define false-handoff and missed-handoff costs before choosing thresholds;
- test turn-taking on representative calls, noise, accents, interruptions, and long prior context;
- send low-margin or out-of-distribution cases to the capable model or a deterministic fallback.

Evidence caveat: both reports are first-party. Tazo explicitly says its probabilities are not calibrated, with EARS-bench expected calibration error of 0.157, and reports weak performance just before a streaming answer changes. The public DECIDE repository exposes an evaluation toolkit and samples, while the full benchmark is private.

Implementability score: **0.70**

Core sources:
- [Nemotron handoff study](https://huggingface.co/blog/nvidia/nemotron-decide-handoff)
- [NVIDIA NeMo Switchyard](https://github.com/NVIDIA-NeMo/Switchyard)
- [tazo-decision-v1 article](https://huggingface.co/blog/tazolabs/introducing-tazo-decision-v1-an-open-audio-decisio)
- [tazo-decision-v1 model card](https://huggingface.co/tazolabs/tazo-decision-v1)

## 3. Train collaboration behavior, then keep the equal-budget control

SmolSwarm self-distills successful four-agent message-board trajectories into Qwen3.5-9B. The article reports that four trained agents match the accuracy of sixteen base-model agents while using about 360,000 output tokens instead of about 1.74 million. On the harder AoPS slice, four trained agents beat the base swarm by 7.8 percentage points, and sixteen trained agents extended that gap to 11.2 points. Four trained agents reached 76.0% on AoPS versus 65.0% for token-matched serial reasoning.

Why it matters: generic instruction tuning can improve solo ability while degrading teamwork. In the reported comparison, Solo-SFT increased solo accuracy from 50.5% to 54.2% but reduced team-of-four accuracy from 69.8% to 60.6%. Collaboration is a distinct behavior with its own training data and evaluation.

Fit in the stack: multi-agent communication, utilization, and training-time orchestration.

Implementable now:
- retain solo, independent-vote, visible-message, and hidden-message controls;
- measure silent agents, message use, token cost, derived latency, and team accuracy;
- train only on source-linked or deterministically graded successful collaborations;
- test transfer to non-math work before adopting the pattern for production orchestration.

Evidence caveat: the strongest evidence is limited to two math benchmarks and one model family. The reported multi-agent RL extension is preliminary and plateaus early.

Implementability score: **0.46**

Core source: [SmolSwarm](https://huggingface.co/blog/smolswarm)

## Daily conclusion

The actionable shift is from asking one general model to make every control decision toward training bounded components against the exact harness and decision surface. Use dedicated scores for routing and perception, train collaboration only when it is a real workload property, and keep outcome gates outside the model.

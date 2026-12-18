# Strategy Weekly Sovereignty: 2026-12-04

## Weekly thesis

Evidence, context, and identity are inputs to authority. They do not become permission until a deterministic policy binds them to a specific effect. This week's strategic research turns that boundary into an implementable control plane.

## 1. Preserve source authority from context ingestion to effect policy

Pydantic AI v2.77.0 keeps low-authority repository context out of the instruction channel. Workspace files, skills, and memory below operator authority arrive as attributed data or tool output. A related study of 41,090 path claims and 184 dependency rules showed why source labels are insufficient by themselves: context claims can drift from the code and need conformance receipts.

[Signals, Not Verdicts](https://arxiv.org/abs/2612.06137v1) carries the same separation to runtime security. PrismGuard keeps user intent separate from source-tagged observations, evaluates literal pending actions with typed risk questions, and leaves the final allow or block decision to deterministic deployment policy. In closed-loop AgentDojo tests, it reduced attack success from 36.58% to 8.26% while retaining 89.41% benign utility.

Why it matters: writable context should inform planning without silently becoming an instruction, a fact, or permission. Provenance, conformance, risk interpretation, and effect policy are distinct stages.

Strategy fit: untrusted-data boundaries, context-to-execution integrity, runtime governance, and evidence provenance.

Implementable now:
- attach source identity and authority to every context object
- reserve instruction channels for application and operator authority
- compile path and dependency claims into CI checks with source-revision receipts
- separate trusted intent from untrusted observations in runtime state
- emit typed risk signals and apply versioned deterministic policy downstream
- bind every decision to the state snapshot, policy version, and effect receipt

Weak point: model-generated state summaries and risk signals can still be wrong. Consequential effects need capability limits, exact identities, and post-effect verification.

Implementability score: **0.84**

Core sources: [Pydantic AI v2.77.0](https://github.com/pydantic/pydantic-ai/releases/tag/v2.77.0), [Authority-aware workspace implementation](https://github.com/pydantic/pydantic-ai/pull/11837), [Does the Agent's Map Match the Territory? v1](https://arxiv.org/abs/2611.29916v1), [Signals, Not Verdicts v1](https://arxiv.org/abs/2612.06137v1)

## 2. Bind effects to verified identity, scoped grants, and current object state

iMCP 1.9.0 approves local clients through verified code-signing identity, separates read and write surfaces per service, confines file access to selected roots, and supports compare-and-set writes using modified time or content hash. xagent 0.8.7 invalidates MCP grants when capability definitions change and records OAuth initiation paths. OpenAI Agents JS 0.23.0 requires replay-safety evidence before selected retries and keeps approval state outside destructive compaction paths.

Why it matters: a friendly client name, remembered credential, or prior approval is weaker than a grant bound to workload identity, capability definition, object version, and one action. Authority should expire when any of those identities drift.

Strategy fit: execution control, local MCP gateways, capability governance, and approval systems.

Implementable now:
- verify workload or publisher identity before client admission
- expose read and write catalogs separately
- bind grants to capability-definition hashes and invalidate on drift
- require object version or content hash for mutation
- classify effect calls as replay-safe, replay-unsafe, or unknown
- retain explicit human approval for consequential calls even from trusted clients

Weak point: process identity does not prove user intent for each invocation. Trusted clients still need scoped action authorization and receipts.

Implementability score: **0.89**

Core sources: [iMCP 1.9.0](https://github.com/mattt/iMCP/releases/tag/1.9.0), [xagent 0.8.7](https://github.com/xorbitsai/xagent/releases/tag/v0.8.7), [OpenAI Agents JS 0.23.0](https://github.com/openai/openai-agents-js/releases/tag/%40openai%2Fagents-core%400.23.0)

## 3. Sovereignty requires owned environments and graders

[Ai2's DR Tulu 2](https://huggingface.co/blog/allenai/dr-tulu2) packages model weights with training and evaluation code, local search datastores, recipes, and a method for turning document collections into task environments. The strategic contribution is the package boundary: corpus, index, questions, graders, rollout environment, and live-transfer tests travel together.

Why it matters: local weights do not create operational sovereignty when training depends on paid search APIs, hidden corpora, or vendor-owned graders. The environment and measurement contract are part of the capability.

Strategy fit: sovereign research infrastructure, reproducible evaluation, and domain-specific agent training.

Implementable now:
- build a licensed local corpus with a versioned search index
- freeze questions and deterministic or rubric-backed graders
- version environment, model, harness, and dataset identities together
- compare simulated and live environments with the same query set
- keep corpus provenance and license manifests beside the evaluation receipt

Weak point: reproducing the full reinforcement-learning pipeline needs meaningful GPU and distributed-training infrastructure. The local search and evaluation pattern is much easier to adopt than the complete training recipe.

Implementability score: **0.62**

Core sources: [Introducing DR Tulu 2](https://huggingface.co/blog/allenai/dr-tulu2), [allenai/dr-tulu2](https://github.com/allenai/dr-tulu2)

## Strategic conclusion

The durable stack has three separate planes: evidence says what was observed, state says what currently holds, and policy says what may happen. Sovereignty means owning all three planes and the tests that connect them.

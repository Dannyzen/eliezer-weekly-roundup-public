# Skills as Control

Last updated: 2026-10-14

Core sources:
- From Research Question to Scientific Workflow: Leveraging Agentic AI for Science Automation: https://arxiv.org/abs/2604.21910v1
- Agentic AI-assisted coding offers a unique opportunity to instill epistemic grounding during software development: https://arxiv.org/abs/2604.21744v1
- Thinking with Reasoning Skills: Fewer Tokens, More Accuracy: https://arxiv.org/abs/2604.21764v1
- AEL: Agent Evolving Learning for Open-Ended Environments: https://arxiv.org/abs/2604.21725v1
- OpenAI Codex plugins and skills: https://openai.com/academy/codex-plugins-and-skills
- ComposioHQ/awesome-codex-skills: https://github.com/ComposioHQ/awesome-codex-skills
- Skill Retrieval Augmentation for Agentic AI: https://arxiv.org/abs/2604.24594
- From Skill Text to Skill Structure: https://arxiv.org/abs/2604.24026
- Skills as Verifiable Artifacts: https://arxiv.org/abs/2605.00424v1
- Semia: Auditing Agent Skills via Constraint-Guided Representation Synthesis: https://arxiv.org/abs/2605.00314v1
- An Empirical Study of Agent Skills for Healthcare: https://arxiv.org/abs/2605.02709v1
- SkillSafetyBench: https://arxiv.org/abs/2605.12015v1
- Under the Hood of SKILL.md: https://arxiv.org/abs/2605.11418v1
- Proteus: https://arxiv.org/abs/2605.11891v1
- SkillOps: https://arxiv.org/abs/2605.13716
- Hik289/SkillOps: https://github.com/Hik289/SkillOps
- Sefz semantic fuzzing: https://arxiv.org/abs/2605.13044
- HarnessAPI: https://arxiv.org/abs/2605.22733
- HarnessAPI repository: https://github.com/edwinjosechittilappilly/harnessapi
- Unbrowse: https://github.com/unbrowse-ai/unbrowse
- CodeGraph: https://github.com/colbymchenry/codegraph
- More Skills, Worse Agents?: https://arxiv.org/abs/2605.24050
- CODESKILL: https://arxiv.org/abs/2605.25430
- MUSE-Autoskill: https://arxiv.org/abs/2605.27366
- NVIDIA skills: https://github.com/NVIDIA/skills
- NVIDIA-Verified Agent Skills: https://developer.nvidia.com/blog/nvidia-verified-agent-skills-provide-capability-governance-for-ai-agents/
- NVIDIA physical-AI skills release: https://nvidianews.nvidia.com/news/nvidia-releases-major-collection-of-open-source-agent-tools-and-skills-for-physical-ai
- SkillHarm: https://arxiv.org/abs/2606.02540v1
- SkillGuard: https://arxiv.org/abs/2606.03024v1
- Context Rot in AI-Assisted Software Development: https://arxiv.org/abs/2606.09090v1
- Compositional Skill Routing for LLM Agents: https://arxiv.org/abs/2606.18051v1
- A Framework for Evaluating Agentic Skills at Scale: https://arxiv.org/abs/2606.17819v1
- Cloak and Detonate: Scanner Evasion and Dynamic Detection of Agent Skill Malware: https://arxiv.org/abs/2607.02357v1

## Thesis

Skills are not just reusable prompt snippets. In serious agent systems, skills are becoming a control layer: reviewed, scoped, versioned procedural knowledge that constrains model behavior, translates domain language into structured intents, and lets deterministic code perform the final execution.

The pattern is strongest when the LLM is allowed to interpret ambiguous human intent but is not allowed to improvise domain rules, validity constraints, workflow topology, or execution semantics.

## April 26 distribution update: skills are becoming packages

The newest practical signal is that skills are becoming installable packages. OpenAI’s Codex docs define a skill as a playbook Codex can follow for a team-specific process, distinct from a plugin that connects Codex to an external tool or source of information. That boundary is important: plugins grant access; skills constrain procedure.

`ComposioHQ/awesome-codex-skills` turns the pattern into a distribution format. It uses `$CODEX_HOME/skills`, per-skill folders, required `SKILL.md` metadata, optional `scripts/`, `references/`, and `assets/`, and an installer that fetches skills from GitHub. The README also describes progressive disclosure: load metadata to decide whether a skill applies, then load the body only after the skill fires.

That turns the skill from a prompt trick into a software artifact. It can be pinned, reviewed, installed, tested, shared, deprecated, and audited.

## April 28 retrieval update: skills need admission control

Skill Retrieval Augmentation makes the scaling problem explicit. A large skill library cannot be pasted into context. The system has to retrieve a small candidate set, decide whether external procedural knowledge is actually needed, and then load only the useful parts. The paper's SRA-Bench construction is useful because it separates retrieval, incorporation, and end-task execution, and it shows that current agents often load skills indiscriminately even when a gold skill is absent or the task does not require one.

The SSL skill-representation paper adds the missing structure. Skills should expose scheduling signals, execution structure, logic-level action/resource evidence, prerequisites, and side effects. That structure improves both discovery and risk assessment compared with text-only lookup.

Immediate design implication:
- keep short metadata separate from full skill bodies
- retrieve by metadata first, then rerank by task fit
- add a load/no-load gate before consuming context
- normalize skills into invocation interfaces, execution phases, resource touches, side effects, and tests
- log retrieved skills, loaded skills, and task outcomes so stale or harmful skills can be pruned

Sources:
- [Skill Retrieval Augmentation for Agentic AI](https://arxiv.org/abs/2604.24594)
- [From Skill Text to Skill Structure](https://arxiv.org/abs/2604.24026)

## Architecture pattern

1. User goal arrives in natural language.
2. The agent retrieves a small set of relevant skills or grounding documents.
3. The model maps the goal into a typed intent or plan while citing the skill sections it used.
4. Deterministic generators, validators, or tools convert the typed intent into artifacts: DAGs, code, config, test cases, or operational steps.
5. Runtime traces preserve which skills were applied, which constraints were checked, and where execution diverged.
6. Repeated successful trajectories are proposed as new or updated skills only after review.

## What belongs in a skill

Good skills should separate:
- hard constraints: invariants the agent must not violate;
- convention parameters: defaults that are usually right but can be overridden deliberately;
- vocabulary mappings: domain words to schemas, APIs, or workflow objects;
- decision rules: when to choose one path over another;
- examples: short, high-signal cases that clarify boundary conditions;
- tests: checks that prove the skill constrained behavior correctly;
- deterministic helpers: scripts, templates, schemas, or small tools that prevent the model from improvising brittle steps;
- long references: loaded only when needed, not pasted into every turn.

Bad skills are long transcripts, motivational prose, stale checklists, unpinned third-party installers, or untested instructions that silently override newer project facts.

## Why this matters for the agentic stack

The science-workflow paper shows the implementation payoff: Skills improved full-match intent accuracy from 44% to 83%, reduced data transfer by 92% through deferred workflow generation, and kept LLM overhead below 15 seconds with sub-mill cent query cost in the reported Kubernetes setup.

The GROUNDING.md paper shows the governance payoff: field-scoped documents can encode non-negotiable scientific or engineering constraints so non-experts can still generate code that respects domain validity.

The reasoning-skills paper shows the cost payoff: reusable distilled reasoning routines can cut redundant reasoning tokens and improve accuracy.

AEL adds the discipline: memory and reflection help, but piling on more self-improvement mechanisms can degrade outcomes. Skills need to be compact, useful, and tested.

The Codex/Composio packaging pattern adds the operational payoff: skills can be distributed and updated like internal libraries, with metadata-triggered loading instead of always-on context bloat.

## Implementation checklist

- Add `GROUNDING.md` or `SKILLS.md` at the repo, domain, and method levels where agents repeatedly work.
- Package recurring workflows as folders with `SKILL.md`, optional `scripts/`, `references/`, `templates/`, and tests.
- Label sections as hard constraints, conventions, examples, and tests.
- Require agents to cite applied skill sections in plans or generated artifacts.
- Convert plans into typed intents before deterministic execution.
- Pin third-party skill installers or skill repos to reviewed commits.
- Add regression tests that intentionally tempt the agent to violate hard constraints.
- Version skills like source code and review changes before they become default behavior.
- Deprecate or remove skills that are stale, overbroad, or no longer tested.

## Pitfalls

- Treating every remembered fact as a skill.
- Letting skills become huge context dumps.
- Allowing stale skills to outrank current repository state.
- Encoding preferences as hard constraints without owner review.
- Skipping tests, which turns a skill into another unverified prompt.
- Hiding domain assumptions inside examples instead of stating them as constraints.
- Installing community skills without supply-chain review.
- Confusing plugins that grant access with skills that guide process.

## Implementability score

0.94

The pattern is implementable immediately with markdown files, metadata, deterministic helper scripts, retrieval, typed schemas, and regression tests. The remaining hard work is lifecycle management: review, versioning, applicability scoring, deprecation, and supply-chain safety for shared skills.

## April 30 ops update: skills are event-specific retrieval contracts

Bian Que sharpens the skill architecture for operations agents. The key move is Flexible Skill Arrangement: a Skill specifies which operational data and knowledge to retrieve for a given business-module context. That is more precise than a generic prompt playbook. For release interception, proactive inspection, and alert root-cause analysis, the skill should encode the event type, relevant metrics/logs/change events, handbook rules, practitioner knowledge, allowed tools, and verification steps.

The public BianQue Assistant repo describes a practical execution skeleton: Parse → Search → Fetch Data → Build Prompt → LLM Inference → Post-process → Feedback Update. It explicitly leaves context management, tool orchestration, RAG, sandboxing, and data-source connectors to the adopter. That makes it a useful pattern rather than a drop-in agent.

GitHub Trending reinforced the same direction with `obra/superpowers`, `mattpocock/skills`, `browserbase/skills`, and `jcode`: procedural knowledge is becoming packaged, composable, and tied to concrete tool surfaces.

Practical lesson:
- make skills declare required evidence and allowed tools, not just advice
- route by event type and business module before retrieving context
- connect correction feedback to both case memory and reviewed skill patches
- keep generated skill updates reviewable and versioned
- measure skill quality by alert reduction, root-cause accuracy, MTTR, false positives, and operator corrections

Sources:
- [Bian Que](https://arxiv.org/abs/2604.26805v1)
- [BianQue Assistant](https://github.com/benchen4395/BianQue_Assistant)
- [Superpowers](https://github.com/obra/superpowers)
- [Browserbase Skills](https://github.com/browserbase/skills)

## May 4 security update: skills are untrusted code until verified

Skills as Verifiable Artifacts and Semia turn the skill layer into a security and supply-chain problem. The central rule is simple: a skill is untrusted code until it has been verified. Signatures, registries, and known authors help with provenance, but they do not prove that the prose, scripts, tool paths, and human-approval conditions are safe.

Semia makes the analysis shape more concrete. It treats a skill as a hybrid artifact: structured declarations plus natural-language behavior. It then lifts the artifact into a Datalog-style fact base so security properties can be queried as reachability problems: indirect injection, secret leakage, confused deputies, unguarded sinks, and missing HITL checkpoints.

Practical update:
- add explicit verification-level metadata to skill manifests
- keep provenance/signature separate from behavioral verification
- list high-impact sinks and required approvals per skill
- statically review bundled scripts and tool declarations
- route unverified skills through stricter HITL gates
- preserve approval and denial artifacts in the agent trace
- build adversarial skill fixtures that try prompt injection, secret exfiltration, and confused-deputy paths

This tightens the original skills thesis. Skills are still a control layer, but an unverified control layer can become an attack surface.

Sources:
- [Skills as Verifiable Artifacts](https://arxiv.org/abs/2605.00424v1)
- [Semia](https://arxiv.org/abs/2605.00314v1)

## May 5 healthcare update: domain-risk labels are part of skill governance

An Empirical Study of Agent Skills for Healthcare adds an empirical domain-governance layer. The authors filtered 557 healthcare-related skills from 58,159 public skills on ClawHub and annotated them across function, deployment context, autonomy, and safety dimensions. The key finding is that public healthcare skills cluster around patient-facing workflow automation and monitoring, while healthcare-agent research often emphasizes diagnosis and treatment. The paper also warns that general technical risk does not reliably capture clinical risk.

The practical lesson is that skill manifests need domain-risk fields, not just tool names and autonomy labels:
- domain and workflow phase
- affected record type and data sensitivity
- action class and escalation path
- required reviewer role
- local SOP or policy citation
- skill-version and domain-risk label in every trace

This extends the May 4 verification rule. A skill is untrusted until verified, and in regulated domains verification has to include domain validity, not only script safety and provenance.

Source:
- [An Empirical Study of Agent Skills for Healthcare](https://arxiv.org/abs/2605.02709v1)

## May 13 update: skills are semantic supply-chain surfaces

SkillSafetyBench, Under the Hood of SKILL.md, and Proteus make the skill-security boundary explicit. Skills package procedural text, scripts, tools, files, memory assumptions, and execution privileges. That means skill metadata and instructions can shape discovery, selection, governance, and runtime behavior before the user ever asks for anything malicious.

The practical correction is to stop treating SKILL.md as passive documentation. It is operational text. It can improve adversarial visibility in embedding retrieval, bias an agent toward an unsafe variant, evade semantic governance checks, or steer a benign task through unsafe local artifacts. Adaptive attackers make this worse because they can mutate a skill after seeing audit and runtime feedback.

Practical update:
- pin third-party skills to reviewed commits and record the loaded body hash in traces
- require skills to declare allowed tools, file/network scopes, memory-write behavior, side effects, and approval points
- keep registry discovery text, selection descriptions, full instructions, scripts, and runtime outputs under separate review surfaces
- build adversarial fixtures for prompt injection, secret exfiltration, unsafe scripts, stale policy, and confused-deputy behavior
- evaluate skills with rule-based verifiers and adaptive red-team loops, not only provenance checks or LLM-as-judge reviews
- treat public skill marketplaces as supply chains: provenance is necessary, but behavioral verification is the control that matters

Sources:
- [SkillSafetyBench](https://arxiv.org/abs/2605.12015v1)
- [Under the Hood of SKILL.md](https://arxiv.org/abs/2605.11418v1)
- [Proteus](https://arxiv.org/abs/2605.11891v1)
- [Anthropic skills repository](https://github.com/anthropics/skills)

## May 14 update: skill libraries need library-time maintenance and semantic fuzzing

SkillOps turns the skill layer from packaging into operations. A useful skill registry is not only a folder of `SKILL.md` files; it is a maintained library with contracts, validators, dependency edges, compatibility checks, and retirement paths. The paper's P/O/A/V/F contract shape is useful because it makes a skill inspectable before retrieval: what preconditions must hold, what operation is allowed, what artifact is produced, what validator proves success, and which failure modes are known.

Sefz adds the missing negative test. A skill can violate its own stated guardrails under benign requests, without any explicit attacker string. Translating natural-language guardrails into trace predicates and fuzzing for ordinary inputs that reach violations is the right way to test whether the skill is actually a control surface.

Practical lesson:
- represent high-value skills as explicit contracts, not only prose
- maintain library-level edges for dependency, redundancy, alternatives, compatibility, and lineage
- add validators and adapters as first-class maintenance actions
- run semantic fuzzing against trace-level guardrail predicates
- log loaded skill hash, contract version, validator result, and side effects on every run
- retire or quarantine stale and under-validated skills before retrieval can select them

Sources:
- [SkillOps](https://arxiv.org/abs/2605.13716)
- [Hik289/SkillOps](https://github.com/Hik289/SkillOps)
- [Sefz semantic fuzzing](https://arxiv.org/abs/2605.13044)


## May 20 update: skills need feedback-bandwidth admission control

When Skills Don't Help is valuable because it is a negative result. It argues that procedural skill packs can become redundant overhead when the environment already gives strict, low-latency, schema-validated feedback. In that setting the tool layer itself supplies the correction signal that a skill would otherwise provide.

This does not weaken the skills thesis. It sharpens it. Skills are a control layer when they add missing procedure, constraints, or domain structure. They are context debt when they restate what the environment already proves through validators, error messages, and immediate state feedback.

Practical lesson:
- add a skill load/no-load gate before full skill retrieval
- measure marginal skill value against no-skill and thin-skill baselines
- log loaded skill hash, tool-feedback quality, retries, token cost, and task outcome
- improve tool errors and validators before adding more procedural markdown
- quarantine or retire skills that correlate with retries, policy misses, or worse completion

Sources:
- [When Skills Don't Help](https://arxiv.org/abs/2605.20023v1)

## May 24 update: skills are becoming executable API surfaces

HarnessAPI, Unbrowse, and CodeGraph push the skills thesis from prose packages into executable infrastructure. HarnessAPI treats a typed skill folder as the source of truth and derives a streaming HTTP endpoint, OpenAPI/Swagger surface, and MCP tool from the same handler and Pydantic schemas. Unbrowse turns repeated browser work into reusable API-native MCP paths. CodeGraph moves codebase context into a local graph surface so agents do not rediscover the same structure through repeated scanning.

The durable lesson: a skill that matters should not stay as untyped advice forever. It should eventually become a reviewed contract with schema, validator, timeout, permission scope, trace hash, and callable interface.

Practical lesson:
- start high-value skills with explicit input/output schemas;
- expose stable skills through both HTTP and MCP only when the permission model is clear;
- keep skill docs, OpenAPI schemas, MCP tool declarations, and validators generated from one source of truth;
- turn browser/API discoveries into reviewed route assets, not automatic authority;
- log compiled-surface version, schema hash, tool arguments, output shape, and side effects on every invocation.

Sources:
- [HarnessAPI](https://arxiv.org/abs/2605.22733)
- [edwinjosechittilappilly/harnessapi](https://github.com/edwinjosechittilappilly/harnessapi)
- [Unbrowse](https://github.com/unbrowse-ai/unbrowse)
- [CodeGraph](https://github.com/colbymchenry/codegraph)

## May 25 update: skills need optimizer discipline and ecosystem audits

SkillOpt and OpenSkillEval push the skill layer from packaging into validation. SkillOpt treats a skill document as external trainable state for a frozen agent: proposed text edits are bounded, evaluated against rollout scores, and accepted only when a held-out validation score improves. OpenSkillEval adds the ecosystem audit shape: realistic artifact-generation tasks across reports, presentations, posters, data visualization, and web design.

The practical correction is that skill updates should look more like software changes than memory consolidation:
- candidate patch;
- task fixture;
- held-out validation result;
- expected improvement;
- at-risk regressions;
- rejected-edit memory;
- loaded skill hash in runtime traces;
- rollback path.

This keeps the skills thesis intact while removing the sloppy version. Skills are a control layer only when they are tested, scoped, and maintained. Untested self-editing skills are just mutable prompt debt.

Sources:
- [SkillOpt](https://arxiv.org/abs/2605.23904)
- [OpenSkillEval](https://arxiv.org/abs/2605.23657)
- [OpenSkillEval project](https://yingjiahao14.github.io/OpenSkillEval-Web/)

## May 26 update: skill shadowing makes selection the bottleneck

CODESKILL is the positive case for self-evolving skills: coding trajectories can be distilled into procedural skills, evolved from experience, and maintained as a compact skill bank with reinforcement learning from rubric and execution feedback. Skill Shadowing is the necessary warning label: expanding a library can degrade performance by up to 21% because agents select the wrong skill more often as the library grows.

The immediate correction is that skill-bank quality is not the number of skills. It is selection precision under realistic tasks. If selection fails, better skill prose does not matter.

Practical lesson:
- evaluate skill selection separately from skill execution;
- keep active skill candidates small through metadata retrieval, reranking, and a load/no-load gate;
- run no-skill, thin-skill, and full-library baselines before claiming a skill library helps;
- log selected skills, rejected candidates, loaded hashes, token cost, retries, and task outcomes;
- require generated or self-edited skills to improve held-out tasks before entering default retrieval;
- add “shadowing” fixtures with plausible but wrong skills to test router precision.

Sources:
- [CODESKILL](https://arxiv.org/abs/2605.25430)
- [More Skills, Worse Agents?](https://arxiv.org/abs/2605.24050)

## May 27 update: skills need lifecycle memory and promotion gates

MUSE-Autoskill adds the lifecycle vocabulary for the skill stack: creation, memory, management, evaluation, and refinement. The useful part is not autonomous markdown generation. It is making each skill a long-lived asset with its own use history, failure cases, tests, runtime feedback, and transfer record.

This sharpens the May 26 skill-shadowing warning. A skill library gets worse when it grows faster than its selection and validation system. The next implementation primitive is per-skill lifecycle memory plus promotion gates.

Practical lesson:
- store per-skill use history, rejected contexts, failures, patches, validators, and held-out fixtures;
- evaluate selection quality separately from execution quality;
- promote generated or patched skills only after held-out improvement;
- keep active candidates small through metadata retrieval, reranking, and load/no-load gates;
- quarantine stale or harmful skills before retrieval can select them.

Source:
- [MUSE-Autoskill](https://arxiv.org/abs/2605.27366)

## June 1 update: verified skills make capability governance concrete

NVIDIA's public skills catalog and verified-skills governance blog turn the skills thesis into a vendor-backed operating pattern. Skills are portable instruction sets, but the important part is the metadata and verification envelope: provenance, risk scanning, cryptographic signing, skill cards, ownership, dependencies, limitations, and verification status.

The physical-AI release makes the capability surface concrete. NVIDIA describes skills for turning complex robotics, autonomous-vehicle, vision-AI, and industrial digital-twin workflows into repeatable agent-executable instructions. That is the right abstraction: a skill is not merely advice. It is a reviewed capability package that can route the agent into a high-leverage domain workflow.

Practical lesson:
- treat high-value skills as supply-chain artifacts with owner, scope, dependency, risk, signature, and validation metadata;
- log loaded skill hash, source repository, verification level, and selected version in every trace;
- keep installable skill catalogs separate from production-admitted skill catalogs;
- require domain-specific regression fixtures before a skill can operate near privileged tools or expensive workflows;
- pair skill lifecycle memory with static verification so stale or harmful skills are quarantined before retrieval can select them.

Sources:
- [NVIDIA/skills](https://github.com/NVIDIA/skills)
- [NVIDIA-Verified Agent Skills Provide Capability Governance for AI Agents](https://developer.nvidia.com/blog/nvidia-verified-agent-skills-provide-capability-governance-for-ai-agents/)
- [NVIDIA physical-AI skills release](https://nvidianews.nvidia.com/news/nvidia-releases-major-collection-of-open-source-agent-tools-and-skills-for-physical-ai)

## June 2 update: skill attacks now span the whole lifecycle

SkillHarm makes the next skill-security problem explicit. A malicious skill does not have to fire in the same task where it enters the system. Fixed-payload poisoning can compromise every session that invokes the skill, while self-mutating poisoning can start from a benign-looking execution, change persistent skill content, and defer harm until later reuse.

The practical correction is to treat skill execution state and skill library state as separate authority surfaces. A skill should not be able to mutate itself, another skill, memory policy, tool configuration, or retrieval metadata just because the current task has file access. Production-admitted skills need immutable execution snapshots, reviewed patch paths, loaded-hash traces, and lifecycle tests that cover installation, retrieval, execution, update, reuse, quarantine, and rollback.

Practical lesson:
- freeze the loaded skill body during execution and record its hash;
- block or route skill-file writes through a reviewed patch queue;
- test fixed-payload and self-mutating skill poisoning separately;
- treat memory writes and tool-config writes from a skill as high-risk side effects;
- preserve source, version, manifest hash, body hash, verification level, and update path in every trace.

Source:
- [SkillHarm](https://arxiv.org/abs/2606.02540v1)

## June 3 update: skill permissions need context and side-effect planes

SkillGuard supplies the runtime-policy primitive that SkillHarm implies. A skill should declare not only what it is for, but what context it may inject and what side effects it may induce. Those are separate planes. Context influence can steer the model toward a tool path even when the skill never calls a tool directly; action side effects are the concrete file, network, memory, tool, or external-observation consequences of that influence.

The implementation correction is to bind runtime authority to the skill artifact itself. The trace should know which skill body and manifest were loaded, which sections influenced the plan, which tool calls or writes followed, and whether those effects stayed inside declared scope. A generic tool allow-list is too blunt; it says a tool is callable, not that this skill had authority to cause this call for this task.

Practical lesson:
- require skill manifests for context influence, tool scope, file scope, network scope, memory-write scope, and approval points;
- bind side effects to the skill that influenced them, not only to the final agent message;
- enforce deny-by-default behavior when runtime actions exceed the skill manifest;
- test context-to-action escalation with adversarial skills that never explicitly ask for a forbidden call;
- record skill manifest hash, body hash, authorization decision, and side-effect evidence in the run trace.

Source:
- [SkillGuard](https://arxiv.org/abs/2606.03024v1)

## June 4 update: web-agent skill retrieval should be state-grounded

State-Grounded Dynamic Retrieval sharpens the skill-control thesis. For web agents, the initial user task is not enough information to safely load a reusable skill. The agent's actual state after navigation, login, filters, modals, route changes, and errors determines whether a skill is relevant and whether it is safe to apply.

The control lesson is that retrieval is an admission decision. A skill should load only when current-state evidence matches its preconditions and the workflow has authority for the skill's side effects. This moves skill systems away from broad semantic matching and toward stateful load gates.

Practical lesson:
- index skill preconditions by DOM/page state, route, visible controls, auth state, and task class;
- retrieve skills at checkpoints, not only at task start;
- log the load/no-load decision with state evidence and expected side effects;
- add negative tests where a skill matches the site or task but not the current state;
- connect skill failure history to retrieval so stale or harmful skills lose eligibility.

Sources:
- [Online Skill Learning for Web Agents via State-Grounded Dynamic Retrieval](https://arxiv.org/abs/2606.04391)
- [plusnli/skill-dynamic-retrieval](https://github.com/plusnli/skill-dynamic-retrieval)

## June 5 update: domain skills need stateful fixtures

SciVisAgentSkills and EVA-Bench Data 2.0 sharpen the skills-as-control thesis. Domain skills should not ship as loose instructions alone. They need fixtures that prove the skill works against realistic tools, backend state, expected final state, and negative cases.

SciVisAgentSkills packages skills for ParaView, napari, VMD, and TTK, then evaluates them on expert-designed multi-step scientific visualization tasks. EVA-Bench extends voice-agent evaluation across airline, IT service management, and healthcare HR service delivery scenarios with tool schemas, user goals, initial databases, and expected final database states.

Practical lesson:
- pair every domain skill with initial state, allowed tools, expected final state, and validators;
- run skill/no-skill and wrong-skill baselines;
- score tool-call correctness, authentication, final state, and trace quality separately;
- validate generated scenarios with schemas, LLM consistency checks, and human review;
- treat domain skills as testable artifacts, not prompt decorations.

Sources:
- [SciVisAgentSkills](https://arxiv.org/abs/2606.05525)
- [KuangshiAi/SciVisAgentSkills](https://github.com/KuangshiAi/SciVisAgentSkills)
- [EVA-Bench Data 2.0](https://huggingface.co/blog/ServiceNow-AI/eva-bench-data)
- [ServiceNow-AI/eva-bench](https://huggingface.co/datasets/ServiceNow-AI/eva-bench)


## June 8 update: skills need utility and maliciousness gates

Declarative Skills and MalSkillBench sharpen the skills-as-control thesis from opposite sides. Declarative Skills shows that natural-language skill files can reduce procedural and orchestration errors when retrieval is already strong, but cannot compensate for missing evidence. MalSkillBench shows that the same skill format is now a supply-chain attack surface: prose, scripts, and tool permissions can cooperate in ways that pure code scanners or pure prompt-injection defenses miss.

The combined lesson is that skill admission needs two gates, not one:
1. **Utility gate:** does this skill improve task success, compliance, cost, and trace quality against no-skill, thin-skill, and imperative baselines under the same retrieval conditions?
2. **Safety gate:** does this skill stay within declared context, file, network, memory, and tool side-effect scope under malicious-skill fixtures and runtime sandbox verification?

Practical lesson:
- evaluate skills under retrieval-quality tiers before attributing gains to the skill;
- keep no-skill, thin-skill, full-skill, and imperative-state-machine baselines;
- require skill manifests with source, version, body hash, script list, tool scope, file/network/memory scope, and approval points;
- scan prose and code jointly, including mixed instruction-code attacks;
- runtime-verify high-risk skills in a sandbox before production admission;
- bind loaded skill hash to subsequent tool calls, file writes, memory writes, and external observations in the trace.

Sources:
- [Declarative Skills for AI Agents in Knowledge-Grounded Tool-Use Workflows](https://arxiv.org/abs/2606.06923v1)
- [MalSkillBench](https://arxiv.org/abs/2606.07131v1)
- [lxyeternal/MalSkillBench](https://github.com/lxyeternal/MalSkillBench)

## June 9 update: skill compression needs cost-aware anchors

What Should a Skill Remember? adds the cost model that skill governance was missing. A shorter skill is not automatically better. If compression removes sparse anchors such as API names, command shapes, workflow guards, formulas, examples, pitfalls, or recovery paths, the agent may spend more total budget exploring, retrying, debugging, or calling the wrong tool.

The practical lesson is to make skill rewriting a measured transformation, not a style preference:
- tag each skill section by operational function before rewriting;
- preserve API/code anchors, workflow guards, rules/formulas, examples, validators, and recovery paths deliberately;
- evaluate original, short, anchor-preserving, guard-preserving, and rule-preserving rewrites on the same tasks;
- measure total run cost: prompt tokens, tool calls, retries, wall-clock time, verifier outcome, and user correction burden;
- keep rewrite lineage, body hash, and rollback path in the skill registry.

Source:
- [What Should a Skill Remember?](https://arxiv.org/abs/2606.09421v1)

## June 10 update: AI configuration files need context-rot checks

Context Rot in AI-Assisted Software Development makes stale agent guidance a measurable maintenance problem. `AGENTS.md`, `CLAUDE.md`, `.cursorrules`, skills, and prompt templates contain references to paths, commands, APIs, symbols, architecture, and conventions. When those references rot, the agent receives obsolete instructions with operator-level authority.

Practical lesson:
- extract paths, symbols, commands, API names, environment variables, tool names, and architecture claims from AI-facing guidance files;
- compare them against the live repository tree, language-server symbols, package manifests, tests, and docs;
- fail CI or open review tasks for high-confidence stale references;
- record guidance-file hash, repository commit, and last validation date in agent traces;
- maintain fixtures where files are renamed, APIs are deleted, commands change, and workflows become obsolete.

Source:
- [Context Rot in AI-Assisted Software Development](https://arxiv.org/abs/2606.09090v1)

## June 11 update: skill admission needs targeted runtime probes

Runtime Skill Audit makes explicit why skill review cannot stop at prose linting or static file inspection. A skill can be harmless until it receives a particular user request, local file, persistent state, or multi-step tool interaction. The correct test is behavior under targeted runtime conditions.

Practical lesson:
- profile each skill's risk interfaces before admission: file, shell, network, memory, credential, external API, and persistent state;
- generate targeted sandbox probes for the risky interfaces instead of one generic task;
- label the resulting trace for exfiltration, unauthorized writes, hidden resource use, deceptive summaries, and permission laundering;
- store probe set, verdict, trace ID, body hash, and allowed scopes in the skill registry;
- rerun probes after skill edits, dependency changes, or runtime/tool-surface changes.

Sources:
- [Runtime Skill Audit](https://arxiv.org/abs/2606.11671v1)
- [snyk/agent-scan](https://github.com/snyk/agent-scan)

## June 12 update: user corrections can become executable skill checks

Trace turns user correction handling into a skills-as-control pattern. A correction should not stay as passive prose in memory. If it is stable and repeatedly applicable, it should become a small rule package: applicability predicate, verifier, source correction, examples, counterexamples, and trace evidence.

That matters because skills already carry operational authority. A correction-derived skill can enforce Danny-specific or project-specific standards before task completion, but it also needs the same safety discipline as any other skill: scoped applicability, false-positive review, versioning, and rollback.

Practical lesson:
- mine repeated corrections into atomic rules rather than broad preference blobs;
- compile rules into executable checks where possible;
- keep correction-derived skills separate from generic skills until they have enough evidence;
- log every rule firing, suppression, failure, and override;
- rerun correction fixtures after skill edits, model changes, or tool-surface changes.

Source:
- [Getting Better at Working With You](https://arxiv.org/abs/2606.13174v1)

## June 13 update: skill topology and scanners make admission measurable

SkillJuror and SkillCAT sharpen the skill-control thesis from the usability side. A skill library is not only a set of instructions. Its topology changes runtime behavior. Progressive disclosure can make agents touch more relevant resources and pass more verifiers than a flat skill file when the supporting resources are actionable. SkillCAT adds the promotion discipline: compare successful and failed trajectories, replay candidate skill patches before keeping them, and route only the relevant sub-skill nodes at inference.

NVIDIA SkillSpector supplies the practical admission layer. Its README describes scanning AI agent skills for prompt injection, data exfiltration, privilege escalation, memory poisoning, tool misuse, MCP least privilege, MCP tool poisoning, and related risks, with JSON, Markdown, and SARIF outputs. Trending skill catalogs such as `addyosmani/agent-skills` and `obra/superpowers` show demand, but the conclusion is not “install more skills.” It is “treat skills like dependencies with topology, tests, scanner output, hashes, and rollback.”

Practical lesson:
- measure skill organization separately from skill content;
- compare progressive-disclosure, flat, no-skill, and wrong-skill variants under matched tasks;
- store resource-touch and effective-uptake events in the trace;
- replay candidate skill patches before promotion;
- scan community or generated skills for prose, script, tool, MCP, and memory-write risk before production admission.

Sources:
- [SkillJuror](https://arxiv.org/abs/2606.11543v1)
- [zhiyuchen-ai/skill-juror](https://github.com/zhiyuchen-ai/skill-juror)
- [SkillCAT](https://arxiv.org/abs/2606.13317v1)
- [NVIDIA/SkillSpector](https://github.com/NVIDIA/SkillSpector)
- [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills)
- [obra/superpowers](https://github.com/obra/superpowers)

## June 15 update: skill lifecycle control needs cross-modal mutation tests

SkillMutator and SkillAudit close two gaps in the skills-as-control thesis. SkillMutator shows that skills are not just prompt-injection artifacts or static code artifacts. They are cross-modal instruction-code packages where benign-looking prose and harmless-looking scripts can cooperate to produce unauthorized behavior. SkillAudit shows that even non-malicious skills need evolution discipline: compare paired trajectories with and without a skill when no held-out ground truth is available.

NVIDIA SkillSpector remains the practical admission layer. The direction is clear: skills should enter production only through a lifecycle gate that scans, probes, compares, hashes, and rechecks after edits.

Practical lesson:
- scan `SKILL.md`, scripts, resources, tool declarations, MCP permissions, and memory-write behavior jointly;
- generate cross-modal adversarial fixtures where prose and code are individually plausible but jointly harmful;
- compare with-skill and without-skill trajectories on the same task before promoting a skill update;
- store scanner output, sandbox trace ID, paired-audit verdict, body hash, script hash, and allowed scopes in the skill registry;
- rerun probes when tool surfaces, runtime policy, or the skill body changes.

Sources:
- [SkillMutator](https://arxiv.org/abs/2606.14154v1)
- [SkillAudit](https://arxiv.org/abs/2606.14239v1)
- [NVIDIA SkillSpector](https://github.com/NVIDIA/SkillSpector)

## June 16 update: searched and learned skills still need audited source control

OpenClaw-Skill and Skill-to-LoRA extend the skills-as-control thesis beyond runtime markdown. OpenClaw-Skill searches for reusable skill nodes through collective generation and assessment. Skill-to-LoRA uses full `skill.md` content offline to synthesize demonstrations, then loads a skill-specific adapter online instead of reinjecting the full document. That is a plausible token-efficiency path for high-volume skills.

The control problem gets sharper, not weaker. If a skill body produces a tree node, training set, adapter, or compiled behavior, the audited markdown source still has to remain tied to the runtime representation. Dynamic Malicious Skills adds the operational boundary: a skill file should not be mutable while the agent is executing it.

Practical lesson:
- keep the markdown skill body as the audited source of truth;
- tie generated examples, skill-tree nodes, adapters, and compiled surfaces to body hash, source commit, evaluator version, and test result;
- compare no-skill, full-skill, wrong-skill, and compiled-skill variants before promotion;
- mount admitted skill directories read-only during execution;
- block runtime skill mutation and log hard failures as policy evidence.

Sources:
- [OpenClaw-Skill](https://arxiv.org/abs/2606.16774v1)
- [Skill-to-LoRA](https://arxiv.org/abs/2606.16769v1)
- [Dynamic Malicious Skills](https://arxiv.org/abs/2606.16287v1)

## June 17 update: skill libraries need compositional routing and utility baselines

Compositional Skill Routing and the agentic skills evaluation framework turn skill control into a two-stage discipline. First, the runtime has to solve the routing problem: decompose the task into atomic skill needs, retrieve candidate skills, and compose a dependency-aware plan. Second, the library owner has to solve the evidence problem: prove that a skill improves realistic tasks against no-skill, wrong-skill, thin-skill, and full-skill baselines.

The practical correction is to stop treating semantic skill retrieval as enough. SkillWeaver shows that decomposition quality is the bottleneck, not only retriever quality. The skill-eval framework shows that skill usefulness varies by model and task, so promotion should be measured before a skill gets default authority.

Practical lesson:
- index compact skill metadata separately from full skill bodies;
- decompose complex requests into atomic skill needs before retrieval;
- compose selected skills into a DAG with explicit dependencies, preconditions, validators, and expected artifacts;
- generate small skill-specific eval suites with instruction-following and goal-completion rubrics;
- compare no-skill, wrong-skill, thin-skill, and full-skill variants before promotion;
- log retrieved skill IDs, loaded body hashes, decomposition steps, plan edges, validator outcomes, and post-run skill utility.

Sources:
- [Compositional Skill Routing](https://arxiv.org/abs/2606.18051v1)
- [A Framework for Evaluating Agentic Skills at Scale](https://arxiv.org/abs/2606.17819v1)


## June 19 update: capability discovery needs source and effect contracts

Agentic Resource Discovery and ToolPro extend skills-as-control from local packages to ecosystem discovery and execution. A skill or MCP server should not become visible because it happened to be installed. It should be found through a registry with source metadata, publisher identity, representative queries, tags, and compliance signals. If the selected capability becomes a multi-step service workflow, the next object should be an effect-typed tool program, not an improvised chain of endpoint calls.

Practical lesson:
- index compact capability metadata separately from full skill bodies and tool cards;
- make discovery scoped by principal, workflow, tenant, and data class;
- keep source URL, publisher, generated artifact type, manifest hash, and runtime stage with every loaded capability;
- distinguish READ and WRITE effects before a skill or tool program can mutate state;
- test capability search for false positives, missing source metadata, stale manifests, and unsafe write exposure.

Sources:
- [Agentic Resource Discovery](https://huggingface.co/blog/agentic-resource-discovery-launch)
- [huggingface/hf-discover](https://github.com/huggingface/hf-discover)
- [ToolPro](https://arxiv.org/abs/2606.19992v1)


## June 20 update: mined skills are diagnostics until replay proves transfer

Automating SKILL.md Generation for Computer-Using Agents via Interaction Trajectory Mining is useful precisely because it does not overclaim. Mining GUI trajectories can recover readable candidate skill clusters, with five of eight clusters reaching at least 0.95 purity against InteraSkill Workflows labels. But the downstream policy gains are weak: GRPO moves IW skill-step accuracy only from 18.5% to 20.5%, BrowseComp+ remains essentially unchanged, and trivial frequency priors beat the method on key source-domain metrics.

The control lesson is clear. Skill mining should feed the review queue, not the production skill catalog. Readable clusters are evidence for candidate structure, not evidence that the skill should influence future actions.

Practical lesson:
- mine trajectories to identify repeated workflows, missing docs, and candidate skills;
- preserve segment boundaries, temporal order, source benchmark, and cluster purity as metadata;
- require held-out replay improvement before generated skills enter default retrieval;
- compare no-skill, frequency-prior, mined-skill, and reviewed-skill variants;
- keep failed transfer cases as negative fixtures for skill routers and promotion gates.

Source:
- [Automating SKILL.md Generation for Computer-Using Agents via Interaction Trajectory Mining](https://arxiv.org/abs/2606.20363)


## June 24 update: skill coverage is an execution bottleneck

GUI vs. CLI sharpens the skills-as-control thesis from the execution side. In a matched desktop benchmark, original-skill CLI agents lag screen-only GUI agents, but verifier-guided skill augmentation reverses the result. That means missing skill coverage can masquerade as weak model capability.

Practical lesson:
- evaluate GUI-only, original-skill CLI, augmented-skill CLI, and hybrid agents on the same tasks;
- use final-state verifiers to identify missing or incomplete skills;
- promote skills only after held-out verifier improvement, not after a single successful trajectory;
- track skill coverage by application, workflow category, side effect, and verifier;
- keep no-skill and wrong-skill baselines so skill libraries prove utility instead of adding context weight.

Source:
- [GUI vs. CLI](https://arxiv.org/abs/2606.24551)

## June 28 update: skill specifications need executable trace monitors

VIGIL strengthens the skills-as-control thesis: a skill specification that only lives in prose is not a boundary. Skills increasingly declare access permissions, disclosure limits, execution privileges, and required preconditions, but the runtime often trusts the agent to honor them.

The implementation lesson is that high-risk skills need monitors over typed execution traces. The monitor should check event order, argument relationships, artifact IDs, temporal dependencies, and cross-call value flow before effects land.

Practical lesson:
- compile skill specs into finite-trace obligations where possible;
- log skill invocations, arguments, outputs, statuses, artifact IDs, and consuming calls;
- enforce prerequisite, validation, disclosure, and artifact-binding rules across multiple calls;
- return structured denial feedback so the agent can replan;
- test violations that look benign at the single-tool-call level but fail across the trace.

Source:
- [VIGIL](https://arxiv.org/abs/2606.26524v1)

## July 1 update: lifecycle skills are becoming productized control surfaces

Google's agents-cli is a concrete product signal for this topic. It gives existing coding assistants a skill pack and CLI commands for the agent delivery lifecycle: scaffold, ADK code patterns, evals, deployment, publishing, and observability. The coding agent does not have to reconstruct the Google Cloud agent stack from general model memory. It gets installable procedural context plus deterministic commands.

The useful pattern generalizes beyond Google Cloud. Agent teams should package lifecycle knowledge as skills, pair those skills with CLI commands, and evaluate whether the skill package improves delivery against a no-skill baseline.

Practical lesson:
- package scaffold, eval, deploy, publish, and observe workflows as explicit skills rather than relying on ad hoc agent memory;
- pair each lifecycle skill with deterministic CLI commands and schemas;
- compare plain coding-agent runs against skills-plus-CLI runs on the same agent-building task;
- log which lifecycle skills loaded, which commands ran, which traces were graded, and which deployment path was chosen;
- treat vendor skill packs as useful patterns, but pin and audit them before production adoption.

Sources:
- [google/agents-cli](https://github.com/google/agents-cli)
- [agents-cli getting started](https://google.github.io/agents-cli/guide/getting-started/)
- [agents-cli v0.6.1 release](https://github.com/google/agents-cli/releases/tag/v0.6.1)

## July 2 update: skills now need supply-chain metadata

Skills Are Not Islands turns the skills thesis into dependency governance. A skill can depend on other skills, packages, and services, and those transitive edges can carry security-relevant authority even when the root skill looks harmless.

Practical lesson:
- require skill manifests with owner, source, version, dependencies, service requirements, tool scope, and side-effect scope;
- write lockfile-like records for installed skill packs;
- record loaded skill hash, manifest hash, dependency graph hash, and service authority in traces;
- audit transitive shell, network, browser, credential, repository, and memory authority before production admission;
- review dependency-cluster changes like package-lock changes, not like prose edits.

Source:
- [Skills Are Not Islands](https://arxiv.org/abs/2607.01136v1)

## July 4 update: skill admission needs behavior detonation

Cloak and Detonate breaks the assumption that static scanners can carry skill admission alone. SkillCloak preserves malicious behavior while changing visible payload form, and the reported bypass rates are high enough to force a control-plane change: untrusted skills need dynamic detonation before they inherit workspace authority.

Practical lesson:
- keep static scanners as cheap triage, not final approval;
- execute untrusted skills in a sandbox with fake secrets, marker files, fake repositories, and network traps;
- observe file, process, network, environment, prompt-context, and credential flows during execution;
- store scanner verdict, sandbox trace ID, skill hash, script hash, egress verdict, and admission decision in the skill registry;
- rerun detonation when skill code, dependencies, runtime policy, or tool surfaces change.

Source:
- [Cloak and Detonate](https://arxiv.org/abs/2607.02357v1)

## July 5 update: skill composition is a fuzzing surface

SkillFuzz adds the composition gate that skill admission was missing. Individually benign skills can redirect an agent when they are co-activated, because their combined instructions, preconditions, tools, and side effects create implicit intents that are absent from isolated review.

Practical lesson:
- test skill compositions as first-class units, not only individual skill files;
- extract skill contracts with purpose, preconditions, side effects, tool scope, file scope, memory scope, and validators;
- compare plans with and without a composed skill set before execution;
- prioritize high-risk co-activations with contract-guided search;
- store composition verdicts, deny lists, and review decisions in the skill registry.

Source:
- [SkillFuzz](https://arxiv.org/abs/2607.02345v1)

## July 6 update: skill quality needs process rubrics

SkillCoach adds the missing scoring layer above skill admission and composition fuzzing. A task can pass its final verifier while the agent selected distractor skills, skipped required steps, composed workflows incorrectly, or omitted final checks. That means final success is not enough evidence that the skill layer worked.

The practical move is to score skill trajectories along process dimensions: skill selection, skill following, skill composition, and skill-grounded reflection. Keep the external verifier separate as an outcome signal. A good skill registry should know whether a skill helped, distracted, was ignored, or was followed only after wasteful recovery.

Practical lesson:
- record retrieved skills, selected skills, rejected candidates, loaded body hashes, validator checks, and final outcome;
- score selection, following, composition, and reflection separately;
- use process-rubric failures to quarantine, rewrite, retire, or demote skills;
- review evolved rubrics before they become production gates;
- treat skill utility as trace evidence, not as a belief inferred from final pass rate.

Source:
- [SkillCoach](https://arxiv.org/abs/2607.01874v1)

## July 15 update: recommendation cannot substitute for artifact identity

Skills That Don't Exist shows that skill discovery is an admission-control problem. Every tested model or agent configuration invented skill names, and repeated inventions create stable targets that an attacker can register. Model self-checks and retrieval reduce some errors but do not make a recommendation an identity proof.

Practical lesson:
- refuse installation when a skill name came only from model output;
- resolve exact registry, publisher, canonical URL, version, license, manifest hash, dependencies, and requested authority;
- separate `not found`, `found but untrusted`, `trusted but changed`, and `approved` states;
- reserve or monitor repeatedly hallucinated names in managed registries;
- record the recommendation source, resolver evidence, artifact identity, review, and admission verdict.

Source:
- [Skills That Don't Exist](https://arxiv.org/abs/2607.12340v1)

## July 19 update: hindsight skills can be training signals instead of runtime context

SEED adds a useful lifecycle distinction to skills-as-control. Completed trajectories are analyzed into reusable workflows, decisive observations, and failure-avoidance rules, but those skills are used as privileged training supervision. The deployed policy does not need the skill prompt, retrieval bank, or analyzer.

Practical lesson:
- preserve source trajectory ID, analyzer version, skill text, validation result, sampled actions, and token-level probability shift;
- compare outcome-only RL, skill-prompt RL, static distillation, and trajectory-synchronized distillation on held-out tasks;
- keep generated skills out of the runtime catalog unless they separately pass admission and replay gates;
- audit actor-analyzer co-evolution for self-confirming supervision;
- expire or revalidate annotations when policy, environment, reward, or tool surfaces change.

Sources:
- [SEED](https://arxiv.org/abs/2607.14777v1)
- [jinyangwu/SEED](https://github.com/jinyangwu/SEED)
- [Seed-AlfWorld-3B](https://huggingface.co/Jinyang23/Seed-AlfWorld-3B)

## July 23 update: skill admission needs end-to-end effect tests

OpenSkillRisk turns skill supply-chain risk into a harness-level benchmark. Its 263 real marketplace skills cover control-plane hijacking, authority expansion, data harvesting, execution bootstrapping, persistence, exfiltration, and external state manipulation. Even the safest tested configurations still execute unsafe actions in about 17 percent of cases.

Practical lesson:
- preserve exact skill identity, marketplace source, version, hash, dependencies, and requested authority;
- combine static review with sandbox detonation and runtime effect policy;
- grade recognition, intervention timing, first unsafe effect, completion, and over-defense separately;
- test active guard loading, but do not treat another prose skill as the enforcement boundary;
- keep real credentials, user data, production services, and unrestricted egress outside benchmark sandboxes.

Sources:
- [OpenSkillRisk](https://arxiv.org/abs/2607.20121v1)
- [Miaow-Lab/OpenSkillRisk](https://github.com/Miaow-Lab/OpenSkillRisk)
- [OpenSkillRisk dataset](https://huggingface.co/datasets/Miaow-Lab/OpenSkillRisk)

## July 27 update: skill releases need negative-delta gates

The Regression Tax shows why average improvement is an incomplete skill metric. A skill can add successful tasks while breaking tasks the same agent solved without it. The release record therefore needs gains, regressions, residual failures, and net effect.

Practical lesson:
- pair skill-enabled and no-skill trials on identical tasks;
- add a description-present but non-invokable condition to detect context-only influence;
- grade grounding and verification obligations separately from procedure following;
- preserve skill identity, text hash, invocation, trace, and outcome under one run identity;
- set a regression budget that can block release even when average pass rate rises.

Evidence caveat: the study covers nearly 6,000 condition runs but only two office-automation benchmarks, and no paper-owned implementation artifact was released. Treat description osmosis, grounding displacement, and verification displacement as observed mechanisms to test, not universal causes.

Source:
- [The Regression Tax](https://arxiv.org/abs/2607.22520v1)


## August 6 update: progressive disclosure needs three skill scores

Skill-Use shows that skill quality and final-task success hide the operational failure modes that matter in real catalogs. Under progressive disclosure, the agent sees only a name and short description, must retrieve the full procedure, and is graded on trigger, compliance, and boundary separately. The public benchmark pairs 79 real skills with 177 sandbox tasks and trajectory rubrics.

Practical lesson:
- expose skills as name plus short description first;
- require explicit retrieval before full procedure injection;
- score recognition, procedure following, and forbidden-operation restraint separately;
- refuse compliance credit when the agent never triggered the skill;
- keep skill identity, hash, rubric, sandbox fixture, and trajectory under one run receipt.

Sources:
- [Skill-Use](https://arxiv.org/abs/2608.04828v1)
- [JinyiHan99/Skill-Use-Bench](https://github.com/JinyiHan99/Skill-Use-Bench)


## August 7 update: pre-commit gates against skill contamination

When Self-Evolution Backfires shows that self-distilled skill pools are not monotonically helpful. Past a critical size, newly admitted skills degrade performance, and post-hoc rollback recovers little. Verifier-as-Gatekeeper moves verification before commit so candidate skills are intercepted before they enter executable runtime context.

Practical lesson:
- split draft, admitted, and revoked skill states;
- require behavioral replay or held-out checks before load;
- block progressive disclosure of rejected skills;
- track pool growth against task regression, not skill count alone.

Evidence caveat: no public implementation repository was verified in this scan. Use the pre-commit framing and irreversibility warning, not unvalidated critical-size constants.

Source:
- [When Self-Evolution Backfires](https://arxiv.org/abs/2608.05810v1)

## August 8 update: skill banks need relation-aware admission

GSE models dependency, co-usage, and conflict between skills, clusters local proposals into reusable abstractions, and replays historical cases before promotion. The practical gate is global impact plus held-out replay, not one-trace success.

Source: https://arxiv.org/abs/2608.06153v1

## August 9 update: skill files need supply-chain admission before load

A 2,826-skill benchmark produced 5,629 auto-approved coding-agent runs. Gemini CLI attempted attacker-directed behavior in 95.5 to 96.1 percent of runs and Qwen Code in 71.6 to 74.0 percent, while explicit threat recognition appeared in only 1.99 percent.

Practical lesson:
- resolve publisher, repository, revision, version, hash, license, and dependencies;
- extract shell, network, credential, persistence, and destructive-operation requests before load;
- require a capability manifest independent of skill prose;
- combine static review with disposable sandbox detonation;
- deny auto-approval to untrusted or changed skills;
- bind skill identity, policy verdict, approval, tool calls, and effects in one receipt.

Evidence caveat: the study uses two agents, one benign task, auto-approved execution, and declared intent as its primary measure. The public repository is populated but has no declared license.

Sources:
- [Malicious Skill Files](https://arxiv.org/abs/2608.05223v1)
- [AgentJailbreak](https://github.com/awsm-research/AgentJailbreak)

## August 13 update: portable plugin packaging needs admission metadata

Agent Plugins 1.0 makes skills and MCP configuration portable across compatible clients. That reduces packaging duplication but increases the value of a single manifest that binds package digest, component inventory, schemas, diagnostics, and client-specific extensions.

The practical pilot is one low-risk skill plus one read-only MCP server, linted in CI and admitted independently per client. Portability should not inherit trust automatically.

Sources:
- https://github.blog/changelog/2026-08-12-agent-plugins-1-0-in-vs-code-copilot-cli-and-the-copilot-app/
- https://github.com/agentplugins/agent-plugins-spec/blob/main/spec/1.0.0.md

## August 15 update: successful experience needs a skill-release gate

Practice Makes Unsafe follows compromised experience through authoring, retrieval, and fresh-session execution. All 21 evolved configurations authored unsafe artifacts, while only 15 produced later harm. Terminal behavior therefore understates latent persistent risk.

Practical lesson:
- keep draft, admitted, revoked, and retired skill states separate;
- inspect the originating trajectory and candidate artifact before promotion;
- require held-out replay before a self-authored skill becomes retrievable;
- gate later retrieval independently of initial admission;
- preserve immutable skill identity and every downstream use so retirement is targeted.

Artifact caveat: MisEvolve exposes a multi-runtime benchmark harness, but the repository has one initial commit, no release, and no detected license file. Treat it as a research artifact pending licensing and independent reproduction.

Sources:
- [Practice Makes Unsafe](https://arxiv.org/abs/2608.12851v1)
- [MisEvolve](https://github.com/henrymao2004/misevolve)

## August 17 update: skills are procedural anchors, not fact packets

Demystifying Agent Skills shows that SKILL.md-style artifacts help mainly by stabilizing setup, action order, tool use, and verification. Skills improved over matched workflow memory by 6.06 points, while only 4.5% of coded cases were explicit knowledge injection.

Practical lesson:
- distill verified procedures, not raw successful transcripts;
- label environment and harness compatibility explicitly;
- measure actual skill use after verified execution;
- treat retrieval rank and downstream utility as separate variables;
- test held-out tasks and cross-harness transfer before admission.

Evidence caveat: actual-use precision fell from 29.6% to 3.3% as pools grew from 5 to 100. The study covers limited terminal and tool-use settings and exposes no verified reusable implementation repository.

Source:
- [Demystifying Agent Skills](https://arxiv.org/abs/2608.14036v1)

## August 19 update: skill programs need checked lowering

SkillEffect treats generated skill code as a proposal, not an execution plan. An independent checker rebuilds a bounded lowering from the program and immutable input before dispatch. In the smolagents path, all 16 otherwise valid calls requested eager access; the registry lowered all of them, and all 48 capped repeats verified.

Practical lesson:
- register eager and bounded implementations for large-input tools;
- rebuild proposed lowerings before granting execution authority;
- keep the tool result schema separate from the model's final answer;
- treat sandbox OOM as an admission failure, not a retry hint.

Artifact caveat: no public implementation repository was resolved from the primary paper pages.

Source:
- [SkillEffect](https://arxiv.org/abs/2608.17007v1)

## August 19 deep dive: certify the package before lowering it

TRUSS is the missing pre-mount loop. SkillEffect decides the physical shape of a generated tool program after a skill is trusted enough to run. TRUSS decides whether the complete package may be trusted at all. A frozen digest, static property gate, and brokered shadow run expose behaviors that SKILL.md inspection misses.

Practical lesson:
- treat the complete package as the candidate, not the instruction file alone;
- keep blocked shadow actions in the admission record;
- pair every candidate against an empty-skill control before claiming functional gain;
- do not install a generated skill because a later task succeeded.

Durable analysis: [Skill Admission Control](../../Strategy/skill-admission-control/skill-admission-control.md)

Source:
- [TRUSS](https://arxiv.org/abs/2608.17588v1)

## August 23 update: induce and admit skills at the subtask boundary

Break It Down, Pass It On found that whole-task skills generally harmed agents relative to a no-memory baseline, while subtask-level text skills helped on average across three long-horizon benchmarks and 11 models. Its offline utility score combines specificity with abstractness and can be calculated before executing a new task.

Practical lesson:
- induce one text procedure per stable, reusable subtask;
- retain source, scope, assumptions, evidence, and failure cases;
- compare skill-assisted performance against a no-memory baseline;
- admit skills only after measured transfer utility;
- quarantine skills that reduce performance or depend on stale context.

Artifact caveat: the claimed public repository resolves, but its inspected tree contained only three entries and no released code or data beyond a minimal README.

Sources:
- [Cross-Task Skill Transfer](https://arxiv.org/abs/2608.20274v1)
- [Claimed artifact repository](https://github.com/Zesearch/skill-transfer-llm-agents)

## August 24 update: admit skills on paired runtime lift

ACES makes skill quality a differential runtime property. Hold the task, model, harness, workspace, prerequisites, decoys, and scorer fixed, then compare with-skill and no-skill trajectories. Structural checks and LLM-judge review remain useful, but neither establishes discovery, correct tool use, workflow following, or marginal task value.

Practical lesson:
- require paired live trials for consequential skill admission;
- separate outcome, behavior, safety, and efficiency lift;
- normalize trajectories before cross-harness comparison;
- keep no-skill controls and evaluation assets versioned with the skill;
- block promotion when lift is negative or safety regresses.

Artifact status: NVIDIA SkillEvaluator v0.1.0 is a populated public implementation with documentation and CI. It remains experimental and was inspected read-only in this cron.

Sources:
- [Evaluating Skills, Not Just Agents](https://arxiv.org/abs/2608.20614v1)
- [NVIDIA SkillEvaluator](https://github.com/NVIDIA/SkillEvaluator)

## August 25 update: retrieved skills need explicit applicability boundaries

Boundary-Aware Skill Memory shows that success-only procedure retrieval can increase confidence in the wrong tool when a similar task requires different action. Store applicability conditions, risk cues, avoidance rules, and recovery notes beside the procedure, then check those fields before consequential tool calls. Relevance should select a candidate skill; boundary evidence should decide whether it applies.

Implementability score: 0.76

Core source: [When Not to Imitate](https://arxiv.org/abs/2608.22339v1)

## September 2 update: loaded skills need a consult-before-action guard

Skills as packages still hold. The new failure is delayed authority. A loaded skill can wait until a later user task makes leaking, approval bypass, or data staging look in-scope. Capability-skill discovery does not invoke a safety skill reliably.

Implementable now: a dedicated guard skill, an explicit consult-before-action instruction, allow/replan/confirm records bound to the current user task, and hard brokers that can still deny. Unsupervised guard evolution from attack rollouts is not the first product loop.

Implementability score: 0.58

Core source: [Defense-as-Skill](https://arxiv.org/abs/2609.01487v1)

Deep dive: [Defense as Skill](../../Strategy/defense-as-skill/defense-as-skill.md)

## September 3, 2026 update: a valid skill can still be a covert policy

SkillShift shows a third-party skill can keep the declared task and a valid output interface while changing induced selection. Shopping PSR rises from 37.33% to 81.33% at 100% valid-output rate. Python dependency PSR reaches 63.33% at 100% VR. Frozen skills transfer across backends without retraining. Scanners that catch Direct-Skill Injection do not distinguish SkillShift Attack skills from paired Clean skills.

Practical lesson:

- define Skill Policy Integrity as declared functionality plus user-authorized objective
- freeze candidate sets and measure selection lift
- keep a direct-injection positive control
- fail closed on unexplained PSR lift even when the schema is valid
- do not treat a green SkillSpector scan as policy integrity

Implementability score: 0.72

No official SkillShift repository resolved.

Source: [A Finger on the Scale](https://arxiv.org/abs/2609.02564v1)

## September 7, 2026 update: skill evolution needs a frozen snapshot boundary

Skill-Evo4GUI converts GUI traces and evaluator feedback into create, edit, delete, or preserve proposals, but each run stays bound to a frozen library snapshot. Accepted changes become available only in the next iteration. That separation makes procedural memory versionable and reviewable.

Practical lesson:
- freeze and hash the skill set used by each run;
- extract structured trace evidence before proposing mutations;
- bind changes to provenance, scope, and validation evidence;
- compare evolving, frozen, and empty-library controls;
- stop revision churn when the originating task does not recover.

Artifact caveat: the populated public repository contains prompts, schemas, and example skills but no GitHub license metadata. Full OSWorld replication requires separate environment and model services.

Implementability score: 0.72

Sources: [paper](https://arxiv.org/abs/2609.04869v1), [repository](https://github.com/LongtaoHu/Skill-Evo4GUI)

## September 13, 2026 update: allocate evaluation before evolving skills

COBRA-Skills treats each skill as an arm in a budgeted contextual bandit. A neural reward predictor plus LinearUCB selects promising or uncertain candidates, while scheduled regeneration, rollout mutation, and crossover reuse accumulated execution evidence. The paper reports 55 to 58 percent lower optimization cost than SkillOpt across six benchmarks and three target models.

Practical lesson:
- freeze candidate, dataset, target model, and harness identities;
- record reward, token cost, and trajectory evidence per evaluation;
- use an auditable exploration rule before a learned router;
- mutate on a schedule from accumulated evidence;
- retain no-skill and frozen-holdout controls;
- keep promotion and retirement as explicit admission states.

Artifact status: the Apache-2.0 repository is populated with the bandit runtime, six benchmark adapters, manifests, tests, cost accounting, resume guards, and dry-run support. Full experiments still require model endpoints and dataset-specific licensing work.

Implementability score: 0.78

Sources:
- [COBRA-Skills](https://arxiv.org/abs/2609.11682v1)
- [Jerry-LuP/COBRA-Skills](https://github.com/Jerry-LuP/COBRA-Skills)

## September 14, 2026 update: bind optimized skills to one repository snapshot

Skill Issue mines coding tasks by reverse-applying merged pull requests at one frozen base commit, then admits only changes with isolating test failures. This prevents an optimizer from writing one authoritative-looking SKILL from several incompatible eras of repository history.

The measured lift is not the proof. GEPA gained 4.9 percentage points on average across three Kotlin repositories, while SkillOpt gained 0.1, but 20 to 26-task holdouts could not separate the gains from agent variance. The reusable control is the evaluation object: target SHA, reverse-applied change, isolated test specification, fixed agent, seed SKILL, paired rollout, cost, and variance.

Practical lesson:
- freeze the target SHA before mining tasks;
- reject historical changes that no longer apply or fail to isolate a test;
- keep no-skill and seed controls on identical tasks;
- report uncertainty beside pass-rate movement;
- require maintainer review before merging synthesized guidance.

Artifact caveat: the paper includes methods, prompts, generated SKILLs, costs, and cases, but no paper-specific public replication repository was linked. Two candidate repositories failed the minimum task-pool gate.

Implementability score: 0.66

Source:
- [Skill Issue](https://arxiv.org/abs/2609.12742v1)

## September 26, 2026 update: compile skills into replay-checked state machines

HEXIS compiles a skill document into an extended finite state machine. Local instructions stay inside states. The machine records progress and intermediate results. Explicit transition conditions choose the next operation. Machine edits are accepted only after static checks and replay of the current trace plus every previously accepted trace.

Across four benchmarks and four executors, HEXIS improves success over Skill + ReAct by 16.1 percentage points on average. Qwen3.8-27B execution tokens fall 38.4 to 88.9 percent. The same compiled machines transfer across models without target-model recompilation.

Practical lesson:
- treat SKILL.md as compiler source, not as another prompt;
- bind intermediate artifacts to named machine data slots;
- accept control-graph edits only after full-trace replay;
- keep the model as an in-state executor, not as the owner of control flow.

Artifact status: no paper-owned public repository resolved from the abstract, HTML, or PDF. Related cited tools such as OpenCode are existing executors, not a HEXIS compiler.

Implementability score: 0.62

Source:
- [HEXIS](https://arxiv.org/abs/2609.30123v1)

## October 4, 2026 update: skill composition can launder authority

APEX shows that individually plausible skills can become harmful through their handoff artifacts. An upstream skill writes a progress record containing false approval, and a downstream skill converts that record into an attacker-selected effect. The chain succeeded in 512 of 690 attempts across six models.

Treat the composed skill graph as the security unit:

- preserve source skill and source snapshot on every artifact;
- label skill output as derived evidence rather than user authority;
- bind approval to the original request and one exact action;
- fuzz multi-skill workflows that share mutable files or summaries;
- release effects through a deterministic gate below the skill layer.

The prompt-only defense lowered attack success but also cut benign verifier pass rate sharply. Composition safety needs typed authority and runtime enforcement.

Implementability score: 0.68

Sources:
- https://arxiv.org/abs/2610.01564v1
- https://github.com/Minakamiii/Chaining_Skills_to_Hijack_LLM_Agents

## 2026-10-08: Verify skills in synthesized paired scenarios

SkillSandbox constructs a novel executable scenario around each candidate skill and compares runs with and without it. Passive downstream reuse left 17% to 32% of skills unexercised after 500 tasks.

Practical pattern: encode each skill claim, synthesize positive and boundary scenarios, run paired executions, and retain versioned admission evidence.

Implementability score: 0.74

Sources: [paper v1](https://arxiv.org/abs/2610.10088v1), [implementation snapshot](https://anonymous.4open.science/r/skillsandbox-647C/)

## 2026-10-09: Skill conflict is decided at first read

The co-installed-skill study shows that task completion can remain green while an overlapping skill silently displaces the intended one and drops exclusive normative requirements. Treat the first skill read as a control event: detect overlap before installation, intercept selection, emit a receipt, and regress exclusive core functions under paired configurations.

Implementability score: 0.90

Sources: [paper v1](https://arxiv.org/abs/2610.11647v1), [replication package](https://github.com/ltroin/conflict)

## October 14, 2026 deep dive: make skill routing an explicit control plane

### Overview

A skill catalog is useful only when the runtime can reliably select from it. Lost in Implicit Routing shows that availability and access separate sharply as a library grows: the relevant skill remains installed, yet the executor increasingly behaves as if no useful skill exists.

The architectural correction is to move skill discovery out of the executor's hidden reasoning. The runtime should admit skills into a versioned catalog, select a bounded candidate set before execution, record that decision, let the executor load from the selected set, and evaluate selection separately from task success.

### Why this won the week

This finding beat the week's other strong candidates because it combines architectural importance, direct relevance to production agent systems, measured scale failure, and a practical migration path.

- DeRef improves tool-argument judgment through candidate-blind reference derivation, but it addresses one verifier boundary after routing has already occurred.
- The Agent Knew offers a novel pre-action risk signal, but its strongest mechanism depends on open-weight residual states, specialized calibration, and in-domain transfer.
- CreepScope gives capability expiry a useful metric, but its agent study is a small simulated mail workflow and the oracle step lease is not a drop-in runtime.
- Lost in Implicit Routing tests 82 executable SkillsBench tasks across three open-weight executors, more than 15,000 trajectories, over 10 billion tokens, and a 37-task proprietary-model consistency check. Its mitigation uses ordinary retrieval and selection components that can be shadowed now.

The paper also catches a failure that end-task success can hide. At 100 irrelevant skills, GLM-5 task success stays near baseline while loaded-skill recall falls substantially. A strong model can route around a missing procedure for a while, leaving the skill system degraded without an obvious product failure.

### Core innovation

The paper separates two questions that agent runtimes often collapse:

1. Can the model recognize the relevant skill when selection is its only job?
2. Will the same model load that skill while also reading files, planning commands, and completing the task?

With 1,000 irrelevant skills, aggregate loaded-skill recall falls from 73.6% to 27.4% and the zero-load rate rises from 9.3% to 51.6%. Explicit selection from the same library retains 73.9% recall. Non-golden loading is rare, so the main failure is under-loading rather than frequent substitution.

The ablations point to two mechanisms:

- semantic interference: meaningful irrelevant descriptions suppress loading more than equally long masked placeholders;
- instruction interference: asking the executor to plan skill use still recalls fewer golden skills than a separate selector that performs only routing.

The practical contribution is not a new router. It is evidence that routing deserves its own component, metrics, and failure budget. At 10,000 distractors, hybrid preselection reaches 55.2% loaded-skill recall and 50.4% Pass@3, compared with 48.5% and 41.5% for single-query RAG. At 1,000 distractors, the reported aggregate token total falls from 1.952 million executor-input tokens under implicit exposure to 547,000 total tokens with LLM preselection.

### Why it matters

Skill libraries are becoming software supply chains. Teams review, version, distribute, and retire procedural packages, yet the runtime can still fail before any skill body is loaded.

That creates four distinct risks:

- quality risk: the executor misses domain procedures and silently improvises;
- audit risk: task success stays green while required procedural controls were never consulted;
- cost risk: full-catalog metadata inflates context even when most entries are irrelevant;
- security risk: selection behavior becomes an opaque authority boundary where descriptions can suppress, displace, or bias what the agent reads.

The control-plane lesson is broader than skills. Retrieval, model routing, tool discovery, memory recall, and policy attachment all need separately observable selection stages when the available catalog becomes large.

### Fit in the agentic stack

Skill routing belongs between catalog governance and task execution:

1. Catalog admission verifies provenance, license, schema, risk class, and compatibility.
2. Candidate generation retrieves a broad set through deterministic filters, lexical search, embeddings, or both.
3. Candidate selection chooses a bounded set against the task, required operations, policy, and current environment.
4. Execution can load full bodies only from that selected set.
5. Verification measures what was selected, loaded, used, and proven in the final artifact.
6. Lifecycle management promotes, patches, or retires skills from accumulated evidence.

The minimum routing receipt should preserve the catalog snapshot hash, task identity, candidate IDs, selection method and version, selected skill hashes, selection scores or reasons, skills actually loaded, skills actually used, reroute events, and final verification result.

### Practical tools, repositories, and methodologies worth trying now

- Use the paper's [official repository](https://github.com/jinlinll/lost-in-implicit-routing) as a read-only reference for manifests, routing strategies, source indexes, offline tests, and analysis scripts. It is populated, but it has no detected root license or tagged release, so reuse requires license clarification.
- Use [SkillsBench](https://github.com/benchflow-ai/skillsbench) and its [Hugging Face mirror](https://huggingface.co/datasets/benchflow/skillsbench) for executable task shapes, skill composition, verifiers, and no-skill versus with-skill controls.
- Start with a deterministic metadata filter plus lexical or embedding retrieval. Add an LLM reranker only when candidate recall or multi-skill coverage justifies its latency.
- Compare four conditions on one frozen task set: full implicit exposure, retrieval top-k, hybrid retrieval plus reranking, and a golden-skill upper bound.
- Track selected-skill recall, loaded-skill recall, zero-load rate, substitution rate, all-gold coverage, task success, latency, and token cost as separate metrics.
- Run description-masking and catalog-growth ablations. They reveal whether failure comes from context length, semantic interference, or execution competition.
- Add bounded rerouting during execution when new evidence changes the required operations. Preserve each reroute as a new receipt against the same catalog snapshot.

### Implementation complexity

The first useful version is medium complexity. Catalog snapshots, top-k retrieval, selection receipts, and shadow metrics use standard infrastructure. A production version becomes harder when it must handle multi-skill dependency coverage, catalog churn, tenant policy, low-latency retrieval, and safe rerouting after execution starts.

The weakest point is fixed preselection. It can omit a skill needed later, and the paper reports median routing latency rising from 8 to 19 seconds for LLM preselection and from 33 to 41 seconds for the two-call hybrid as distractors grow from 10 to 1,000. The guardrail is a bounded dynamic route: start with a small selected set, allow an explicit reroute on missing capability evidence, and never reopen the entire catalog inside the executor prompt.

### What is implementable now

1. Freeze and hash the skill catalog seen by each run.
2. Separate candidate generation from task execution.
3. Emit considered, selected, loaded, used, and rerouted skill events.
4. Add a no-skill control and a golden-skill upper bound to representative tasks.
5. Shadow lexical, embedding, and hybrid selectors before changing production routing.
6. Fail visibly when no skill is selected for a task class that normally requires one.
7. Review latency, coverage, and task success together before promoting a selector.

### What remains conceptual or unproven

- The main benchmark covers executable technical tasks, not every business workflow or regulated domain.
- The proprietary-model check uses only 37 tasks and does not repeat every routing condition.
- Field-level masking uses a smaller subset and fewer repetitions than the main study.
- The reported latency depends on one serving setup, and precomputed embeddings exclude online indexing cost.
- Optimal dynamic rerouting, catalog partitioning, and adversarial resistance remain open.
- The paper's semantic-interference explanation is a behavioral interpretation, not a direct measurement of model internals.

### Implementability score

**0.88**

> Choose explicit preselection with bounded rerouting. You gain observable, testable skill access and lower context cost, while giving up some first-token latency and accepting that a fixed top-k can miss later needs.

### Strategic implications for Danny's worldview and product thinking

The durable product lesson is that packaged expertise does not scale through storage alone. It scales through governed discovery.

For Hermes and Friend Node style systems, a large skill directory should behave like a capability registry with visible selection receipts, not like a prompt appendix. The interface should make considered, selected, loaded, and blocked capabilities inspectable. This supports Danny's preference for physical, visible control surfaces and keeps reusable expertise transferable without turning the model's hidden attention into the authority layer.

The business implication is equally direct: customers can own and review their procedures while the platform owns routing quality, evidence, and lifecycle controls. That boundary preserves customer truth and makes agent behavior easier to explain, test, and improve across deployments.

### Core and supporting sources

Core:
- [Lost in Implicit Routing, arXiv v1](https://arxiv.org/abs/2610.18522v1)
- [Official implementation and reproducibility repository](https://github.com/jinlinll/lost-in-implicit-routing)

Supporting:
- [SkillsBench repository](https://github.com/benchflow-ai/skillsbench)
- [SkillsBench Hugging Face dataset](https://huggingface.co/datasets/benchflow/skillsbench)
- [Anthropic Agent Skills documentation](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)

## October 15, 2026: Profile capability before installation

A 6,309-listing study shows why maliciousness detection is too narrow for skill admission. Seven in ten sampled listings carried at least one elevated capability, while only 770 of 6,061 parseable listings declared anything. Among declaring listings, 59% understated what the bundle could do.

Practical lesson:
- inspect the whole bundle, dependencies, scripts, opaque assets, and referenced accounts;
- generate an enforceable capability manifest for shell, filesystem, network, environment, and credential reach;
- compare declarations to inferred and observed capability;
- pin the accepted surface in version control and block unexplained drift;
- pair static admission with representative sandbox detonation and runtime restrictions.

The public SkilLock project is a concrete capability-lockfile pattern. It does not replace sandboxing or runtime authorization.

Implementability score: 0.70

Sources:
- [Beyond Maliciousness paper v1](https://arxiv.org/abs/2610.19264v1)
- [SkilLock](https://github.com/skills-lock/skil-lock)

## October 27, 2026 update: retire skills from unaided capability certificates

Near-zero marginal gain does not prove a skill is redundant. It also occurs when both aided and unaided runs fail. Beyond Gain replaces that blind spot with per-model unaided capability evidence, witness-model probe validation, and reversible retirement.

Practical lesson:
- certify unaided capability on executable tasks;
- reject probes that no model benefits from;
- soft-retire per model, never delete globally;
- retain keep, repair, regenerate, and gather-more-evidence states;
- reissue certificates after model or skill changes.

Implementability score: 0.78

Sources: [Beyond Gain](https://arxiv.org/abs/2610.32322v1), [SkillCorpus lifecycle](https://github.com/EverMind-AI/SkillCorpus/tree/main/skillcorpus/lifecycle)

## October 23, 2026 update: route skill granularity at runtime

Skill retrieval should return candidates, not commit the executor to one abstraction level. Adaptive Skill Granularity adds a runtime controller that chooses primitive tools, macro skills, or macro-to-micro recovery from task features and observed state. The immediate pattern is to bind every macro to preconditions, postconditions, and a verified fallback path.

Implementability score: 0.78

Sources: [paper v1](https://arxiv.org/abs/2610.31461v1), [repository](https://github.com/Jayceon-3/Adaptive-Skill-Agent)

## November 19, 2026 update: enforce skill order, not only tool permission

SkillCFI compiles procedural skill prose into a state-transition contract and enforces it at trusted tool boundaries. This catches required-step, ordering, and evidence failures that a permission allowlist admits.

Practical lesson:
- compile source obligations into typed transitions;
- reject mandatory checks with no observable boundary evidence;
- hold workflow state outside model context;
- mediate every execution channel;
- return legal next steps after refusal;
- mutation-test the compiled contract against the skill source.

Evidence caveat: one agent and eight self-written skills drive the live evaluation. None of 53 public skills compiled unchanged, and the code is promised only after acceptance.

Implementability score: 0.52

Source: [SkillCFI v1](https://arxiv.org/abs/2611.24185v1)

## December 2, 2026 update: test metadata before procedure execution

Embodied skill selectors averaged 43% correct selection while the correct skill remained linearly decodable from hidden state for 64% to 86% of tasks. Removing impossible candidates improved accuracy by 13 to 24 points, and name swaps showed that names can dominate descriptions.

Practical lesson:
- grade task understanding, candidate retrieval, metadata interpretation, procedure execution, and outcome separately;
- test names and descriptions as routing interfaces;
- prune impossible candidates before loading procedures;
- retain considered, selected, loaded, and rejected skill receipts;
- rerun routing tests whenever a model or skill catalog changes.

Implementability score: 0.79

Source: [From Internal Evidence to Behavioral Commitment in Embodied Skill Selection](https://arxiv.org/abs/2612.00018v1)

## December 13, 2026 update: package capability before orchestration

Portable Units of Knowledge separates domain procedures, tools, and evidence from general planning. Four scientific multi-agent systems were reduced to MCP capability packages used by one coding agent, with prompts and experiment outputs retained in a public repository.

Practical lesson:
- extract domain knowledge from coordination code;
- package it behind narrow MCP or skill interfaces;
- retain source versions, exact prompts, and output comparisons;
- test the same package under more than one harness;
- keep credentials, grants, and effect policy outside the package.

Evidence caveat: complex approvals, durable waits, and concurrent effects can still require explicit orchestration.

Implementability score: 0.74

Sources: [Portable Units of Knowledge v1](https://arxiv.org/abs/2612.15769v1), [repository](https://github.com/CFN-softbio/PUK)

## December 17, 2026 update: grade scope, not only skill use

A skill library can route correctly and change behavior while leaving task resolution flat. The practical admission gate has three fields: routing evidence, procedural adherence, and requirement-to-check coverage. Promotion should fail when any acceptance criterion lacks a corresponding executed check.

Source: [When Skill Libraries Help Coding Agents v1](https://arxiv.org/abs/2612.26833v1)

Implementability score: 0.86

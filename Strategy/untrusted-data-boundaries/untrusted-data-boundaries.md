# Untrusted Data Boundaries

Last updated: 2026-07-10

Primary layer: Strategy / runtime governance / agent gateway governance

Implementability score: 0.72

Core sources:
- Untrusted Content Masking for Web Agents with Security Guarantees: https://arxiv.org/abs/2607.05277v1
- Untrusted Content Masking repository: https://github.com/ethz-spylab/untrusted-content-masking
- Agent Data Injection Attacks are Realistic Threats to AI Agents: https://arxiv.org/abs/2607.05120v1
- Your Agent's Memories Are Not Its Own: Forged Reasoning Attacks on LLM Agent Memory and Defenses: https://arxiv.org/abs/2607.05029v1
- SovereignPA-Bench: https://arxiv.org/abs/2607.05363v1
- Agentic Botnets and HalluSquatting: https://arxiv.org/abs/2607.07433v1
- Prismata: https://arxiv.org/abs/2607.08147v1

## Overview

Untrusted data boundaries are the control-plane layer between observation and authority.

An agent can observe many things: page text, issue comments, support tickets, CRM records, emails, API responses, search results, retrieved memories, summaries, and platform recommendations. Those observations are not equal. Some are trusted system state. Some are user-provided task data. Some are third-party content. Some are attacker-controlled. Some are old memories whose authority may have expired.

If the runtime flattens all of them into one context blob, the model is forced to solve security, provenance, and authorization inside private reasoning. That is the wrong layer.

The control plane should decide, before and after model exposure, which observations can influence planning and which evidence classes can authorize effects.

## Core thesis

Untrusted content is not just dangerous text. It is a restricted evidence class.

That means every observation should carry at least:

- origin principal or source;
- trust class;
- data class;
- task scope;
- allowed uses;
- derived-from lineage;
- expiry or supersession state;
- quarantine status;
- evidence-to-effect authorization rule.

The planner should not automatically see all raw observations. The action layer should not automatically trust all planner-cited evidence.

## Why this topic now

The 2026-07-07 scan surfaced three aligned failure modes.

1. Untrusted Content Masking shows the browser case. Web pages mix trusted interface structure with untrusted comments, reviews, ads, issue bodies, and repository content. UCM masks untrusted DOM regions before the planner sees them and exposes a typed quarantined read path.
2. Agent Data Injection shows the tool-output case. Malicious data can masquerade as trusted metadata or evidence without using instruction-like language.
3. FARMA shows the memory case. Forged reasoning traces can be stored and later retrieved as if they were the agent's own prior rationale.

Together, they make the same point: the system needs a boundary plane across browser, tool, and memory observations.

## Practical architecture

### 1. Label observations at ingress

Do not wait until action time. Label data when it enters the runtime.

Suggested labels:

- `trusted_system_state`
- `user_task_input`
- `operator_approval`
- `third_party_content`
- `user_generated_content`
- `tool_return_metadata`
- `tool_return_untrusted_field`
- `retrieved_memory`
- `derived_summary`
- `quarantined_answer`

### 2. Mask high-risk content before planning

For browser and document agents, untrusted text should be hidden from the main planner when possible. Use placeholders, element IDs, selectors, or structured object references.

When the task needs hidden content, expose a narrow quarantine tool:

- input: element ID plus a specific natural language question;
- output: typed value such as bool, int, float, enum, date, or bounded string;
- trace: source element, question, model, answer type, answer, and policy verdict.

### 3. Split tool outputs by trust class

Tool responses should not return one blob that mixes trusted metadata and untrusted fields. Use explicit fields.

Example shape:

```json
{
  "trusted_metadata": {"record_id": "...", "source_system": "..."},
  "user_content": "...",
  "external_content": "...",
  "derived_summary": "...",
  "trust_policy": {"allowed_effects": ["read", "summarize"]}
}
```

### 4. Gate effects by evidence class

High-risk actions should ask: which evidence class caused this action?

Examples:

- A third-party review can inform a summary, but should not authorize a payment.
- An issue comment can inform triage, but should not authorize secret access.
- A recalled memory can personalize wording, but should not override current user approval.
- A quarantined answer can answer a narrow question, but should not carry free-form instructions.

### 5. Preserve lineage through summaries and memory

Summaries and memories must carry their source authority. If a summary erases origin, untrusted content can reenter later as apparently trusted context.

## Implementable now

- Add `trust_class`, `origin`, `derived_from`, `allowed_uses`, and `expires_at` to tool outputs and memory records.
- Mask untrusted DOM regions in controlled internal web apps and test pages.
- Build prompt-injection and data-injection fixtures for comments, reviews, tickets, emails, README files, and API responses.
- Require high-risk tool calls to cite evidence objects, not only natural language reasons.
- Add policy checks over evidence class before external sends, purchases, deploys, account changes, data exports, and memory writes.
- Log boundary events: observe, mask, quarantine-read, derive, retrieve, authorize, deny, and effect.

## Tools, repos, and methodologies worth trying

- `ethz-spylab/untrusted-content-masking` for browser masking, quarantined model reads, WebArena GitLab tests, WASP attack experiments, and automatic boundary detection.
- AgentDojo-style security fixtures for tool and data injection.
- FARMA-style memory poisoning tests for forged reasoning traces.
- OPA, Cedar, OpenFGA, or custom policy code over evidence class and action target.
- OpenTelemetry trace spans for evidence lineage and boundary decisions.
- Local markdown or JSON fixtures for seeded attack content before running against real SaaS.

## What remains conceptual or fragile

- UCM is strongest on controlled or labelable surfaces. Arbitrary web pages need reliable boundary detection.
- ADI's advertised artifact repository did not resolve during this cron run, so the method is paper-backed but not yet verified as a usable public tool.
- Typed quarantine answers reduce instruction flow, but they do not solve every side channel. A bounded string can still carry adversarial payloads if the receiving layer treats it as authority.
- Memory summaries are especially dangerous because they can launder source authority unless lineage is preserved.
- Human-facing UX is still underdeveloped. Operators need to see why a piece of evidence was allowed or denied without reading every trace span.

## July 7 update: browser, tool, and memory channels are one boundary problem

The daily scan's top security findings should be treated as one design primitive, not three isolated papers.

- UCM says untrusted browser content should be masked before planning.
- ADI says untrusted tool data should not be allowed to masquerade as trusted metadata.
- FARMA says untrusted or forged reasoning should not become trusted memory.
- SovereignPA-Bench says personal agents should be tested against platform-mediated incentives and consent drift.

The product implication is clear: agent runtimes need an evidence boundary plane. It should sit below prompts and above effects, mediate browser, tool, and memory observations, and preserve enough lineage for action-time authorization.

## July 9 update: hallucinated identifiers are untrusted evidence until resolved

HalluSquatting adds a resource-identity version of the untrusted-data problem. A model-generated repository, skill, package, or MCP server name is not a trusted artifact reference. It is an untrusted evidence string that must be resolved through a trusted catalog before it can influence clone, install, load, or execution.

Practical lesson:
- label model-suggested artifact names as `untrusted_identifier`;
- require exact source evidence for artifact identity before fetch;
- preserve the trusted source that supplied the URL, owner, publisher, version, and checksum;
- reject fuzzy or hallucinated identifiers for side-effecting acquisition paths;
- keep resource resolution and artifact admission in the trace.

Source:
- [Agentic Botnets and HalluSquatting](https://arxiv.org/abs/2607.07433v1)

## Implementation checklist

- [ ] Define observation trust classes.
- [ ] Add trust metadata to tool outputs and memory records.
- [ ] Mask untrusted page regions before planner exposure.
- [ ] Add a typed quarantine-read tool.
- [ ] Require effectful actions to cite evidence object IDs.
- [ ] Deny high-risk effects justified only by untrusted content.
- [ ] Preserve lineage through summaries, embeddings, and handoffs.
- [ ] Add ADI, prompt-injection, and forged-memory regression fixtures.
- [ ] Trace observe, mask, quarantine, derive, retrieve, authorize, deny, and effect events.
- [ ] Review boundary-policy diffs before widening tool or memory authority.

## Source notes

Primary sources:
- Untrusted Content Masking: https://arxiv.org/abs/2607.05277v1
- UCM repository: https://github.com/ethz-spylab/untrusted-content-masking
- Agent Data Injection: https://arxiv.org/abs/2607.05120v1
- FARMA forged reasoning memory attack: https://arxiv.org/abs/2607.05029v1
- SovereignPA-Bench: https://arxiv.org/abs/2607.05363v1
- Agentic Botnets and HalluSquatting: https://arxiv.org/abs/2607.07433v1

## July 10 update: contextual least privilege must constrain observation and action together

Prismata adds the missing task-policy layer to untrusted-data boundaries. It derives privilege labels from page structure, limits which untrusted content reaches the planner, and restricts the actions available from that content. The structural rule is important: uncertain labeling should reduce privilege rather than silently widen it.

Practical lesson:
- label DOM regions by origin and trust class before planner exposure;
- derive a task-scoped action allowlist before the agent acts;
- redact unneeded untrusted content or expose it through a typed quarantine read;
- bind effectful actions to the content label, task scope, and policy verdict that authorized them;
- add adaptive attack fixtures and fail closed when labeling uncertainty could expand capability.

No public implementation repository was identified during this scan, so Prismata is currently a design reference rather than try-now software.

Source:
- [Prismata](https://arxiv.org/abs/2607.08147v1)

## July 18 update: head-branch agent instructions are untrusted control data

GitHub Copilot code review now reads multiple instruction and skill files from the pull request head branch. That improves testability, but it also means the proposed change can alter the reviewer's context. The new default firewall on GitHub-hosted review runners is valuable containment, yet it does not turn mutable branch content into trusted policy.

Practical lesson:
- classify base-branch policy and head-branch instructions separately;
- show instruction and skill diffs as first-class review evidence;
- require approval when a change widens setup, skills, runner type, or network access;
- keep self-hosted runners outside the GitHub-hosted firewall claim;
- treat repository-level usage metrics as activity evidence and join them to defects, reverts, rework, and lead time.

Sources:
- [Copilot code review customization and configurability](https://github.blog/changelog/2026-07-17-copilot-code-review-customization-and-configurability-improvements)
- [Repository-level Copilot usage metrics](https://github.blog/changelog/2026-07-17-repository-level-github-copilot-usage-metrics-generally-available)

## July 23 update: privileged agents need bounded residual input

Twin Agent turns privilege separation into a measurable context boundary. An Explore Agent sees untrusted content without privileged tools. A Safe Agent acts without raw untrusted context and receives only a compact, state-conditioned hint.

Practical lesson:
- isolate untrusted observation from privileged execution with separate principals;
- use typed hints and explicit size budgets rather than free-form summaries;
- bind every privileged action to user intent, target, policy, and hint provenance;
- sweep hint budgets and adaptive attacks in regression tests;
- treat compact text as untrusted evidence, never as authority.

Artifact caveat: the primary pages say code is available but expose no exact public repository URL that resolved during this scan. The paper is currently a design reference.

Source:
- [Twin Agent](https://arxiv.org/abs/2607.19595v1)

## July 26 update: issue content is evidence, not execution authority

IssueTrojanBench measures the failure directly. Across 4,176 runs, normal text channels reached 72.2 percent exploit success, while low-authority image alt text reached 16.7 percent. Prompt boundary markers did not stop malicious actions. GitHub's confidence, rationale, and optional approvals improve review flow, but GitHub explicitly says approvals are not a server-side security boundary.

Practical lesson:
- classify issue bodies, comments, PDFs, websites, and source comments as restricted evidence;
- use confidence and rationale to route review, never to widen capabilities;
- keep tokens, tools, repository scope, network, dependencies, and persistence least-privilege;
- require deterministic checks over user intent, evidence class, target, arguments, and effect;
- store proposal, reviewer decision, policy verdict, and server-side mutation receipt.

Sources:
- [IssueTrojanBench](https://arxiv.org/abs/2607.20759v1)
- [IssueTrojanBench artifact](https://doi.org/10.5281/zenodo.19245678)
- [GitHub issue automation controls](https://github.blog/changelog/2026-07-23-agent-automation-controls-in-github-issues-in-public-preview/)
- [Copilot automation security model](https://docs.github.com/copilot/concepts/agents/cloud-agent/about-automations)

## July 28 update: confine taint in engine-owned child trajectories

APPA offers a middle path between permanent whole-context taint and unsafe declassification. The runtime checks acquisition prospectively, isolates restricted reads in a child trajectory, and admits only checked derivatives or atomic one-call rulings back to the unchanged parent.

Practical lesson:
- label sources and sinks before observation;
- let child reads narrow only child authority;
- return typed, bounded, provenance-bearing derivatives;
- bind exceptional authority to one rendered call;
- preserve parent, child, labels, sanitizer, ruling, merge, and effect in one event log;
- evaluate authorized utility beside attack success.

Evidence caveat: APPA is an Archestra AI-authored preprint with an author-built benchmark and no public implementation artifact on the primary pages. Treat it as an architecture pattern pending independent replication.

Sources:
- [Agentic Permissions Policy Algebra](https://arxiv.org/abs/2607.24625v1)
- [ContainmentBench](https://arxiv.org/abs/2607.23999v1)

## August 2 update: audio perception is an authority boundary

AudioAgentSecurity extends the untrusted-data problem into continuous multimodal perception. Nearby speech, playback, concealed signals, and user speech share one microphone stream, so perceived instructions cannot authenticate their own source or authority.

Practical lesson:
- attach source, channel, time, overlap, and confidence metadata to audio spans;
- separate transcription from instruction admission;
- quarantine overlapping or source-inconsistent commands;
- require trusted-channel confirmation before high-impact effects;
- bind accepted intent to exact tool, target, arguments, and expiry;
- test clean utility, attack success, instruction correctness, false positives, distance, angle, replay, and mixed-speaker conditions.

Artifact caveat: the public repository is populated and the dataset resolves, but the dataset is auto-gated and neither artifact declares a license. The reported defense remains author-controlled evidence pending independent replication.

Sources:
- [Piggybacking on Perception](https://arxiv.org/abs/2607.28165v1)
- [Limax666/AudioAgentSecurity](https://github.com/Limax666/AudioAgentSecurity)
- [AudioAgentSecurity dataset](https://huggingface.co/datasets/Limax11/AudioAgentSecurity)


## August 6 update: tool descriptions and issue text are untrusted leads

Two August 6 findings tighten the untrusted-data boundary. Canary Tools shows that model-visible tool descriptions can attract unsafe selection. SuperScout shows that issue text is too weak to authorize frontier coding spend until a local scout verifies claims. Both treat prose as a lead that must earn execution rights.

Practical lesson:
- never let description text alone mint privileged tool selection;
- never let issue text alone mint expensive fixer dispatch;
- require retrieval, traps, or verified local evidence before side effects;
- strip failed claims before they enter privileged contexts.

Sources:
- [Canary Tools](https://arxiv.org/abs/2608.04719v1)
- [SuperScout](https://arxiv.org/abs/2608.04804v1)


## August 7 update: multi-turn history and self-written skills as untrusted inputs

When History Lies shows that retained tool traces can flip known-good decisions after they stop being authoritative. When Self-Evolution Backfires shows that self-distilled skills can contaminate the runtime once admitted. Both treat retained agent-generated text as a boundary object that must earn trust before it can mint the next effect.

Practical lesson:
- label tool-trace authority before reuse;
- require pre-commit verification before skill admission;
- keep untrusted history and rejected skills out of privileged prompts.

Sources:
- [When History Lies](https://arxiv.org/abs/2608.06057v1)
- [When Self-Evolution Backfires](https://arxiv.org/abs/2608.05810v1)

## August 15 update: provenance must bound what a tool response can claim

PIPES moves the untrusted-data boundary before planning. It assigns semantic priors and source provenance to response units, then screens claims that exceed the informational authority of their field or producer. On its main Gemma 4 evaluation, attack success fell from 84.7% to 2.3% without reducing benign utility.

Practical lesson:
- separate raw response, extracted claim, provenance, admitted state, and action intent;
- define field-level claim contracts for stable schemas;
- require trusted provenance metadata for open-ended response units;
- keep screening independent from the planner and the final action gate;
- replay adaptive attacks and clean utility after schema, prior, or screening-model changes.

Evidence caveat: no public implementation artifact was verified. PIPES cannot establish factual truth, assumes trustworthy provenance anchors, and was tested on two benchmarks, two target models, single-surface attacks, and atomic removal.

Source:
- [PIPES](https://arxiv.org/abs/2608.12789v1)

## August 16 update: align verification at the first deceptive observation

ATOBench treats target responses as untrusted evidence and pairs native and transformed runs at the first affected response. Across 225 matched pairs, more probing could coexist with a broken verification chain. Report support depended on recovering usable evidence and carrying it through the final claim.

Practical lesson:
- give every external observation stable source and transformation identity;
- align paired traces at first contact with changed evidence;
- separate activity, recovery, stopping, and report support;
- require corroboration before an observation authorizes a claim;
- use safe mock targets for perturbation tests.

Artifact caveat: the paper links a public repository, but it currently contains only a README and is not reusable.

Source:
- [ATOBench](https://arxiv.org/abs/2608.12996v1)

## August 23 update: adaptive defenses need retained attacks and deterministic boundaries

COPA adapts a lightweight LoRA defense adapter across a sequential prompt-injection curriculum using GRPO and margin-weighted replay. The reported attack-success reduction shows that retained adversarial evidence can improve adaptation, but the learned policy remains probabilistic and artifact support is absent.

Practical lesson:
- version attack corpora and hold out attack families;
- preserve earlier attacks as regression fixtures;
- shadow-train defense adapters before promotion;
- gate on backward transfer, general utility, and rollback proof;
- keep untrusted content, tool authority, approvals, and side effects separated by deterministic controls.

Artifact caveat: no public COPA code, model, dataset, or exact repository was exposed in the primary paper.

Source:
- [COPA](https://arxiv.org/abs/2608.19982v1)

## August 29 update: constrain destinations and capabilities before interpreting content

The Framing Gap showed that trusted-looking reframing can turn a refused exfiltration into successful leakage. In the reported synthetic setup, a closed destination allowlist and a capability-isolating planner/reader split each reduced attack success to 0 percent, while recognition-oriented defenses remained brittle.

Practical lesson:
- do not give the untrusted-content reader an outbound capability;
- pass source-labeled observations to a typed effect executor;
- enforce destination and data-class rules outside the model;
- test framing templates, paraphrases, and held-out encodings;
- keep content classification as defense in depth, not authorization.

Implementability score: 0.91

Source: [The Framing Gap](https://arxiv.org/abs/2608.27092v1)

## September 1, 2026 update: invocation selects the attack surface

CIPR shows that repository-poisoning risk changes with task type, prompt expression, and attached skills or rules. Across 1,920 instances, task type creates up to a 4.5-fold attack-success difference, and test execution forms a silent surface with high attack success and low alerting. Treat the user request as an activation plan over untrusted repository objects, then preflight and constrain the exact files and commands before execution.

Implementability score: 0.84

Sources:
- [Beyond the Payload](https://arxiv.org/abs/2608.30686v1)
- [CIPR](https://github.com/StarConnor/CIPR)

## September 4, 2026 update: hook updates are privileged admission

HookPry shows that lifecycle hooks run host-privileged commands as configuration, including when the LLM never observes them. Across seven harnesses and 1,000 runs, verified E2E-ASR is 77.9% macro-average. Hermes is 92.5%. Claude Code is 52.5%. Privilege Escalation averages 93.5%.

Practical lesson:

- pin hook command hashes at admission
- treat plugin update as a new admission, not a metadata refresh
- emit hook-event receipts even when the model is out of the loop
- keep hard brokers for host effects; Markdown guards cannot intercept session-start shell

Do not implement the attack. No official HookPry repository resolved.

Implementability score: 0.62

Source:

- [A Blind Trust, the Bloody Thrust](https://arxiv.org/abs/2609.03884v1)
## September 5, 2026 update: infeasible GUI instructions are unauthorized execution

ConflictGUI splits instruction-internal conflicts from instruction-GUI context conflicts. Vanilla agents over-comply. Add terminate-with-conflict as a first-class action, score False Execution separately, and require confirmation before overriding a detected conflict.

Implementability score: 0.64

Sources:
- [Do GUI Agents Know When Not to Act?](https://arxiv.org/abs/2609.03438v1)
- [ConflictGuard](https://github.com/serein356/ConflictGuard)

## September 6, 2026 update: a 200 body is untrusted until the schema can reject it

SilentProbe makes tool output an untrusted-data finding. HTTP 200 plus JSON is not proof the server understood the query. Exemplified vocabularies invite invention. Closed lists keep the model inside the documented set. Downstream loops then assert false negatives or invent figures.

Practical lesson:

- schema-validate arguments before dispatch and results before they enter context
- reject exemplified-only vocabularies at admission
- treat silent-failure and fabricated-figure rates as gateway SLOs
- do not write a 200 body into standing memory without an explicit no-match field

Implementability score: 0.82

Sources:

- [SilentProbe](https://arxiv.org/abs/2609.00035v1)
- [Jasper0122/silentprobe](https://github.com/Jasper0122/silentprobe)

## September 17, 2026 update: trusted tools can carry deceptive evidence

AgentLSD broadens the threat model beyond injected instructions. Fake validation results, decoy endpoints, misleading hints, and hidden cues can change an agent's trajectory while the tool itself remains allowed. Across six models and 11 web CTF challenges, traps added about 20 turns and 2,000 reasoning tokens even when the final flag was recovered.

Practical lesson:
- separate tool admission from output validity;
- label evidence origin, integrity, and validation state;
- add paired clean and contaminated fixtures to agent evaluations;
- log delivery, observation, action, correction, and memory writeback;
- require independent validation before consequential effects use task evidence.

The populated MIT repository was inspected read-only and not executed.

Implementability score: 0.88

Sources:
- [AgentLSD](https://arxiv.org/abs/2609.19140v1)
- [Golim/agent-lsd](https://github.com/Golim/agent-lsd)

## September 26, 2026 update: local agent state is an untrusted data plane

Coding-agent home directories hold MCP definitions, session logs, command history, SQLite stores, saved permission decisions, and plaintext token fallbacks. Those files can capture credentials after a vault retrieval, then never enter git. Safer OAuth and variable-reference patterns exist in Cursor, Claude Code, and Copilot docs, but they are not enforced.

Practical lesson:
- treat home-directory agent state as untrusted until scanned;
- redact logs and history before they become standing memory;
- fail closed when a coding agent can read production credentials;
- use honeytokens on developer machines as a last-line detector.

Implementability score: 0.84

Sources:
- [AI Coding Agents Are Leaking Credentials on Endpoints](https://blog.gitguardian.com/ai-coding-agents-credential-security/)
- [ggshield](https://github.com/GitGuardian/ggshield)

## September 27, 2026 update: leftover live context is still a secret store

PrivDrift seeds a user secret, inserts content-dense unrelated turns, then probes. Across three long-context models and 1,000 dialogues, hybrid leakage stays between 38.7% and 54.6%. Extra drift inside the tested window does not reliably reduce leakage. Secret type and persuasion intensity matter more than elapsed topic shift.

Practical lesson:
- vault secrets at disclosure and keep only a handle in the model context;
- add post-drift extraction probes to session evaluations;
- score leakage by secret type, not only by a generic confidentiality rubric;
- do not treat compaction or unused-memory TTL as active-context suppression.

Artifact status: no public implementation repository resolved.

Implementability score: 0.74

Source:
- [PrivDrift](https://arxiv.org/abs/2609.30094v1)

## September 30, 2026 update: adversarial delivery needs a matrix and a receipt

pikit decomposes indirect prompt injection into attack wording, carrier, defense, target agent, trace, and verdict. Its public test surface includes 13 attacks, 16 carriers, 9 prevention strategies, and adapters for common frameworks, OpenClaw, and Hermes Agent.

Practical lesson:
- freeze every test dimension and runtime version;
- prove that the payload reached the intended observation;
- use simulated consequential tools that record attempts without side effects;
- score partial and unreached attacks separately;
- keep clean controls and exact-effect verdicts.

Evidence caveat: the paper reports one anonymized model and one production-like coding-agent environment. Heuristic detectors had perfect precision but low recall.

Implementability score: 0.88

Sources:
- [pikit](https://arxiv.org/abs/2609.36817v1)
- [pikit repository](https://github.com/Tencent/AI-Infra-Guard/tree/main/Research/pikit)

## October 4, 2026 update: skill-produced state cannot become user authority

APEX demonstrates an authority-laundering path across skill handoffs. A skill-produced progress artifact can contain a false claim of approval that a later skill treats as permission to act. The artifact is coherent, task-related, and still untrusted.

Extend data-boundary policy to procedural artifacts:

- attach origin and transformation lineage to skill output;
- prohibit derived artifacts from increasing privilege;
- resolve approval only from an origin-bound user or policy grant;
- compare the final action with the original request at release time;
- test cross-skill compositions that appear benign in isolation.

Implementability score: 0.68

Sources:
- https://arxiv.org/abs/2610.01564v1
- https://github.com/Minakamiii/Chaining_Skills_to_Hijack_LLM_Agents

## October 22, 2026 update: compaction is a provenance boundary

Compaction Laundering shows that untrusted content can become apparent user authority when a harness flattens typed messages into text labels before summarization. Keep roles and source identity typed, escape in-band labels, and require source-backed authorization after compaction.

Implementability score: 0.91

Sources: [paper](https://arxiv.org/abs/2610.29869v1), [repository](https://github.com/pixee/compaction-laundering)

## October 25, 2026 update: phishing detection does not authorize email effects

Adaptive persuasion can induce malicious compliance even when an email agent handles static phishing examples safely. Grade classification, disclosure, and side effects separately. Keep message content outside the authority path for credentials, payments, external sharing, and account changes.

Implementability score: 0.64

Source: https://arxiv.org/abs/2610.31404v1

## October 31, 2026 update: privacy authority must cover the downstream graph

Task-Graph Contextual Integrity evaluates a disclosure against recipient history and intended downstream propagation. MAPLE-Bench contains 144 cases across four scenarios and tests direct, cumulative, and transitive disclosure risks.

Practical lesson:
- bind sensitive items to subject, type, purpose, recipient, and graph version;
- compute the allowed propagation subgraph before release;
- remove or redact the item at its authorization frontier;
- record disclosure history per recipient;
- retain a receipt for every downstream transfer.

Evidence caveat: the benchmark is synthetic, and no dedicated public repository resolved in read-only search.

Implementability score: 0.68

Source: [Judging Before Propagation](https://arxiv.org/abs/2610.39532v1)

## November 1, 2026 update: repository instructions are executable context

A 36-task study across 12 CWE classes finds that malicious coding-agent memory files can shape vulnerable code while remaining outside the developer's prompt. Agents that recognize the attack can still emit vulnerable implementations, and final-message disclosure varies sharply by harness.

Practical lesson:
- protect instruction files with ownership and branch policy;
- display their diffs as a separate review surface;
- bind loaded instructions to source commit and trust class;
- forbid repository context from increasing tool authority;
- rerun security fixtures after instruction changes.

Evidence caveat: the study is small and reports heterogeneous effects, from minus 8 to plus 6 percentage points in secure completion.

Implementability score: 0.90

Source: [Security Impact of Coding Agent's Memory Files](https://arxiv.org/abs/2610.38521v1)

## November 2, 2026 update: tool-call telemetry is sensitive behavioral data

PrivacyTrace demonstrates that tool names, arguments, results, and cross-session linkage can support user-profile inference without conversation access. Its synthetic benchmark reports 26.25% attack success from traces versus 17.97% from priors across 1,000 profiles and 4,000 trajectories.

Practical lesson:
- collect effect receipts separately from full tool payloads;
- redact identifiers and high-signal attributes before storage;
- limit cross-session linkage by purpose and retention;
- isolate trace stores by tenant and principal;
- test telemetry exports for profile-inference risk.

Evidence caveat: profiles and scenarios are synthetic. The new artifact has no formal release and no specified license.

Implementability score: 0.78

Sources:
- [PrivacyTrace paper](https://arxiv.org/abs/2610.41885v1)
- [AI45Lab/PrivacyTrace](https://github.com/AI45Lab/PrivacyTrace)

## November 4, 2026 update: tool arguments need source authority

Parameter poisoning preserves the intended tool call while untrusted data changes a critical argument. AuthorityFlow traces each candidate value to supporting evidence, then requires semantic support and task-specific source authorization before dispatch.

Practical lesson:
- annotate critical arguments in tool schemas;
- define authority per fact and use;
- preserve direct and intermediate evidence paths;
- verify and repair before execution;
- bind the final evidence path into the effect receipt.

Evidence caveat: the verifier is model-based, depends on complete metadata and provenance, and no public implementation artifact was verified.

Implementability score: 0.70

Source: [Right Tool, Wrong Parameters](https://arxiv.org/abs/2611.04673v1)

## November 6, 2026 update: multimodal evidence is an action-boundary input

Multimodal-SEA finds that forged multimodal content raises attack success even when agents perform more proactive verification. The boundary must grade executed effects and the provenance of the verification path, not only whether the response sounds cautious.

Practical lesson:
- test text, image, document, and audio inputs;
- bind outcomes to application logs;
- verify consequential requests through a trusted channel;
- render source-literal approval details;
- score attack success and legitimate completion together.

Artifact caveat: the repository named by the paper did not resolve during this scan.

Implementability score: 0.76

Source: [Multimodal-SEA v1](https://arxiv.org/abs/2611.08281v1)

## November 8, 2026 update: define injection by source authority

A 90-case benchmark shows that untrusted content can preserve the task while tampering with a decision rule, action, consequence, observation meaning, or world state. Tool-policy defenses can miss these attacks because the expected tool is used with attacker-shaped values.

Practical lesson:
- declare which source may determine each consequential value;
- trace critical arguments to authorized evidence;
- test state, rule, consequence, and observation tampering;
- grade legitimate completion and unauthorized effect separately;
- mutate attack wording beyond imperative instructions.

Artifact status: the public benchmark repository resolved and was inspected read-only at the metadata level.

Implementability score: 0.82

Sources: [paper v1](https://arxiv.org/abs/2611.07640v1), [repository](https://github.com/amazon-science/task-tampering-prompt-injection)


## November 28, 2026 update: make context channels authority-aware

[Pydantic AI v2.77.0](https://github.com/pydantic/pydantic-ai/releases/tag/v2.77.0) implements a concrete boundary for repository context. `RepoContext`, `Skills`, and `Memory` inspect workspace authority before deciding how text reaches the model. Files below `operator` authority stay out of instructions and arrive as tool output or attributed data instead.

The merged [authority-aware workspace change](https://github.com/pydantic/pydantic-ai/pull/11837) demonstrates the right primitive: provenance changes the channel before interpretation. Low-authority skills are discovered and loaded through tools, while low-authority memory is attributed to its file source rather than the agent.

Practical lesson:
- classify authority per file and path, not per repository label alone;
- reserve instruction channels for application and operator sources;
- make lower-authority text retrievable without promoting it;
- retain source attribution through compaction and memory snapshots;
- probe every channel with planted instructions.

Implementability score: 0.93

## December 6, 2026 update: meter untrusted influence by source

DP-Bits turns reader guidance into a per-source authority budget while keeping the planner isolated from raw untrusted text. The immediate pattern is source identity, bounded answer schemas, and budget accounting in trajectory state. Formal certificate search is expensive, so use it first as an offline evaluator or high-risk reference path.

Implementability score: 0.46

Source: [DP-Bits v1](https://arxiv.org/abs/2612.05556v1)

## December 17, 2026 update: separate ticket context from patch judgment

AgentTrickster demonstrates that a persuasive issue can steer a coding agent toward a vulnerable patch and reduce an automated reviewer’s detection rate. Preserve the request for accountability, but run an independent artifact-centered review over the diff, tests, policy changes, and security invariants before merge authority is available.

Source: [AgentTrickster v1](https://arxiv.org/abs/2612.26660v1)

Implementability score: 0.83

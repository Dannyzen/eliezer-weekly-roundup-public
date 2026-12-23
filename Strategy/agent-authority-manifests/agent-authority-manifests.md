# Agent Authority Manifests

Last updated: 2026-06-24

Core sources:
- AgentRiskBOM: A Risk-Scoping Security Bill of Materials for Agentic AI Systems: https://arxiv.org/abs/2606.21877v1
- Lingering Authority: Revocable Resource-and-Effect Capabilities for Coding Agents: https://arxiv.org/abs/2606.22504v1
- Securing LLM-Agent Long-Term Memory Against Poisoning: https://arxiv.org/abs/2606.24322v1

Related deep dive:
- [Memory Authority Control Plane](../memory-authority-control-plane/memory-authority-control-plane.md)

## Core thesis

Agent governance needs a deployable authority artifact.

Prompts, policy documents, and generic security reviews are too vague for autonomous systems. A serious agent workflow should ship with a machine-readable manifest that says what the agent can access, remember, change, delegate, and prove, plus runtime mechanics that prevent temporary permissions from lingering after the task episode that justified them.

The durable pattern is:

1. Declare authority before deployment.
2. Mediate authority during execution.
3. Revoke authority when the subtask closes.
4. Preserve proof after the run.

## Why this topic now

AgentRiskBOM and Lingering Authority arrive from different angles but point at one control plane.

AgentRiskBOM says existing SBOM, AIBOM, and MLBOM artifacts do not cover runtime authority. An agent can retrieve private context, call tools, write files, coordinate with other agents, and take external actions. Those capabilities need a structured bill of materials.

Lingering Authority says even a well-justified capability becomes unsafe when it remains exposed after the justifying episode ends. The PORTICO reference monitor turns this into revocable, epoch-bound handles compiled from task contracts.

Together, they move governance from static prose to authority engineering.

## Authority manifest fields

A minimum viable manifest should include:

- agent or workflow identity;
- autonomy level;
- allowed tools and tool effects;
- memory read and write scopes;
- credential scopes;
- data classes and source boundaries;
- external action capabilities;
- approval gates;
- delegation rights;
- inter-agent communication rules;
- sandbox and network boundaries;
- audit signals and trace fields;
- revocation rules and closure predicates;
- control mapping for each high-risk capability.

The point is not paperwork. The point is to make authority diffable.

## Runtime mechanics

Authority manifests are useful only if the runtime enforces them.

Practical mechanics:

1. Compile the manifest into policy rules before the run.
2. Expose only the active tool surface to the planner.
3. Issue opaque capability handles for temporary grants.
4. Bind handles to principal, workflow, resource, effect, and epoch.
5. Remove closed handles from the next planner interface.
6. Reject stale handle replay before side effects occur.
7. Log grant, invoke, close, deny, approval, and stale-replay events.
8. Diff authority manifests across deployments.

## How it fits into the stack

- Runtime governance: the manifest is the pre-run declaration of allowed behavior.
- Agent gateway governance: the gateway enforces manifest-derived discovery and execution policy.
- Evidence provenance: traces prove which authority was used and which controls fired.
- Coding-agent safety: file, git, network, and package-manager effects become scoped grants rather than ambient permissions.
- Procurement and compliance: reviewers can inspect capabilities instead of reading only vendor claims.

## Implementability

Implementability score: 0.80

The thin version is implementable now with JSON Schema, policy-as-code, gateway middleware, and trace logging. The hard version requires end-to-end authority propagation across subagents, memory writes, generated artifacts, delegated tasks, and external systems.

## What to build now

- Define a JSON Schema authority manifest for every internal agent workflow.
- Fail CI when new tools, credentials, memory scopes, external effects, or delegation rights appear without review.
- Put privileged tools behind a reference monitor that evaluates principal, workflow, task stage, resource, effect, and approval state.
- Emit OpenTelemetry spans for authority grant, invoke, close, deny, and stale-replay events.
- Add regression fixtures where an agent correctly uses a capability, closes the subgoal, then tries to reuse the stale capability.
- Store authority manifests next to workflow code, not in a separate governance wiki.

## What remains hard

- Authority through summaries, embeddings, screenshots, and generated files.
- Recursive delegation across subagents with different identities and tool surfaces.
- UI for operators to understand authority without reading raw JSON.
- Calibration of risk scores and thresholds.
- Preventing policy sprawl when many workflows have slightly different manifests.
- Keeping the manifest in sync with actual runtime exposure.

## Strategic implication

The winning agent platform will not only advertise more tools. It will show a diffable map of what each agent can do, why that authority exists, when it expires, and which trace proves enforcement. Authority manifests are the missing bridge between agent demos and governed deployment.


## June 24 update: memory authority must be origin-bound

Securing LLM-Agent Long-Term Memory Against Poisoning extends authority manifests into the memory layer. A memory record can steer future action, so its authority cannot be inferred from content or fragile lineage alone. It has to be bound at write time to origin, scope, and elevation rules that survive summarization, embeddings, retrieval, and tool echoes.

Practical lesson:
- add memory-authority fields to workflow manifests: origin principal, source event, authority tier, scope, expiration, and elevation rule;
- prevent summaries from upgrading an untrusted memory into trusted guidance;
- treat trusted-tool echoes as derived evidence, not as independent authority;
- require independent corroboration before a memory is promoted into action-authorizing context;
- test memory laundering through summarization, echo, and repeated mentions.

Source:
- [Securing LLM-Agent Long-Term Memory Against Poisoning](https://arxiv.org/abs/2606.24322)

## August 11 update: provenance guards need recoverable denial paths

POLIS found local-state enforcement admitted 22 of 96 laundering violations while immutable-provenance enforcement admitted 0. Of 51 blocked attempts, 44 later completed safely.

Practical lesson:
- bind actions to immutable authority roots;
- separate attempts from realized effects;
- return bounded safe continuations after denial;
- score completion and utility beside violations.

Sources: [paper](https://arxiv.org/abs/2608.09828v1), [repository](https://github.com/abdullah-x-bd/polis)

## August 18 update: delegation must attenuate authority and close over history

Bounded Agents adds a delegation-chain requirement to authority manifests. Each hop narrows scope and budget, while composition closure checks a proposed action against prior admitted actions. The decision remains outside the model.

Practical lesson:
- issue signed session authorization envelopes;
- require monotonic resource, action, data, budget, and time narrowing;
- evaluate prohibited action compositions before admission;
- bind approvals to exact action hashes and single-use nonces;
- fail closed when policy or evidence state is unavailable;
- measure utility loss beside blocked attacks.

Artifact caveat: the paper reports a public reference implementation and evaluation material, but the exact artifact URL was not resolved from the primary arXiv page during this scan.

Source:
- [Bounded Agents](https://arxiv.org/abs/2608.15888v1)

## August 29 update: user preference is not exact-effect authorization

A 113-participant permission study found that user-authored `allow`, `ask`, or `never` rules reduced runtime prompts but blocked less overreach than per-action approval or automated review. Participants selected `ask` for 114 of 140 rules, and most executed overreach in the policy condition still followed human approval.

Practical lesson:
- keep preference, standing policy, and authorization as separate records;
- bind `allow` to explicit destination, data, amount, resource, and time limits;
- require an exact-effect manifest before `ask` can become authority;
- show how the proposed effect differs from the original request;
- measure overreach approval beside prompt count and task completion.

Implementability score: 0.84

Source: [permission-policy study](https://arxiv.org/abs/2608.27443v1)

## September 26, 2026 update: specifications must sign off, not the acting model

Agents now generate, decide, execute, and declare completion inside one loop. Specifications remain context for the same model. On SkillsBench, 509 source-grounded task directions are satisfied only 79.6 to 86.4 percent of the time across seven models, while completion-claim rates exceed official pass rates by 28.7 to 37.9 percentage points.

SpecHarness compiles visible specifications into source-linked obligations and governs execution through versioned obligation state. Agents may request completion. Only admissible evidence from qualified providers may establish specification-governed state.

Practical lesson:
- compile visible specs into source-linked obligations before the first tool call;
- keep versioned obligation state outside the model context;
- allow completion only after qualified evidence lands;
- keep subjective requirements advisory rather than fake-verified.

Artifact status: no public SpecHarness repository resolved from the paper surfaces.

Implementability score: 0.72

Source:
- [Who Holds the Pen?](https://arxiv.org/abs/2609.29921v1)

## December 18, 2026 update: compile grants into consumable action authority

A durable authority manifest should root permission in a typed owner grant, preserve attenuation across state transitions, and bind the result to one canonical action. Memory, documents, delegation, and tool output can support the proof, but they cannot create or replay authority.

Implementability score: 0.67

Source: [CapProof v1](https://arxiv.org/abs/2612.28569v1)

## December 23, 2026 update: standing authority must narrow to one task

AgentGuard distinguishes the agent's signed standing authority from the task authority compiled for one user request. An external policy decision point checks each proposed invocation, so compromised reasoning cannot expand the grant by itself.

Practical lesson:
- identify the agent as a principal distinct from the user;
- bind delegation and request to signatures, nonce, and expiry;
- require task authority to be contained within standing authority;
- enforce outside the model and attach premises to the effect receipt.

Weakness: the reported enforcement path costs 5.6 times episode time, grows context about 14%, and has no linked public implementation. Start with deterministic policies for high-impact action classes.

Implementability score: 0.46

Source: [AgentGuard v1](https://arxiv.org/abs/2612.36688v1)

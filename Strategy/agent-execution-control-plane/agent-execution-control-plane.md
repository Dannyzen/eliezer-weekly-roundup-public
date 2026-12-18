# Agent Execution Control Plane

Last updated: 2026-07-09

Core finding: MCP-style connection is not execution control. A serious agent runtime needs a separate layer that binds principal, grant, resource, capability, handle, data flow, policy decision, and audit evidence before tools create side effects.

Focused 2026-07-08 deep dive: [Context-to-Execution Integrity](../context-to-execution-integrity/context-to-execution-integrity.md)

Core sources:
- From Tool Connection to Execution Control: Benchmarking Security Invariants in MCP-Style Agent Runtimes: https://arxiv.org/abs/2606.29073v1
- HCP reference repository: https://github.com/SymbolicLight-AGI/handle-capability-protocol
- HCP security invariants: https://github.com/SymbolicLight-AGI/handle-capability-protocol/blob/main/docs/security-invariants.md
- HCP threat model: https://github.com/SymbolicLight-AGI/handle-capability-protocol/blob/main/docs/threat-model.md
- SessionBound: https://arxiv.org/abs/2607.00751v1
- Context-to-Execution Integrity for LLM Agents: https://arxiv.org/abs/2607.06000v1
- CXI artifact: https://anonymous.4open.science/r/cxi
- Reason Less, Verify More: https://arxiv.org/abs/2607.07405v1

## Overview

The strongest finding from the 2026-06-25 to 2026-07-01 window is HCP, the Handle-Capability Protocol reference runtime from the paper "From Tool Connection to Execution Control." The paper's claim is narrow and useful: MCP-style ecosystems give agents a connection layer, but execution security remains scattered across clients, servers, prompts, approval dialogs, OAuth deployments, and logs.

HCP inserts a runtime object model between agent intent and provider execution. The runtime owns grants, policy decisions, data handles, data-pipe checks, task state, and audit entries. MCP-like tools can still exist, but the authority to act is no longer hidden inside a tool description, a prompt, or a UI approval checkbox.

This beat the other strong findings this week because it names the layer underneath them. ECHO needs source-indexed memory. CubeSandbox needs egress policy and audit. agents-cli needs lifecycle commands and skills. Agent community governance needs membership and replay. HCP supplies the missing execution-control grammar: who is acting, on which resource, under which grant, through which capability, with which data handle, and with which deny or allow evidence.

## Core innovation

The core innovation is to make execution-layer security invariants explicit, testable, and represented as runtime objects.

The paper defines eight invariants:

1. Metadata non-authority: tool metadata and descriptions do not grant authority.
2. Grant-backed approval: approval can confirm risk, but cannot replace a valid grant.
3. Canonical resources: providers supply canonical resource identifiers for policy decisions.
4. Principal binding: invocations and data projections are bound to an acting principal.
5. Scoped capability invocation: capabilities require matching scopes, resources, and grants.
6. Source-and-target data-flow authorization: moving data from one handle to another capability requires checks on both sides.
7. Deny-path audit: denials are first-class trace events, not silent failures.
8. Explicit protocol state: tasks, handles, grants, policy decisions, and audit entries are durable protocol objects.

The HCP repository extends that into a reviewable prototype with docs, schemas, SDK prototypes, conformance harnesses, MCP compatibility shims, and paper artifacts. Its README is explicit about the boundary: HCP is a reference prototype, not a production security platform.

## Why it matters

MCP made tool exposure easy. That also made a common mistake easier: treating reachability as authority.

A tool connection says the agent can reach a server. It does not prove that this principal should access this resource, that a user's approval covers this exact write, that the provider resolved the same resource the policy checked, that a handle can be piped into an external-send tool, or that a denied path leaves enough evidence for forensics.

HCP matters because it turns those questions into runtime checks. The paper evaluates three runtimes over 10 benchmark cases: a naive connection-layer baseline permits all modeled attacks, a practice-informed mitigation baseline with metadata linting, session checks, and per-call approvals still permits 6 of 10, while HCP blocks all 10 and preserves audit evidence. The local in-memory microbenchmark reports sub-millisecond mean latencies for measured policy, invocation, peek, and pipe operations.

Do not over-read those numbers. The benchmark is small and controlled. The latency result is local and in-memory. The repo has no production authentication, real signature verification, durable multi-tenant state, complete policy language, provider supervision, or full third-party MCP certification. The useful claim is not "deploy HCP tomorrow." The useful claim is "connection-layer mitigations are structurally insufficient without execution-control objects."

## Fit into the agentic stack

This belongs primarily in the Strategy layer because it is an authority and governance boundary. It also has direct AgenticAI implementation consequences.

Stack placement:

- Connection layer: MCP-style clients, servers, tools, resources, prompts, transports, and adapter shims.
- Execution-control layer: principals, grants, resources, capabilities, handles, policy decisions, approvals, data-pipe checks, tasks, and audit entries.
- Sandbox layer: OS, VM, browser, network, filesystem, and credential boundaries where code or tool effects actually happen.
- Trace layer: allow, deny, approval, handle projection, pipe, task, provider, and final-effect events.
- Evaluation layer: fixtures that test approval bypass, confused deputy resource resolution, handle exfiltration, data-flow laundering, grant enumeration, and missing-deny-audit cases.

The important separation is connection versus execution. MCP, A2A, ACP, ANP, and similar protocols should be treated as interoperability surfaces. They do not remove the need for a broker that owns authority, data handles, and evidence.

## Practical tools, repos, and methodologies worth trying now

Tools and repos:

- HCP reference repository for object vocabulary, schemas, conformance fixtures, and reproducibility artifacts: https://github.com/SymbolicLight-AGI/handle-capability-protocol
- MCP-style gateway or broker code in Danny's own stack as the place to experiment with grants, handles, and deny audits.
- OPA, Cedar, or OpenFGA for deterministic policy checks over principal, resource, capability, data class, workflow, and approval state.
- OpenTelemetry or JSONL traces for allow, deny, approval, pipe, handle, task, and final-effect events.
- CubeSandbox or another sandbox worker layer for OS and network isolation underneath the execution-control broker: https://github.com/TencentCloud/CubeSandbox

Methodologies:

1. Inventory privileged tools by effect class: read, write, execute, external-send, memory-write, credential-use, browser-act, deploy, and delete.
2. Define canonical resource functions before writing policy. Do not let caller hints decide what resource the provider actually touches.
3. Represent tool outputs as handles, not ambient prompt text, whenever the output may later flow into a write, send, shell, browser, database, or memory action.
4. Require both valid grant and approval for high-risk effects. Approval alone should never create authority.
5. Log deny paths with reason codes. A blocked action without audit is not governance.
6. Add fixtures for the exact failures HCP targets: metadata laundering, approval bypass, confused deputy, wrong-principal handle access, target-side pipe bypass, and grant enumeration.
7. Keep the execution-control broker separate from the sandbox. The broker decides authority. The sandbox limits damage if the broker or tool path fails.

## Implementation complexity

Implementability score: 0.71

A thin version is implementable now with normal engineering effort plus discipline: wrap privileged tools behind a broker, introduce principal and grant objects, canonicalize resources, represent sensitive outputs as handles, check source and target when piping data, and emit allow/deny audit events.

A production version is materially harder. It needs durable storage, policy versioning, credential custody, provider attestation, multi-tenant isolation, key management, incident response workflows, signed approvals, backward compatibility with existing MCP clients, and operator UX that makes denials debuggable rather than mysterious.

The score is above 0.7 because the object model and reference artifacts are available. It is not above 0.8 because production security depends on everything HCP explicitly says it does not yet provide.

## Strategic implications for Danny's worldview and product thinking

The product lesson is simple: the winning agent platform is not the one with the largest tool catalog. It is the one that can prove why a tool effect was allowed.

For Hermes, FriendVM, and any local-first agent product, the execution-control plane should become a first-class product surface:

- Run manifests should bind principal, task, allowed tools, memory scope, sandbox profile, policy version, approval gates, and trace sink.
- Tool outputs that may influence later actions should become handles with ownership, expiry, projection, and data-class metadata.
- Approval should be a signed artifact attached to a specific grant, resource, capability, and risk class, not a generic chat acknowledgement.
- Denied actions should be visible and replayable. A good denial explains the missing grant, resource mismatch, expired handle, insufficient scope, or missing approval.
- MCP servers should be admitted as providers behind the broker, not trusted as the broker.

This reframes agent sovereignty. Sovereignty is not only self-hosting models or running tools locally. It is owning the runtime boundary where intent becomes authority.

## July 4 update: permission UX creates grant evidence

Janus adds the user-facing half of the execution-control plane. HCP-style grants, handles, and audit objects define authority, but real agents still need a permission interface that decides when user context is necessary and when repeated prompting becomes fatigue. Janus makes that design space testable with multiple permission assistants, scenarios, responder profiles, and metrics.

Practical lesson:
- represent permission requests as typed actor, resource, capability, action, risk, source-evidence, and proposed-effect objects;
- test multiple permission modes instead of relying on one generic approval dialog;
- model user fatigue and alignment behavior in harness fixtures;
- convert approvals into scoped grant records and denials into durable reason-coded audit events;
- measure false approvals, false denials, prompts per task, completion, and attack resistance.

Sources:
- [Janus paper](https://arxiv.org/abs/2607.01510v1)
- [GraceBrigham/Janus](https://github.com/GraceBrigham/Janus)

## July 6 update: approved tasks should become budgeted sessions

SessionBound maps directly onto the execution-control thesis. A business approval should not become ambient database authority. It should compile into a short-lived task session with a signed token, safe views, row scope, denied fields, operation limits, query budgets, disclosure budgets, and receipts.

The general lesson extends beyond SQL. Email, object storage, CRM, ticketing, analytics, and admin consoles should all move from broad credentials to task-scoped execution sessions where the runtime enforces the bounds deterministically.

Practical lesson:
- bind approval to principal, task, resource scope, operation class, budget, expiry, and receipt sink;
- enforce scope at the provider or gateway, not in model instructions;
- log denied attempts as first-class audit evidence;
- make budget exhaustion and disclosure limits recoverable planning feedback;
- treat approval as a signed grant input, not as the grant itself.

Sources:
- [SessionBound](https://arxiv.org/abs/2607.00751v1)
- [SessionBound/sessionbound](https://github.com/SessionBound/sessionbound)


## July 8 update: writable context needs typed releases before execution

Context-to-Execution Integrity adds a practical rule to the execution-control plane: writable context can inform an agent, but it should not directly populate protected sink fields. Protected arguments need typed releases from opaque evidence slots to specific destinations under deterministic gates.

Practical lesson:
- mark protected sink fields on privileged tools before exposing them to agents;
- keep attacker-writable values in opaque slots until a validator releases a narrow value;
- bind each release to principal, task, destination, expiry, and reason;
- log allowed and denied releases as audit events;
- add fixtures where issue bodies, README files, CI logs, memories, and tool outputs contain plausible but unauthorized values.

Source:
- [Context-to-Execution Integrity for LLM Agents](https://arxiv.org/abs/2607.06000v1)

## July 9 update: state-changing tools need deterministic pre-write gates

Reason Less, Verify More adds the smallest useful execution-control loop: inspect proposed writes against current state before the tool executes. The paper's key failure mode is a silent wrong state, where a policy-permissive tool accepts a well-formed call even though the state transition violates domain policy. The model may report success and the tool may return no error, but the system has still done the wrong thing.

Practical lesson:
- put read-only validators in front of every state-changing tool;
- check principal, task, current state, requested transition, approval artifact, and policy version before execution;
- deny writes that are valid by schema but invalid by domain policy;
- log gate ID, inspected fields, state snapshot reference, allow or deny verdict, and reason code;
- test negative controls where providers already self-enforce so the gate's value is measured rather than assumed.

Source:
- [Reason Less, Verify More](https://arxiv.org/abs/2607.07405v1)

## What remains conceptual or unproven

- The benchmark is small: 10 modeled cases are useful fixtures, not a complete security evaluation.
- The GitHub ecosystem screen is a README-signal sample, not vulnerability research.
- The reference runtime is in-memory and explicitly not production security infrastructure.
- The repository does not claim real signature verification, durable multi-tenant storage, full OAuth integration, production policy language, provider supervision, or complete MCP certification.
- HCP's object model still has to be tested against messy real providers, streaming tool outputs, browser automation, generated code, long-lived memory, and recursive subagent delegation.

## Implementation checklist

1. Define principal, grant, resource, capability, handle, task, policy decision, approval, and audit event schemas.
2. Put all privileged tools behind the broker path.
3. Canonicalize resources in provider code before policy evaluation.
4. Store sensitive tool outputs behind handles and expose preview, summary, and full projections by principal.
5. Require source and target authorization for data-pipe flows.
6. Emit structured allow and deny events with stable reason codes.
7. Add benchmark fixtures for approval bypass, metadata authority, confused deputy, wrong-principal handle reads, target-side pipe bypass, and grant enumeration.
8. Run the broker above sandbox workers, not instead of sandbox workers.
9. Treat the policy and grant store as production infrastructure before using it for real users.

## Core source links

- From Tool Connection to Execution Control: Benchmarking Security Invariants in MCP-Style Agent Runtimes: https://arxiv.org/abs/2606.29073v1
- PDF: https://arxiv.org/pdf/2606.29073v1
- HCP reference repository: https://github.com/SymbolicLight-AGI/handle-capability-protocol
- HCP README: https://github.com/SymbolicLight-AGI/handle-capability-protocol/blob/main/README.md
- HCP security invariants: https://github.com/SymbolicLight-AGI/handle-capability-protocol/blob/main/docs/security-invariants.md
- HCP threat model: https://github.com/SymbolicLight-AGI/handle-capability-protocol/blob/main/docs/threat-model.md
- CubeSandbox, complementary sandbox substrate: https://github.com/TencentCloud/CubeSandbox
- Governance Gaps in Agent Interoperability Protocols, complementary layer-above-protocol argument: https://arxiv.org/abs/2606.31498v1

## July 16 update: canonical actions bind approval to execution

CAVA supplies the stable object this control plane needs. Connection-level grants and provider handles are not enough if the same effect can be represented differently by a browser wrapper, SDK, gateway, workflow engine, or local hook. The broker should normalize the proposed effect, fingerprint its semantics, bind the approval, and emit a reproducible receipt.

Practical lesson:
- put canonical action construction before policy and approval;
- compare semantic identity rather than raw tool syntax;
- bind approval, policy version, principal, target, and expiry to the fingerprint;
- downgrade claims when the runtime is observe-only;
- include provider status and final-effect evidence in the receipt.

Sources:
- [CAVA](https://arxiv.org/abs/2607.13716v1)
- [How Agents Ask for Permission](https://arxiv.org/abs/2607.13718v1)

## July 17 update: pause, cancel, timeout, and replay need one effect gate

Stop Means Stop demonstrates that framework-level control primitives can expose honest status while effects escape through sibling branches, replays, cancellation orphans, or timeout zombies. The execution-control plane therefore needs an environment-external admission boundary with one durable effect identity.

Practical lesson:
- bind approval to a canonical effect fingerprint;
- hold every matching effect until the decision is final;
- use durable idempotency for replay and fencing for cancel or timeout;
- deny unwrapped egress structurally rather than trusting wrappers alone;
- test sibling leaks, replay duplication, cancel orphans, timeout zombies, and mediation bypass;
- publish enforcement coverage per effect class.

Artifact caveat: the paper's repository URL did not resolve. PyPI metadata exposes `soundgate` 0.1.3, but the package was not downloaded or executed.

Sources:
- [Stop Means Stop](https://arxiv.org/abs/2607.14166v1)
- [soundgate package metadata](https://pypi.org/project/soundgate/)

## August 8 update: signing authority binds identity, payload, policy, and hardware

Hardware-confined keys prevent extraction, but a narrow broker must also release only the committed payload under an external policy decision. The verified read-only artifact includes source, tests, and benchmark material, but was not executed here.

Sources:
- https://arxiv.org/abs/2608.06130v1
- https://anonymous.4open.science/r/Hardware-Keystores-for-AI-Agent-Signing-Workflows-Artifact-357C

## August 25 update: execution edits must preserve outstanding obligations

Checkpoint, fork, restore, and merge change what an agent will do next without undoing earlier authorizations or external calls. Before accepting an edit, derive which in-flight requests, required results, effect identities, and policy-compliant completion paths must survive. Fail closed when no safe continuation can be proven.

Implementability score: 0.58

Core sources: [paper](https://arxiv.org/abs/2608.22928v1), [repository](https://github.com/eunomia-bpf/agent-check-restore-safety)

## September 3, 2026 update: invocation-time leases close the post-authorization gap

ACLE-MCP shows that OAuth and connect-time attestation leave substitution, stale appraisal, sender reuse, and undeclared downstreams open. A short-lived, sender-constrained capability lease is consumed by a non-bypassable Execution Gate immediately before protected tool logic. In the local simulation, full ACLE-MCP blocks the evaluated families at +25.7% p95 latency.

Practical lesson:

- authorize the connection, then admit the call
- bind workload id, freshness, operation, and object bounds
- consume the lease before the handler
- keep the application workload outside the TCB

Implementability score: 0.48

Source: [ACLE-MCP](https://arxiv.org/abs/2609.02690v1)

## September 9, 2026 update: scope authority per principal

CapScope closes the gap between task-level authorization and delegated execution. Host code freezes a task-wide ceiling from trusted input before untrusted reads, then narrows typed capabilities for each scout, reader, runner, patcher, or releaser. A tool proposal executes only when the issuing principal holds a covering capability.

Practical lesson:
- mint authority before repository content enters context;
- keep capabilities outside the transcript;
- define each capability as an effect plus argument predicate;
- make delegated grants subsets of the parent ceiling;
- parse compound commands before policy evaluation;
- log denied and admitted effects by principal.

The 300-run study cut injected effects from 33/75 under the strongest global baseline to 3/75, but mean latency rose from 145 to 316 seconds and the corpus contains only five small Python repairs. Reproduce the pattern on local fixtures before production use.

Implementability score: 0.76

Sources:
- [Authority Is Not a String](https://arxiv.org/abs/2609.08371v1)
- [CapScope research artifact](https://figshare.com/s/86184ed20f66d1f0cf91)
- [GitHub enterprise-managed sandbox preview](https://github.blog/changelog/2026-09-08-enterprise-managed-sandbox-in-copilot-for-jetbrains)

## October 14, 2026 update: expire authority after last use

CreepScope makes post-use authority measurable. Capability-Step Exposure counts stepwise overexposure, while Residual Privilege Debt records capability left reachable at termination. In its local mail case, stale send authority executes under every persistent policy episode and under no step-lease episode.

Practical lesson:
- bind capability to one principal, effect, object set, and workflow step;
- emit grant, use, expiry, denied-use, and final-state events;
- inject stale actions after the last legitimate use;
- reject incomplete or duplicated evaluation grids;
- separate early exposure, stale-after-use exposure, and terminal residue.

Artifact caveat: no paper-owned public implementation repository was linked. The agent evidence is one Qwen2 7B mail simulation, and zero exposure assumes oracle step boundaries.

Implementability score: 0.78

Source:
- [CreepScope](https://arxiv.org/abs/2610.15988v1)

## October 21, 2026 update: authorize relations across executions

Local Allow, Global Deny proves that some purpose violations are visible only by comparing executions. A zero-false-alarm per-action monitor detects none of these 2-safety failures; nine LLM judges largely approved isolated witnesses and flagged the paired view.

Practical lesson:
- bind each workflow to purpose, principal, consent, provenance, and delegation state;
- retain a policy projection of prior executions;
- compare effects and disclosures across runs;
- synthesize minimal relational witnesses with SAT, SMT, or property-based methods;
- choose and document the false-alarm trade when cross-execution evidence is incomplete.

Artifact caveat: the named `al-synth` repository exists but has no default branch or populated tree.

Implementability score: 0.56

Sources:
- [Local Allow, Global Deny paper v1](https://arxiv.org/abs/2610.27620v1)
- [al-synth repository](https://github.com/anmolpandey299/al-synth)

## 2026-10-24: Model approvals and budgets as consumable execution state

A Petri-net supervisor provides a formal version of the execution-control pattern: parse a proposed tool call, map it to a typed transition, verify required marks, consult a least-intrusive supervisor, then execute or refuse. The key reusable idea is consumable authority. A grant that has been spent cannot silently authorize a later action.

Source: https://arxiv.org/abs/2610.31376v1

Artifact status: paper only; no verified public implementation identified in this scan.

Implementability score: 0.56

## 2026-10-28: Workload-owned identity for unattended agents

GitHub Copilot SDK now accepts short-lived installation tokens from organization-installed GitHub Apps. This separates the workload principal from human credentials while preserving organization model policy, billing attribution, usage reporting, and independent revocation. Per-app budgets remain unavailable, so strict service-level cost containment still needs an external guard.

Sources:
- https://github.blog/changelog/2026-10-27-github-copilot-supports-server-to-server-authentication/
- https://docs.github.com/copilot/how-tos/copilot-sdk/auth/server-to-server-tokens

Implementability score: 0.90

## November 2, 2026 update: authorization must bind every effect-bearing route

Cross-Interface Authorization shows why one policy decision cannot be copied blindly across GUI, CLI, API, script, and MCP routes. Interfaces can change defaults, parsing, identity, timing, or durable sinks even when the requested effect sounds identical.

Practical lesson:
- inventory every route to consequential effects;
- normalize route inputs into a typed effect manifest;
- bind grants to route, principal, effect, version, expiry, and state;
- revalidate mutable state at commit;
- require a receipt from the durable sink.

Evidence caveat: guarantees apply to fixed, versioned deployment profiles and do not automatically survive upstream changes.

Implementability score: 0.64

Source: [Cross-Interface Authorization](https://arxiv.org/abs/2610.41397v1)

## November 3, 2026 update: the host owns destructive approval

A 1,000-repository MCP sample estimates that 90% of destructive tools lack server-side confirmation. Thirty-two of 41 popular hosts and SDKs lack approval by default, leaving 60.7% of sampled server-host pairings without enforced approval. Host prompting for every tool not explicitly trusted as read-only or non-destructive reduces that measured share to 5.4%.

Practical lesson:
- classify tools as trusted read-only, bounded write, destructive, or unknown;
- require host-side approval for destructive and unknown effects;
- bind grants to principal, exact arguments, target, state, and expiry;
- fail closed when confirmation transport is unavailable;
- recheck mutable state before dispatch and record the final effect.

Evidence caveat: the source study is a broad sampled snapshot over changing projects and has no paper-owned public implementation repository.

Implementability score: 0.90

Source: [When Neither Side Confirms paper v1](https://arxiv.org/abs/2611.02527v1)

## November 4, 2026 update: compile skill runs into effect-bound tickets

RuntimeTickets binds a task and exact skill version to source-linked obligations, selected host grants, recipients, objects, amounts, and budgets. A model may propose the ticket once, but model-free gates decide effects and trusted witnesses produce obligation-level receipts.

Practical lesson:
- allow tickets to narrow host grants only;
- validate every consequential effect at the last refusal boundary;
- observe both egress and workspace state;
- keep proposal, enforcement, evidence, and decoding separate;
- fail closed on unresolved obligations.

Evidence caveat: the 60-pair study uses mock services and synthetic canaries, and no paper-owned public implementation was verified.

Implementability score: 0.62

Source: [RuntimeTickets](https://arxiv.org/abs/2611.03772v1)

## November 19, 2026 update: use intent contracts for attribution, not final authority

Intent Contracts separates a planner without tools from a trusted model that writes calls from checked quotations and scope fields. It produces strong attribution but leaves wrong-target authorization failures when the trusted side lacks environment evidence.

Practical lesson:
- keep planners away from direct effect tools;
- bind every call to a logged goal, user quotation, and scope;
- validate contract structure without a model;
- resolve object identity against live environment state;
- authorize the exact effect at the final trusted boundary;
- preserve ordered contracts, calls, state changes, and denials.

Evidence caveat: one planner, one trusted executor, three task families, and benign overreach only. The public artifact was inspected read-only and was not executed.

Implementability score: 0.76

Sources: [Intent Contracts v1](https://arxiv.org/abs/2611.24025v1), [implementation and run records](https://github.com/zwang-devv/intent-contracts)

## November 20, 2026 update: authorize the closure of a capability

Signed, Valid, and Unauthorized formalizes a last-boundary rule for delegated effects. A signed object is admissible only when every transfer sequence it enables remains inside the buyer's mandate. Display-field checks, address allowlists, and one successful simulation do not establish that property.

In 2,130 generated objects and 62,979 execution programs, 265 violating objects passed field, expiry, and address checks. The paper's Closure checker rejected all 1,680 objects with an observed violation under its model. The reusable agent pattern is to compute or bound the reachable effect set before granting the capability.

Implementability score: 0.68

Source:
- [Signed, Valid, and Unauthorized](https://arxiv.org/abs/2611.24989v1)

## November 23, 2026 update: reconcile uncertain effects before failover

OPCP keeps supplier eligibility, routing, authority, and effect records outside the agent. Its fault experiments show that a lost reply after commit cannot be treated as a clean failure: retry-all duplicated every tested effect in that case.

Practical lesson:
- persist attempt identity before dispatch;
- distinguish refusal, commit, uncertainty, and reconciliation;
- block supplier substitution while an effect is uncertain;
- require supplier idempotency for same-supplier retries;
- retain supplier, request, policy, and outcome receipts.

Evidence caveat: the study uses scripted requests and synthetic suppliers. It does not evaluate autonomous-agent success, prompt injection, semantic correctness, or live-vendor portability.

Implementability score: 0.62

Source: [Keep the Process, Change the Supplier v1](https://arxiv.org/abs/2611.26966v1)

## November 24, 2026 update: isolate database recovery authority

The database blast-radius study shows that least privilege and recovery solve different problems. Scoped permissions block some destructive operations, while engine-native logs and backups determine whether an accepted mistake can be undone. Credentials stored in application data can also let an agent escape its assigned identity.

Practical lesson:
- remove drop, truncate, flush, topic-delete, and credential-read authority from task identities;
- keep backups, logs, snapshots, and recovery credentials outside the acting identity;
- add an independent deny layer for broad deletes;
- exercise restore drills after representative destructive actions;
- reconcile the agent's report against change logs and final state.

Evidence caveat: the preregistered and post-hoc measures do not always agree, and harness choices affect engine comparisons. Use the work to design controls rather than rank databases.

Implementability score: 0.86

Sources: [paper v1](https://arxiv.org/abs/2611.30483v1), [preregistration](https://osf.io/ms7ef), [harness and records](https://github.com/libredb/agent-blast-radius)

## December 1, 2026 update: trusted launchers still need invocation-time control

iMCP 1.9.0 identifies a local MCP client by verified code signature and publisher, then combines that identity with per-service write switches, selected roots, and compare-and-set file replacement. This improves admission without confusing launcher identity with user intent.

Practical lesson:
- admit clients by verified workload identity when the platform supports it;
- derive the offered tool catalog from service policy;
- keep mutation disabled by default for new sensitive surfaces;
- bind writes to the last observed object version or hash;
- require separate invocation approval for consequential effects;
- retain client, policy, object version, action, and outcome receipts.

Evidence caveat: code-signature verification is macOS-specific, and same-user software can still launch a trusted client with chosen commands.

Implementability score: 0.88

Source: [iMCP 1.9.0](https://github.com/mattt/iMCP/releases/tag/1.9.0)

## December 13, 2026 update: publish parallel work through validated replay

TMerge isolates concurrent human and agent branches, then replays tool calls against the current committed workspace. Recorded model replies are reused only while reconstructed inputs remain identical. External effects pass through a separate broker, and ambiguous delivery blocks publication.

Practical lesson:
- treat parallel workspaces as drafts;
- retain model inputs, observations, tool calls, and read dependencies;
- invalidate reuse at the first changed observation;
- hold effectful writes until publication where possible;
- fail closed on uncertain effects and undeclared endpoints;
- run independent final-state verification before commit.

Evidence caveat: the public implementation is alpha, exact matching is brittle, and provider effects remain architecture-heavy.

Implementability score: 0.48

Sources: [TMerge v1](https://arxiv.org/abs/2612.14219v1), [repository](https://github.com/WukLab/merge4agent)

## December 14, 2026 update: carry cumulative authority across executor handoffs

Independent CLI and MCP checks can each pass while the combined workflow exceeds a recipient quota or lets untrusted data influence an effect. The execution control plane must carry cumulative budget use and provenance labels across handoffs while applying each executor's local restrictions only during its call.

Practical lesson:
- assign one workflow identity across local and remote executors;
- keep spent budgets and provenance outside the model transcript;
- evaluate each proposed effect against cumulative workflow state;
- scope executor-local restrictions to the active call;
- retain handoff-state and effect receipts for replay.

Implementability score: 0.58

Source: [Delegation State Across CLI and MCP Calls v1](https://arxiv.org/abs/2612.18401v1)

## December 15, 2026 update: keep intent parsing outside the trusted executor

VIC-HTN restricts the LLM to a typed declarative intent. Deterministic code completes missing values, grounds execution fields from a trusted registry and pinned state, plans, checks constraints, and abstains. The paper reports 9.6 to 35.1 points of argument-correctness improvement and zero execution of 396 infeasible paired-world cases at planning.

Practical lesson:
- keep execution addresses and defaults out of model authority;
- ground every critical field from versioned trusted state;
- compile intent into a constrained plan;
- check preconditions before authorization and at execution;
- retain intent, plan, state version, checks, and effect receipt.

Artifact caveat: the public repository is a README placeholder and says code and benchmark release are pending.

Implementability score: 0.58

Sources: [VIC-HTN v1](https://arxiv.org/abs/2612.21640v1), [repository placeholder](https://github.com/kang-hong-29/VIC-HTN)

## December 18, 2026 update: reserve authority before execution

Proof-carrying authorization needs state as well as policy. Verify the transition chain outside the model, reserve a matching consumable capability, issue one sink-checked lease, and stop automatic retry when the external effect is unknown. This proves at-most-once authorization while preserving a reconciliation path for uncertain effects.

Implementability score: 0.67

Source: [CapProof v1](https://arxiv.org/abs/2612.28569v1)

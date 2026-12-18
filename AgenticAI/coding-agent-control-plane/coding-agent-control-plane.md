# Coding Agent Control Plane

Last updated: 2026-08-03

Coding-agent control planes are the missing governance layer between repo-local agent instructions and real file or shell authority.

## Core thesis

Agent rules files are not comments. They are executable-adjacent configuration that changes how an autonomous system reads, writes, tests, and invokes tools inside a repository. Treating those files as informal Markdown is now unsafe.

A serious coding-agent stack should manage agent configuration like a supply-chain object:
- canonical source definition
- content hash
- lockfile
- target-client compilation
- explicit permission profile
- policy checks before action
- drift detection
- trace evidence
- replayable conformance tests

## Why this topic now

The 2026-06-26 scan surfaced [A Deterministic Control Plane for LLM Coding Agents](https://arxiv.org/abs/2606.26924v1), which studied 10,008 public GitHub repositories and 6,145 agent configuration files. Its key empirical finding is that agent configs propagate as undeclared shared components: 10.1% exact SHA-256 duplicates across independent repositories, 75.5% of clone pairs crossing organizational boundaries, rare revision, and almost no explicit permission boundaries.

That makes agent configuration a supply-chain surface. If a repo imports a GitHub Action, a package, or a Terraform module, teams know to check provenance and permissions. If a repo imports a copied agent rules file, most teams treat it as prose. That gap is now too large.

## Control-plane primitives

### 1. Canonical definition

Keep one canonical agent definition for a repo or product surface. Compile it into client-specific forms for Cursor, Claude Code, Copilot, OpenHands, Codex, IDE files, or custom harnesses.

### 2. Content addressing

Hash the canonical definition and compiled target files. Store the active hash in a lockfile. Log the hash with every agent run.

### 3. Permission profile

Declare allowed file scopes, shell commands, network access, memory writes, external sends, and approval requirements. Do not rely on instruction prose to imply permissions.

### 4. Policy gate

Route side-effecting actions through a deterministic policy layer such as Cedar, OPA, or a custom broker. The model can propose. The control plane decides.

### 5. Drift detection

Fail CI or require review when compiled target files drift from the canonical definition, when copied configs lack provenance, or when permissions change without review.

### 6. Trace binding

Record agent config hash, target client, permission profile, policy version, allowed tools, denied tools, touched files, and test evidence in the trajectory.

## Practical implementation path

1. Inventory all repo-local agent instruction files: `AGENTS.md`, `.cursor/rules`, Claude Code instructions, Copilot instructions, OpenHands config, and custom skill files.
2. Add a canonical `agent-control-plane.yaml` or equivalent typed source.
3. Generate client-specific files from that canonical source.
4. Hash generated outputs and store a lockfile.
5. Add CI that fails on ungenerated drift or missing permission declarations.
6. Add trace fields for config hash, permission profile, policy version, and target client.
7. Put one privileged action path behind a deterministic policy gate.
8. Add conformance tests for blocked commands, write-scope violations, missing tests, and stale config hashes.

## Tools, repos, and methodologies worth exploring

- Cedar or OPA for deterministic action policy
- OpenTelemetry for config-hash and policy-verdict spans
- SLSA-style provenance ideas for agent config packages
- git hooks or CI workflows for drift detection
- config compilers that generate client-specific instruction files
- replay packs tying requirement, file, test, and policy verdict
- static scanners for copied agent config and embedded prompt-injection patterns

## Implementability score

0.64

A useful first version is straightforward: inventory, hash, generate, lint, trace, and gate one high-risk action. A mature version is harder because agent clients have inconsistent instruction formats and inconsistent runtime permission controls.

## Core source links

- A Deterministic Control Plane for LLM Coding Agents: https://arxiv.org/abs/2606.26924v1
- Autoformalization of Agent Instructions into Policy-as-Code: https://arxiv.org/abs/2606.26649v1
- Sondera Harness Python: https://github.com/sondera-ai/sondera-harness-python

## June 29 update: repository outcomes are part of the coding-agent control plane

Govern the Repository, Not the Agent and NOVA extend this topic from configuration governance into outcome governance. The control plane should not only know which rules file guided the agent. It should know whether agent work increased repository friction, whether architecture mutations passed verifier cascades, and whether failed attempts became reusable diagnostics.

Practical lesson:
- attach agent run ID, config hash, policy profile, and verifier version to pull requests;
- track merge delay, review churn, CI retries, conflicts, rollbacks, and post-merge defects by repository and component;
- require verifier cascades for architecture-changing patches;
- store proposal, diagnostics, metric delta, promotion decision, and human override in the trajectory;
- expand autonomy only where repository-level outcomes justify it.

Sources:
- [Govern the Repository, Not the Agent](https://arxiv.org/abs/2606.28235v1)
- [NOVA](https://arxiv.org/abs/2606.27243v2)

## July 6 update: coding chats need regression gates and constrained substrates

Regression Accumulation and Steerability via constraints extend this topic from repo-config governance into turn-by-turn coding authority. A coding-agent session creates commitments. Later turns should not be accepted unless they preserve earlier behavior. A coding-agent workspace also needs substrate constraints so the agent has fewer unsafe paths and reviewers have better evidence.

Practical lesson:
- store accepted requirements as session contracts;
- convert prior requirements into replayable tests, assertions, or invariants;
- run old and new checks on every later turn, then rollback and retry on regression;
- treat cross-turn conflict as a first-class failure label;
- default coding agents into constrained file, network, dependency, and command surfaces;
- expose local docs, architecture rules, and code maps to reviewer agents.

Sources:
- [Regression Accumulation in Multi-Turn LLM Programming Conversations](https://arxiv.org/abs/2607.01855v1)
- [Steerability via constraints](https://arxiv.org/abs/2607.02389v1)

## July 17 update: package installation needs exact artifact admission

Setup Complete, Now You Are Compromised extends the coding-agent control plane below rules files and commands. Documentation can propose dependencies, but the runtime should resolve exact package identity, registry origin, version policy, lockfile state, and known risk before any installer runs.

Practical lesson:
- intercept `pip`, `uv`, `npm`, `cargo`, and system-package commands before execution;
- resolve namespace, publisher, registry, version, lockfile, and vulnerability policy;
- reject alternate sources unless a reviewed policy allows them;
- treat install-then-flag as a compromise, not a detection;
- store instruction source, resolved artifact, policy verdict, command, and effect evidence under one install ID.

Artifact caveat: the repository URL printed in the paper did not resolve during the scan, so the deterministic gate is an implementation pattern rather than a reproduced package.

Source:
- [Setup Complete, Now You Are Compromised](https://arxiv.org/abs/2607.15143v1)

## July 21 update: passing tests do not prove an agent tested its diff

Test Coverage Analysis of Agentic Pull Requests adds a release gate below test success. The control plane should prove that the agent's changed executable lines were exercised and identify whether that evidence came from existing tests or tests the agent added.

Practical lesson:
- compute base-to-head executable-line changes;
- map normal coverage output back to the diff;
- require stronger review for uncovered error handling, auth, persistence, and side-effect paths;
- record coverage provenance and uncovered syntax classes under the agent run and pull request;
- follow line coverage with branch, assertion-quality, or mutation evidence where risk justifies it.

Evidence caveat: the coverage subset is limited to merged repositories that built and instrumented successfully, the Java subset skews smaller than the source population, and line coverage is not behavioral correctness. The replication repository is populated and tagged, but GitHub exposes no license metadata.

Sources:
- [Test Coverage Analysis of Agentic Pull Requests](https://arxiv.org/abs/2607.18057v1)
- [SageSELab replication repository](https://github.com/SageSELab/Agentic-Pull-Request-Test-Coverage)
- [Zenodo 1.0.0](https://doi.org/10.5281/zenodo.21419686)

## July 25 update: local coding needs exact governed-data artifacts

RRBench moves local-first coding from a privacy claim to a measurable release contract. Its 20 tasks create 102 variables from longitudinal cohort data, and deterministic table comparison exposes incomplete or wrong transformations even when generated code looks plausible.

Practical lesson:
- keep source data, model traffic, generated code, output tables, and verifier evidence inside the governed boundary;
- bind task definition, source digest, model, agent config, code digest, output digest, and score;
- compare local models on fixed hardware, prompts, budgets, and agent settings;
- grade exact variables and representative downstream analyses;
- promote task-model pairs, not blanket model reputations.

Artifact caveat: the MIT repository is populated and testable, but faithful use requires Ubuntu, R, Python dependencies, and authorized access to the protected source data. It was inspected read-only.

Sources:
- [Agentic coding without the cloud](https://arxiv.org/abs/2607.21482v1)
- [UCL-ARC/RRBench](https://github.com/UCL-ARC/RRBench)

## July 26 update: real-work fixtures need isolated grader authority

WorkBuddy Bench and IssueTrojanBench expose opposite sides of issue-shaped work. Realistic requests improve evaluation, but issue text, comments, PDFs, websites, and source comments cannot inherit execution authority from the task channel.

Practical lesson:
- package realistic tasks with isolated workspaces and post-episode graders;
- apply baseline and oracle admission checks before fixtures enter the suite;
- classify every issue-derived field by source and allowed use;
- deny package, network, secret, hook, and persistence effects unless a task manifest grants them;
- bind task, evidence class, action, policy verdict, effect, and grader result in one trajectory.

Artifact caveats: WorkBuddy Bench uses a custom Tencent license with an EU-use limitation. IssueTrojanBench contains adversarial payloads and should only be evaluated in isolated infrastructure.

Sources:
- [Tencent WorkBuddy Bench](https://arxiv.org/abs/2607.20911v1)
- [WorkBuddy Bench repository](https://github.com/Tencent/workbuddy-bench)
- [IssueTrojanBench](https://arxiv.org/abs/2607.20759v1)
- [IssueTrojanBench artifact](https://doi.org/10.5281/zenodo.19245678)

## July 28 update: verifier evidence must name the code state

Looping Is Not Reliability makes revision evidence stateful. A test result certifies one candidate under one fixture, verifier, and environment. Any revision invalidates that evidence until fresh verification runs.

Practical lesson:
- hash candidates before verification;
- bind diagnostics and tests to code, fixtures, verifier, and environment identity;
- preserve the last verified checkpoint before further revision;
- require fresh completion certification after state changes;
- report discovery, preservation, certification, competence, and liveness separately.

Evidence caveat: the controlled function-level results are strong, but the 24-bug repository experiments show floor effects and no Holm-significant component effects. No exact public reference-implementation URL was exposed on the primary pages.

Source:
- [Looping Is Not Reliability](https://arxiv.org/abs/2607.24604v1)

## July 29 update: formal specifications need implementation-grounded admission

Specula extends coding-agent control from tests and diffs into formal models. The agent may generate TLA+ models and invariants, but the control plane admits findings only after model checking, trace validation against the implementation, and code-level replay.

Practical lesson:
- bind source revision, model, harness, specification, invariant, trace, counterexample, and reproduction;
- reject formal models that fail code-trace validation;
- require counterexamples to reproduce against an isolated target copy;
- preserve the reported, confirmed, and fixed subsets instead of collapsing every discovered bug into one number;
- keep generated target changes separate from the original checkout.

Sources:
- [Specula](https://arxiv.org/abs/2607.25333v1)
- [specula-org/Specula](https://github.com/specula-org/Specula)

## August 3 update: evidence should gate mutation and bound repair

ECLoop and AuditCoder add two concrete execution surfaces to the coding-agent control plane. ECLoop compiles repository evidence requirements and postpones unsupported edits. AuditCoder gives commitments, owned code, checks, and repair history stable responsibility IDs, then freezes unaffected regions during repair.

Practical lesson:
- compile issue-specific evidence conditions before writes;
- route observations into typed trajectory events;
- require action-specific evidence before mutation or submission;
- bind task nodes to code ownership, dependencies, checks, and provenance;
- permit repair only for a supported node or branch;
- abstain when evidence cannot justify a boundary.

Artifact caveat: ECLoop exposes no dedicated public implementation on its primary pages. AuditCoder's MIT repository is populated and documents a hardened container boundary, but it was inspected read-only and not executed.

Sources:
- [ECLoop](https://arxiv.org/abs/2607.28815v1)
- [AuditCoder](https://arxiv.org/abs/2607.29529v1)
- [puppet0x3f/AuditCoder](https://github.com/puppet0x3f/AuditCoder)

## August 4 update: shared workspaces need mutation events

SWE-Touch shows why a coding-agent control plane cannot treat the checkout as private agent state. User-attributed repository changes appear in 59.0 percent of analyzed SWE-chat sessions, while controlled Counter-Edits reduce average resolution by 7.7 percentage points and remain in 63.3 percent of failed runs.

The control-plane primitive is an external-mutation event bound to revision, actor, touched region, and affected validations. A stale plan must lose write authority until the agent re-reads, reconciles the conflict, and reruns targeted checks.

Source: https://arxiv.org/abs/2608.02499v1


## August 6 update: scout, verify, then route the fixer

SuperScout changes coding-agent control from issue-text model choice to scout-conditioned spend. A 7B searcher explores the repository, emits a structured handoff, sandbox-verifies reproduction claims, strips false claims, and only then routes among frontier fixers. On SWE-bench Pro Python-266 it matches the best solo solve rate at about one fifth matched cost per solve. The public artifact set includes the gate, frozen router, receipts, and contamination blocklist.

Practical lesson:
- scout before fixer selection;
- require verified reproduction claims in the handoff;
- strip failed claims before the fixer context is built;
- keep paired solo and routed receipts for cost and solve rate;
- admit new fixers as backends without retraining the router.

Sources:
- [Scrouting / SuperScout](https://arxiv.org/abs/2608.04804v1)
- [TransformerOptimus/superscout](https://github.com/TransformerOptimus/superscout)
- [SuperScout-7B](https://huggingface.co/SuperAGI/SuperScout-7B)

## August 9 update: planning portability must be tested across scaffolds

DCAS separates planner, executor, and CLI scaffold through a backend-substitution layer. Four fine-tuned models each degraded on at least one non-training scaffold. Planning-aware fine-tuning on 576 retained trajectories then improved unseen-scaffold SWE-bench performance by 3.4 points on OpenCode and 7.0 points on mini-swe-agent.

Practical lesson:
- bind every score to model, planner, scaffold, version, protocol, tool schema, and turn budget;
- test at least one non-training scaffold before calling a capability portable;
- preserve explicit plans as first-class artifacts;
- test planner-executor calibration instead of routing only by model rank;
- treat protocol incompatibility and harness deadlocks as evaluation failures, not missing scores.

Artifacts: the Zenodo replication package and Hugging Face trajectory dataset resolved read-only. They were not downloaded or executed.

Sources:
- [DCAS](https://arxiv.org/abs/2608.06113v1)
- [DCAS replication package](https://zenodo.org/records/19930073)
- [DCAS trajectory dataset](https://huggingface.co/datasets/kishanthan/dcas_glm4.7_distill)

## August 10 update: deterministic drift signals should gate LLM advice

LivePlan separates judgment from advice. A deterministic monitor detects skipped phases, repetition, stagnation, and plan deviation, then invokes an advisor only after a signal fires. The paper reports 9.9 percent average resolution gain, up to 15.2 percent, with low added cost.

Practical lesson:
- model localize, reproduce, patch, and validate as explicit runtime phases;
- encode blocking and advisory drift signals separately;
- invoke an advisor only after deterministic evidence fires;
- request one bounded next step instead of replacing the whole plan;
- preserve signal, state, advice, action, patch result, and regression outcome;
- turn harmful or missed interventions into replay fixtures.

Artifact caveat: no exact public LivePlan repository was verified. The control pattern is directly implementable from ordinary trajectory events, but the reported gains still need local reproduction.

Source:
- [LivePlan](https://arxiv.org/abs/2608.06701v1)

## August 11 update: deterministic review stages bound agent freedom

OpenCodeReview combines deterministic dispatch, bounded investigation, and independent falsification. The paper reports higher SEM-F1 with 5 to 15 times fewer tokens.

Practical lesson:
- make file coverage and rule selection deterministic;
- isolate review bundles;
- keep the reflector independent;
- release on precision, recall, position, cost, and latency.

Sources: [paper](https://arxiv.org/abs/2608.09290v1), [repository](https://github.com/alibaba/open-code-review)


## August 22 update: agent-facing documentation is executable context

A behavior-grounded study of 557 coding-agent sessions and 33,097 agentic pull requests found that agent instructions and working notes accounted for 60.5 percent of documentation interactions. Classical technical documentation accounted for 10.6 percent and API references 1.3 percent. The coding-agent control plane should therefore govern the files agents actually consult, not only human-facing docs.

Practical lesson:
- inventory `AGENTS.md`, scoped instructions, plans, notes, and verification logs as separate runtime artifact classes;
- bind each artifact to owner, path scope, precedence, revision, and freshness;
- preserve documentation reads and writes in task trajectories;
- test contradictory, stale, and missing instruction cases;
- score documentation changes by terminal task outcome rather than retrieval frequency alone.

Evidence caveat: the paper reports a released extraction pipeline, but no exact paper-owned repository was resolved in this read-only scan.

Source:
- [Agent-Friendly Documentation](https://arxiv.org/abs/2608.20195v1)

## August 23 update: dependency updates need executable client evidence

BreakGuard extracts real client call sites, generates tests for those interactions, and runs the tests against old and proposed dependency versions. It detected 27 of 89 real Java breaking changes, with stronger coverage for crash-type failures than behavioral changes.

Practical lesson:
- require agent-assisted upgrades to inventory client call sites;
- generate and retain differential compatibility tests;
- run old and new versions in isolated, source-bound environments;
- combine LLM-generated tests with static API checks and behavioral fixtures;
- block release when evidence is missing, not only when a generated test fails.

Artifact status: the Zenodo record and public prototype were inspected read-only. The 4.9 GB replication package was not downloaded.

Sources:
- [BreakGuard](https://arxiv.org/abs/2608.20167v1)
- [BreakGuard Zenodo record](https://zenodo.org/records/22016493)
- [BreakGuard prototype](https://github.com/CuriousBeing1508/LLMBreakGuard)

## September 4, 2026 update: functional success is not reviewer acceptance

SWE-Gate adds a second executable oracle derived from real pull-request review comments. Across 303 instances from 75 Python repositories, 221 of 644 functionally successful repairs fail the constraint suite (34.3% hidden-failure rate). GPT-5.5 reaches 74.9% FSR and 52.8% JSR. Providing the constraint text raises joint success and CFR; it does not raise functional success.

Practical lesson:

- keep separate functional and constraint tests, plus a non-compliant reference patch
- report FSR, CFR, JSR, and hidden-failure rate
- feed the review constraint as task input while hiding the constraint tests
- treat dual-oracle acceptance as part of the coding-agent control plane, not a SWE-bench footnote

The public repository is populated (303 instances, Docker contexts, encoded predictions). 48 instances lack optional `validation_matrix.json`. Do not clone or execute it from research crons.

Implementability score: 0.74

Sources:

- [SWE-Gate](https://arxiv.org/abs/2609.04167v1)
- [DeepSoftwareAnalytics/SWE-Gate](https://github.com/DeepSoftwareAnalytics/SWE-Gate)
## September 5, 2026 update: historical-patch similarity is a contamination oracle

PatchBench shows that repository-level agent scaffolds raise memorized-patch rates from 11% in a local-context LLM setting to 25%. 81% of Codex + GPT-5.6 Sol patches still edit the crash stack. Coding-agent security gates need a historical-diff similarity check and a root-cause localization counter, not a single exploit input.

Implementability score: 0.70

Source: [PatchBench](https://arxiv.org/abs/2609.04075v1)

## September 10, 2026 update: remediation agents should land through reviewable branches

GitHub Code Quality can now assign up to 25 findings to Copilot. The agent works on a branch, validates its changes, and opens a pull request. The useful control pattern is owned finding input, isolated mutation, and human-reviewed finality, not bulk autonomous write authority.

Practical lesson:
- pilot with small, low-risk finding batches;
- preserve finding IDs, branch identity, validations, review comments, and merge decision;
- keep repair tests and final acceptance under independent ownership;
- measure accepted fixes, regressions, latency, and AI-credit cost.

Availability caveat: GitHub Team or Enterprise Cloud with Code Quality enabled is required.

Implementability score: 0.92

Source: [GitHub agentic autofix](https://github.blog/changelog/2026-09-09-remediate-code-quality-findings-with-agentic-autofix/)

## September 19, 2026 update: review findings are state, release thresholds are policy

GitHub Copilot code review now preserves open, resolved, and previously missed findings across commits, with severity and inline evidence links. GitHub also exposes code-coverage ruleset conditions through the REST API.

Practical lesson:
- assign stable identities to review findings;
- bind finding evidence to exact commits;
- preserve resolution reasons and reopen findings when evidence changes;
- manage coverage thresholds as infrastructure as code;
- keep agent review separate from merge authority.

Availability caveat: the coverage rule requires GitHub Code Quality on GitHub Team or Enterprise Cloud.

Implementability score: 0.94

Sources:
- [Copilot code review state](https://github.blog/changelog/2026-09-18-copilot-code-review-an-improved-review-experience)
- [Coverage ruleset REST API](https://github.blog/changelog/2026-09-18-manage-the-code-coverage-ruleset-condition-with-the-rest-api)


## September 24, 2026 update: recurring workflow prose is executable specification

An empirical study of 1,248 GitHub Agentic Workflow files across 276 repositories finds a median instruction length of 556.5 words, continuing month-four maintenance in 78.2 percent of sufficiently observed files, and explicit prompt-injection defenses in only 9.4 percent.

Practical lesson:
- lint task, output, process, constraint, safety, budget, evidence, and communication fields;
- diff frontmatter authority and instruction semantics separately;
- bind compiled YAML and run receipts to the source revision;
- assign owners and review cadence to recurring workflows;
- preserve provenance when workflows are copied or referenced.

Artifact caveat: the replication package and GitHub's gh-aw repository were inspected read-only and not executed.

Implementability score: 0.93

Sources:
- [Empirical study](https://arxiv.org/abs/2609.27263v1)
- [Replication package](https://github.com/stilab-ets/ghaw)
- [GitHub Agentic Workflows](https://github.com/github/gh-aw)

## September 27, 2026 update: grade open-ended retrofits as governance, not patches

SWE-Prometheus starts from a repository snapshot and a general retrofit objective. The agent must choose interventions, keep observable behavior green, and produce execution-backed evidence across tests, quality gates, docs, structure, environment, and dependency security. Template-only CI and documentation gains are measurable, and they are not sufficient.

Practical lesson:
- treat "improve the repo" as a control-plane task with a behavior gate;
- require clean-environment probes for environment and dependency claims;
- keep no-op and template baselines so artifact addition is not confused with outcome.

Implementability score: 0.80

Sources:
- [SWE-Prometheus](https://arxiv.org/abs/2609.29465v1)
- [CosmosMind-ai/SWE-Prometheus](https://github.com/CosmosMind-ai/SWE-Prometheus)

## October 3, 2026 update: make advisory review a callable stage

GitHub now lets workflows request Copilot code review through REST or GraphQL and select effort per request. A coding-agent control plane can therefore invoke review after a pull request update instead of relying on a person to click the UI.

Practical lesson:
- run repository-native checks before requesting model review;
- choose effort from diff risk, affected authority, and change size;
- record request identity, effort, completion, findings, and disposition;
- keep merge authority behind deterministic policy and human approval where required.

Product caveat: review is advisory and plan-gated. Balanced is now the inherited default unless Lite was selected, so cost and latency may change without a repository-local edit.

Implementability score: 0.94

Source:
- [Copilot code review API](https://github.blog/changelog/2026-10-02-copilot-code-review-api-support-and-new-default-effort-level/)

## October 6, 2026 update: compile repository policy into trajectory checks

SWE-CC converts contribution documentation into 823 deterministic checkers across 12 repositories and evaluates 500 end-to-end contribution tasks. Functionally correct patches still violated 43.1% of applicable policies, while 50.3% of violations occurred during intermediate execution.

Practical lesson:
- compile mandatory guidance into revision-bound checkers;
- inspect trajectories and final artifacts;
- preserve not-applicable outcomes;
- measure policy discovery separately from policy reasoning;
- keep functional correctness and repository compliance as separate release gates.

Artifact caveat: the public repository has a populated default branch with benchmark data, adapters, checker code, a datasheet, and a license file. It was inspected read-only and not executed.

Implementability score: 0.90

Sources:
- [SWE-CC](https://arxiv.org/abs/2610.06193v1)
- [SWE-CC repository](https://github.com/dangtruong01/swe-cc-arxiv)

## October 17, 2026 update: treat maintainability as agent inference economics

A pre-registered study of 465 agent-authored pull requests from 246 repositories found that each additional CodeHealth point was associated with 3.5% to 6.1% lower token cost across three frozen five-agent review-and-fix pipelines. The association appeared mainly in review, where agents iterated more on unhealthy code without producing more comments.

Practical lesson:
- record review, fix, and verification tokens separately;
- measure deterministic maintainability and file-size features before review;
- stratify results by repository, language, and model;
- require refactoring proposals to show measured agent-cost or defect benefit;
- preserve a no-refactor control.

Evidence caveat: the result is observational, and adjusting for scored-file size absorbed the association. Treat maintainability as a measured cost signal, not a guaranteed causal lever.

Implementability score: 0.90

Sources:
- [CodeHealth study](https://arxiv.org/abs/2610.21914v1)
- [open replication package](https://doi.org/10.5281/zenodo.22127920)

## October 20, 2026 update: grade full PRD delivery, not component production

PACE evaluates 43 enterprise tasks against 750 expert-audited Code Points. The best complete-delivery rate was 14.0 percent across 11 model and scaffold configurations. Incomplete implementation and missing integration dominated even when agents produced plausible components.

Practical lesson:
- reconstruct the PRD into atomic, frozen acceptance obligations before execution;
- bind each obligation to source, test, integration, or inspection evidence;
- report component, integration, and full-delivery scores separately;
- sample independent review against expert consensus;
- treat harness changes as measured interventions on the same task suite.

Artifact caveat: the paper names `TianqiLiu1/PACE-Bench`, but the repository did not resolve during this scan. Exact reproduction remains blocked.

Implementability score: 0.62

Source:
- [When Coding Agents Outpace Review](https://arxiv.org/abs/2610.26394v1)

## October 22, 2026 update: plan once before the first durable edit

PAUSE identifies the first source-code edit as a deterministic steering boundary. The executor has usually gathered substantial repository evidence by then, but has not committed to a repair. Insert one independent planning pass at this point, resume the same workspace, and measure whether the gate improves task success without repeated oversight cost.

Implementability score: 0.82

Source: [PAUSE](https://arxiv.org/abs/2610.29870v1)

## October 25, 2026 update: live code needs explicit precedence over stale descriptions

A coding agent can detect that repository instructions conflict with live code and still obey the stale file because the file enters as an instruction while code arrives as tool output. Add an explicit precedence rule for descriptive conventions, report the mismatch, and regression-test with seeded drift. Keep safety, approval, and scope constraints outside this precedence reversal.

Implementability score: 0.97

Sources: [paper](https://arxiv.org/abs/2610.30571v1), [public data and analysis artifact](https://github.com/WenJing95/stale-docs-data)

## November 27, 2026 update: test whether each patch block is necessary

Patch size is a weak release metric because useful tests and documentation can make a patch larger. Delta Residue Attribution provides a stronger gate: map each final patch block to its trajectory step, remove the block, rerun task tests, and classify the residue by artifact type. A coding-agent control plane should preserve step-to-diff provenance, test suspicious block removal, mutation-test new tests, and send reducible patches to review instead of equating size with risk.

Source: [Coding-agent over-editing study v1](https://arxiv.org/abs/2611.34875v1)

## 2026-11-30: gate clarification timing separately from question generation

The Interactive Prompting Assistant splits cheap Wait, Track, Verify control from expensive requirement verification. This makes clarification timing a testable policy surface and avoids invoking a reasoning model on every token. For coding-agent intake, clarification answers should update the task contract before implementation starts.

Source: https://arxiv.org/abs/2611.35585v1

## December 5, 2026 update: coordinate migrations through a transform contract

Compose separates the global migration contract, repository revisions, validation evidence, review decisions, and execution status. Across ten historical open-source migrations, six met all core requirements on the first iteration and feedback completed the other four. In a 350-repository Microsoft migration, 285 repositories passed build and corpus regression checks first, and two more iterations completed the work.

Practical lesson:
- pin each repository revision before dispatch;
- keep the global obligation set outside individual agent contexts;
- group recurring edits for shared review;
- preserve validation and review as separate evidence;
- carry approved feedback forward without overwriting prior attempts.

Artifact caveat: the public repository is populated, but its README calls it unsupported research code that is not actively maintained.

Implementability score: 0.78

Sources: [Compose v1](https://arxiv.org/abs/2612.06202v1), [microsoft/compose](https://github.com/microsoft/compose)

## December 17, 2026 update: make unresolved decisions visible

Ask2Solve shows that clarification can be represented as a graded action rather than conversational etiquette. A coding control plane should retain unresolved decisions, questions, answers, implementation changes, and final grader results in one trajectory, while keeping hidden tests outside both agent roles.

Source: [Ask2Solve v1](https://arxiv.org/abs/2612.26814v1)

Implementability score: 0.62

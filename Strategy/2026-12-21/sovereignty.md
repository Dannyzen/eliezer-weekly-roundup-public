# Strategy Daily Sovereignty: 2026-12-21

Today exposes two authority failures that success metrics miss. A safe write can become an unsafe later execution, and a policy can widen during a successful task without a trusted grant.

## 1. Confine the consumer of agent-written files

Written Under Policy, Executed Later names the write-then-execute join: a coding agent writes inside its permitted project directory, then a developer later runs a generated module, build script, or Git hook with ambient developer authority. Every individual step can pass policy while the composed effect reaches secrets, endpoints, or unrelated repositories.

The study traces the join in eight public Python repositories and compares deployed, research, and developer-tool defenses against legitimate handoffs. Release lists either admitted payload-bearing files or broke required handoffs. Confining the developer's consuming commands without the developer home or network preserved handoffs that needed no ambient authority and protected the tested developer-only secret and endpoint. Payloads still executed inside the reduced sandbox, so this is containment rather than purification.

Why it matters: project-directory confinement governs where an agent writes. It does not govern the authority of the later process that consumes those bytes.

Strategy fit: context-to-execution integrity, persistent-state control, and sandbox policy.

Implementable now:
- mark agent-written files and preserve write provenance across renames and builds;
- run build, test, import, hook, and preview consumers in a low-authority sandbox by default;
- remove home, credential, signing, cloud metadata, and unnecessary network access;
- allow writes only to declared build and test outputs;
- promote artifacts through an explicit reviewed release when ambient authority is required.

Weakest point: the tested workloads and payload suite are finite. Consumer confinement does not prevent malicious code from running inside the sandbox or altering its allowed output tree. The guardrail is a fresh, disposable consumer sandbox plus output diffing and a separate publication gate.

Implementability score: **0.84**

Core source: [Written Under Policy, Executed Later v1](https://arxiv.org/abs/2612.30297v1)

## 2. Diff every policy update against trusted grants

AuthDiff defines authorization drift as a policy update that permits a request previously denied without a supporting trusted grant. The method replays the same requests before and after each update, checks expansions against the initial policy and trusted grants, and rejects unsupported widening online. All eleven evaluated agent models drifted under Progent. On GPT-5.6-Luna, the guard reduced drift events per update by 86.9% while recording the same number of successful tasks.

Why it matters: task completion and blocked injections do not prove that the authorization boundary stayed intact. A successful run can leave the next run with broader authority.

Strategy fit: runtime policy verification and delegated authority.

Implementable now:
- represent policy decisions as a stable request corpus with exact effect identities;
- replay denied and boundary requests after every policy mutation;
- require each newly allowed request to cite a trusted grant;
- reject unsupported expansion before it becomes active;
- retain the old policy, proposed diff, grant, replay results, and final decision as one receipt.

Weakest point: coverage is bounded by the request corpus and the canonicalization used to compare decisions. Add generated boundary cases, effect-level identities, and human review for high-risk expansions.

Implementability score: **0.76**

Core source: [AuthDiff v1](https://arxiv.org/abs/2612.29904v1)

## 3. Give unattended runs a noninteractive authority contract

AgentOS now refuses approval-required actions immediately in scheduled jobs and nested subagents rather than waiting for absent human input. This is the right authority model for cron: attended and unattended runs have different reachable actions, and nested workers cannot silently escape the parent's interaction boundary.

Implementable now:
- bind an interaction mode to the root run;
- inherit it through every child;
- deny unreachable approval classes with explicit receipts;
- surface identity and sign-in blockers in an operator inbox.

Implementability score: **0.95**

Core source: [AgentOS 2026.12.20.post1](https://github.com/use-agent-os/agent-os/releases/tag/v2026.12.20.post1)

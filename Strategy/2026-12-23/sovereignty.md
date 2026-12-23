# Strategy Daily Analysis: 2026-12-23

## Thesis

Agent authority should be explicit, attenuated, and enforced outside the model. A valid bearer token proves account access. It does not prove that this agent, for this user, may perform this exact action for this task.

## 1. Bind every tool action to authenticated, task-scoped delegation

AgentGuard separates standing authority from task authority. The agent has its own identity, receives a signed delegation chain from the user, and derives a short-lived policy from the signed request. A policy decision point outside the model checks each proposed invocation. On AgentDojo across six models, the paper reports benchmark injection success near zero while benign and under-attack utility stayed within one percentage point of the undefended agent.

### Why it matters

Prompt-injection detection asks a compromised reasoner to recognize malicious content. External authorization changes the question: even if the model proposes the wrong action, does the exact invocation fit the user's signed request and delegated scope?

### Fit in the stack

This is an execution-control layer between the agent and tools. It combines agent identity, attenuating delegation, task policy synthesis, formal policy checks, and per-action enforcement.

### Implementable now

- Give each agent a distinct principal identity.
- Represent standing authority as signed, attenuating delegation.
- Bind each request to the user, nonce, issue time, and expiry.
- Compile a task policy from an operator-defined authorization taxonomy.
- Verify that task authority is contained within standing authority.
- Enforce the policy at the tool boundary and record the premises with the effect receipt.

### Weakest point

The paper reports 5.6 times episode-time overhead, about 14% agent-context growth, and no linked public implementation. The architecture is strong, but the full protocol is not a drop-in control plane. A practical first cut should use deterministic task templates for high-impact actions before adopting model-assisted policy synthesis.

Artifact status: paper-only proposal and evaluation during this scan.

Implementability score: **0.46**

Core source: [AgentGuard v1](https://arxiv.org/abs/2612.36688v1)

## Strategic implication

Bearer credentials should become transport for narrower authority, not the authority model itself. The near-term design is agent identity plus task-scoped grants plus external enforcement. Formal synthesis can follow after the action taxonomy and receipt model are stable.

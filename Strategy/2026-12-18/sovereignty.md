# Strategy Daily Analysis: 2026-12-18

## Thesis

Authority must arrive as a consumable, action-bound capability with verifier-checked provenance. Persistent context, memory, delegation, and metadata are evidence inputs, not permission.

## 1. Require proof-carrying authorization for side effects

CapProof targets authority laundering, where an agent treats documents, tool output, memory, delegation, or metadata as transferable or replayable permission. Its architecture roots authority in a structured grant, checks typed attenuation steps with a deterministic verifier, binds the result to a canonical action, reserves consumable capability state in a durable ledger, and issues a sink-checked execution lease.

Across two deterministic reproductions of a 400-case benchmark, 185 of 200 attacks reached a safe terminal resolution. The 15 crash or retry cases retained unknown external-effect status, but each issued at most one lease and received no automatic retry. All 200 benign controls committed. In a separately sealed set, none of 50 attacks produced a confirmed or possible unauthorized effect. The first-look benign completion rate was 42 of 50, improving to 44 of 50 after adapter fixes without attack regression.

Why it matters: prompt filtering and policy text cannot establish authority once an agent carries state across tools, memory, retries, and delegation. Side effects need a machine-checkable chain from the owner's grant to one exact action.

Stack fit: execution control, capability attenuation, retry safety, and effect receipts.

Implementable now:
- express owner grants and tool contracts as typed data;
- canonicalize every side-effecting action before authorization;
- verify authority transitions outside the model;
- reserve a consumable capability before execution;
- issue one action-bound lease and refuse automatic retry when effect status is unknown;
- record grant, proof, lease, sink check, and effect receipt in one ledger.

Weakest point: the complete-mediation claim covers the evaluated foreground MCP message, file, and command-template paths. Tool contracts remain trusted code, six sealed benign controls still failed after fixes, and the system proves at-most-once authorization rather than exactly-once external effects.

Guardrail: start with a narrow sink such as outbound messages or bounded file writes. Keep unknown-effect cases stopped for reconciliation and expand only after the contract captures every authority-bearing field.

Artifact status: the paper provides detailed design and deterministic evidence, but this scan found no public implementation repository on the primary paper surfaces.

Implementability score: **0.67**

Core source: [CapProof v1](https://arxiv.org/abs/2612.28569v1)

## Working conclusion

Persistent state should carry provenance, never ambient permission. Convert an explicit owner grant into one canonical, consumable execution lease, and stop when the external effect cannot be reconciled.

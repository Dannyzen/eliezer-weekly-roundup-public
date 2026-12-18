# AgenticAI daily analysis: 2026-12-06

No new arXiv listing was published Sunday. These are unused findings from the Friday, December 4 listing, each submitted December 3 UTC and checked against the existing research corpus.

## 1. Make cleanup a first-class execution contract

Cancellation is only a control-plane event. It does not prove that an accepted backend create was reversed or that reserved capacity was released. In 18 OpenSandbox Docker trials, all 12 normal-destroy and known-ID controls deleted the container, while all six creates cancelled after backend acceptance but before ID delivery retained containers beyond 30 seconds. Finite-lifetime targets were later reclaimed by expiry; manual-lifetime targets required administrative removal.

This belongs in the harness and serving layers. Every create needs an operation identity before acceptance, a durable resource receipt, idempotent destroy, bounded lifetime, and a reconciler that can find accepted resources whose IDs never reached the caller. Cost reporting must include retained reservations and cleanup lag, not only successful task runtime.

Implementable now:
- assign client operation IDs before create requests;
- persist acceptance and resource receipts outside the caller task;
- make destroy idempotent by operation ID and resource ID;
- set finite default lifetimes and verify expiry;
- reconcile accepted operations with live backend resources after cancellation;
- record cleanup latency and residual capacity in evaluation receipts.

Artifact status: [the public reproduction artifact](https://github.com/LIUYOU2015/execution-contract-artifact) was inspected read-only. It exposes the 18 trials, source pins, hashes, and a 32-assertion source audit. No external code was executed.

Implementability score: **0.92**

Core source: [Cancellation Is Not Reclamation v1](https://arxiv.org/abs/2612.04803v1)

## 2. Audit multi-agent claims from the source graph

A study of 443 LangGraph repositories with deployment artifacts found that 67.3% were fixed workflows or single-agent applications, 40.7% of systems making architectural claims overstated agent multiplicity, and only three assigned an agent role its own container. Multi-agent labels therefore say little about runtime topology, failure isolation, or independent authority.

This belongs in orchestration evaluation. Count decision-capable nodes, model call sites, shared state, handoff edges, execution isolation, and authority boundaries. Keep the single-agent baseline until a second agent adds measured capability or fault isolation. Container count is deployment evidence, not an agent count.

Implementable now:
- extract the graph and model call sites from source;
- classify fixed workflow, single agent, fixed-roster multi-agent, or dynamic multi-agent;
- compare README claims with implemented topology;
- map logical roles to processes, containers, credentials, and state stores;
- require a single-agent ablation before accepting coordination complexity.

Artifact status: the [Zenodo replication package](https://zenodo.org/records/24770819) resolves and lists the 443-system corpus, codebooks, labels, reconciliation records, and reproduction scripts. It was inspected read-only and not downloaded or executed.

Implementability score: **0.88**

Core source: [Are They Really Multi-Agent? v1](https://arxiv.org/abs/2612.05071v1)

## 3. Choose recovery scope from dependencies and remaining budget

EDGAR separates failure diagnosis from recovery scope. An execution dependency graph identifies what may need revision, a fact ledger preserves still-valid evidence, and a controller selects continuation, rollback, restart, or reflective restart under the remaining budget. Across six benchmarks with matched per-episode budgets, the paper reports the highest average success among compared methods and transfer across model backbones.

The reusable pattern is smaller than the learned controller. Preserve facts independently from the mutable branch, label dependencies between actions and observations, and choose the least destructive recovery that can repair the diagnosed dependency set. A full learned policy needs branch-generation data and careful cost accounting, so it is architecture-heavy today.

Implementable now:
- retain a dependency graph for actions, observations, and derived facts;
- keep validated facts across retries while mutable state follows the retained branch;
- classify recovery as continue, rollback, restart, or escalate;
- bind each option to remaining tool, token, and time budgets;
- evaluate recovery from a shared failure prefix rather than unrelated reruns.

Artifact status: the immutable paper and HTML were inspected. No public implementation repository was verified in the primary source, so the method remains paper-backed rather than implementation-ready.

Implementability score: **0.63**

Core source: [EDGAR v1](https://arxiv.org/abs/2612.05065v1)

## Scope and verification

- Newest arXiv listing inspected: Friday, December 4, 2026.
- Submission timestamps: December 3, 2026 UTC.
- Duplicate check: no prior repository match for the three arXiv IDs or titles.
- External repositories and artifacts were inspected read-only. Nothing was cloned, installed, built, imported, or executed.

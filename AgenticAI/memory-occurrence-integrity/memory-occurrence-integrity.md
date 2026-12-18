# Memory Occurrence Integrity

## Overview

Agent memory needs a storage proof before it needs a retrieval score. A plugin can answer benchmark questions while silently losing host events, duplicating retries, or misclassifying repeated text. The occurrence-contract method audits the boundary between the host transcript and the memory store directly.

The strongest source is the LCM-X study, *Lossless Is Not a Benchmark Score*. It studies a real Hermes Agent context plugin whose host can replay, retry, merge, rotate, undo, resume, and deliver messages outside the normal turn path. The paper was submitted on 15 December 2026 and covers LCM-X through v0.30.4.

## Core innovation

The paper defines message retention as an occurrence contract with five clauses:

1. Store every occurrence in the host transcript domain.
2. Do not create a new occurrence when an existing occurrence is replayed.
3. Treat equal text sent again as a new occurrence.
4. Link extra copies to the earlier row so duplication is visible.
5. When replay cannot be proven, preserve a marked possible copy instead of risking silent loss.

This separates an observation from an occurrence. A host view can present the same occurrence many times. A new delivery of identical text is still a new occurrence. The contract therefore needs lineage, stable identity where available, and explicit relations for replay, composites, and doubt.

## Why it matters

Retrieval benchmarks measure whether an answer can be found in a prepared corpus. They do not prove that the deployed ingest path captured every event once. The LCM-X study reproduced one shipped loss: a changed reply without a timestamp or message ID was not stored. In twelve live gateway chats, every final transcript row had a stored match, while retries, undos, and outside deliveries often left visible second copies. A separate send-log check found a distinct stored match for each of 932 prompts per tested version across 938 calls.

This finding beat the week's alternatives because every higher memory capability depends on it. Admission gates, conflict repair, source ranking, retrieval, and summarization cannot repair an event that never entered the store or distinguish two deliveries that were collapsed into one.

## Fit in the agentic stack

This belongs between the host event log and every memory or context engine:

`channel and tool events -> host transcript -> occurrence adapter -> durable memory rows -> retrieval and reasoning`

The host transcript remains the canonical evidence of what the runtime persisted. The occurrence adapter translates host lifecycle semantics into stored identities and relations. Retrieval and answer generation sit above that verified boundary.

The contract is narrower than complete memory correctness. It proves retention in a stated transcript domain. It does not prove semantic accuracy, authorization, deletion compliance, retrieval reachability, or answer truth.

## Practical tools, repositories, and methods to try now

- [LCM-X](https://github.com/electricsheephq/lcm-x): a public Hermes Agent memory plugin with exactly-once design notes, identity rules, invariant tests, and a reliability harness.
- [Exactly-once ingest design](https://github.com/electricsheephq/lcm-x/blob/main/docs/exactly-once-ingest.md): a concrete classifier and doubt-handling reference.
- [Identity ledger](https://github.com/electricsheephq/lcm-x/blob/main/docs/identity-ledger.md): an inventory of identity decisions across runtime paths.
- [Invariant tests](https://github.com/electricsheephq/lcm-x/tree/main/tests/invariants): lifecycle fixtures for repeated text, restarts, retries, rotations, rewinds, merges, tool pairs, and missing identifiers.
- [Reliability harness](https://github.com/electricsheephq/lcm-x/tree/main/bench/instruments/reliability): a read-only reference for host probes, continuity scoring, duplicate scoring, and evidence manifests.
- Property-based lifecycle testing: generate host views and assert the occurrence multiset after each transition.
- Bidirectional reconciliation: every expected host occurrence needs a stored witness, and every extra stored row needs a visible relation or an explicit exception.

## Implementation blueprint

1. **Define** the audit domain. Name which host transcript rows count and which redacted, bypassed, ignored, or operator-deleted paths are excluded.
2. **Assign** identity. Prefer immutable host event IDs, then timestamps and tool-call IDs, with lineage and ordinals as explicit fields.
3. **Represent** doubt. Store `possible_replay_of`, `composite_of`, and other relations instead of collapsing uncertain rows silently.
4. **Generate** lifecycle fixtures. Cover replay, repeated equal text, retry, cancellation, undo, rotation, merge, restart, outside delivery, failed turn, and missing IDs.
5. **Reconcile** both directions. Compare transcript occurrences with stored witnesses and report loss, visible duplication, and silent duplication separately.
6. **Gate** releases. Fail a memory release when an unexplained loss or silent duplicate appears, and preserve the exact trace as a regression fixture.
7. **Measure** retrieval separately. Storage integrity, reachability, answer correctness, and authorization need distinct gates.

## Implementation complexity

The core audit is straightforward when the host exposes immutable event IDs and a queryable transcript. Complexity rises sharply when the plugin receives only repeated whole-history views, timestamps are missing or rewritten, or host lifecycle operations change row shape.

A first useful version needs a transcript reader, a memory-store reader, a deterministic matcher, a relation model, and a fixture matrix. Production confidence requires restart and concurrency tests plus evidence retention for every failure.

**Implementability score: 0.87**

The score is high because the public repository exposes concrete design documents and a large invariant surface. It remains below 1.0 because identity inference, host-specific lifecycle semantics, and ambiguous duplicate adjudication require meaningful runtime engineering.

## What remains conceptual or unresolved

- No universal event identity exists when a host supplies neither IDs nor stable timestamps.
- Byte-level verbatim equality, partially streamed replies, appended host metadata, and some composite rows remain open definitions.
- The paper audits final databases and models committed-process restarts, not power-loss durability.
- The occurrence contract does not prove that stored content is reachable through retrieval.
- The study covers one plugin and one host family. Independent replication across other runtimes is still missing.

## Strategic implications

Danny's agent systems should treat memory as an evidence-bearing projection of a canonical event log. “Lossless memory” is an operational claim that needs a receipt, not a product adjective.

This changes product thinking in three ways:

- Memory vendors should expose occurrence receipts and reconciliation reports before leaderboard scores.
- Host protocols should carry immutable event identity and lineage so plugins do not infer authority from text and timing.
- Agent evaluations should separate ingestion integrity, retrieval quality, answer correctness, and authorization. One aggregate memory score hides the failure layer that matters.

The broader principle is durable: every transformation between agent layers needs an explicit contract and a reversible evidence path.

## Evidence quality and limits

The paper provides an immutable v1 PDF, ancillary audit records, live-gateway trials, stub-host counterexamples, and a populated public repository. The author is affiliated with ElectricSheep, the organization behind LCM-X, so this is a maintainer audit rather than independent replication. Five automated audit failures required later hand explanation, and several identity cases remain undecidable from available host data. Those limits strengthen the architectural lesson: ambiguity must be represented and reviewed, never hidden behind a “lossless” label.

## Core sources

- [Lossless Is Not a Benchmark Score: An Occurrence Contract and Storage Audit for Agent Memory v1](https://arxiv.org/abs/2612.25039v1)
- [Immutable PDF](https://arxiv.org/pdf/2612.25039v1)
- [electricsheephq/lcm-x](https://github.com/electricsheephq/lcm-x)

# AgenticAI Daily Analysis: 2026-12-18

## Thesis

Agent runtimes need explicit stability controls at three different layers: progress detection inside the harness, acceptance contracts at the browser boundary, and admission control at the serving boundary.

## 1. Stop self-induced harness livelock with progress events

A coding agent can read every required file and still fail because compaction repeatedly evicts a different needed file. The authors replaced the model with a deterministic script that reads missing files and acts as soon as all inputs are present. That script still looped in six released harnesses at selected settings. Pre-registered predictions matched 60 of 62 held-out outcomes. One Hermes run sent 132 million input tokens without producing a result.

The proposed monitor treats new text from unseen tool calls or a new tool-plus-arguments combination as progress. It stopped all 48 held-out scripted loops, allowed all 48 controls to finish, and reduced forwarded tokens on loops by 86.8% to 99.8%.

Why it matters: step limits and timeouts cap damage after the loop. A progress governor detects the loop's mechanism and can stop it before token and latency costs explode.

Stack fit: agent harness liveness, context compaction, and cancellation policy.

Explore now:
- define typed progress events for new evidence, new writes, and novel tool calls;
- count compaction epochs and repeated summary requests separately from model turns;
- stop sessions that consume epochs without progress;
- preserve a compact diagnostic receipt with the last progress event and repeated call signature;
- test the guard against real productive retries so it fails open only when progress is visible.

Artifact status: the paper describes the monitor and reproducible harness experiments, but this scan found no public implementation repository on the primary paper surfaces.

Implementability score: **0.94**

Core source: [Self-Induced Livelock in LLM Agent Harnesses v1](https://arxiv.org/abs/2612.29384v1)

## 2. Grade browser tools on delivered content, not HTTP success

LexBench-Web-Fetch separates transport success from usable content delivery. Its v5.0.0 dataset contains 532 tasks across static, dynamic, popular, access-restricted, article, document, embedded-media, and direct-media categories. Each task has acceptance contracts for delivered text, structured records, links, or files under main-content and full-content scopes.

Why it matters: an HTTP 200, a non-empty response, or a plausible extraction does not prove that an agent received the evidence needed for its task. Browser and extraction layers need task-specific outcome checks plus latency and cost evidence.

Stack fit: browser-tool evaluation, retrieval reliability, and delivery-surface acceptance testing.

Explore now:
- use Webstone's versioned Web Fetch track for comparative evaluation;
- keep dataset revision, tool configuration, output, latency, and cost together;
- define a small private task suite for the sites and documents an agent actually depends on;
- require acceptance predicates for text, records, links, and files instead of status-code checks;
- replay failures after browser or extractor upgrades.

Artifact status: Webstone is a public Apache-2.0 repository with a populated main branch and release v0.12.0 published on 2026-12-17. The public Hugging Face dataset is ungated, versioned, and contains 532 rows. Repository and dataset contents were inspected read-only. Nothing was cloned or executed.

Implementability score: **0.95**

Core sources: [LexBench-Web-Fetch v1](https://arxiv.org/abs/2612.28703v1), [Webstone](https://github.com/lexmount/webstone), [LexBench-Web-Fetch dataset](https://huggingface.co/datasets/Lexmount/LexBench-Web-Fetch)

## 3. Put agent-serving admission below the all-miss boundary

Multi-turn agents resend growing contexts and rely on prefix-cache hits to avoid repeated prefill. The study shows a sharp stability boundary: above an engine's cache-disabled throughput, first-come-first-served scheduling can lose its cache hits, grow its queue, and stay collapsed after a short surge. Across SGLang and vLLM, 200-session surges caused persistent thrashing in 30 of 30 initial runs and 8 of 8 A40 runs. Median session latency increased at least 20.8 to 35.4 times where measured, while uncached prefill tokens increased 9.5 to 25.9 times.

Concurrency caps prevented thrashing in 30 of 30 runs. Mid-overload pausing restored cache hits across A100, A40, and four-GPU 32B settings. Load-aware escape routing spread the collapse to all four replicas, while per-replica caps kept hits cluster-wide.

Why it matters: autoscaling and spillover routing can amplify an overload when every replica depends on cache hits for capacity. Admission must use all-miss throughput and active-session pressure, not nominal cached throughput.

Stack fit: inference serving, queue admission, prefix-cache telemetry, and overload control.

Explore now:
- benchmark each serving pool's all-miss throughput;
- expose active sessions, prefix-hit rate, uncached prefill, queue growth, and on-time goodput;
- cap, pause, park, or shed before the pool crosses its calibrated stability boundary;
- make escape routing aware of destination cache pressure;
- test surge and recovery behavior, not only steady-state throughput.

Caveat: the exact cap is engine, model, context, GPU, and scheduler specific. This is a calibrated operational control, not a universal constant.

Artifact status: the paper references released serving engines and workloads, but this scan found no paper-specific public reproduction repository.

Implementability score: **0.76**

Core source: [Prefix-Cache Thrashing v1](https://arxiv.org/abs/2612.29390v1)

## Working conclusion

Stability is a runtime contract. Detect progress before a harness spins, verify delivered evidence before a browser result is accepted, and admit sessions below the cache-disabled capacity that still holds when every prefix misses.

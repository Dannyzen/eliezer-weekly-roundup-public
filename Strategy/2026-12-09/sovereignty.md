# Strategy Daily Analysis: 2026-12-09

Today's control-plane signal is that selection and approval semantics must live in explicit protocol objects. A model should see a bounded tool surface, and every adapter must preserve who approves which tool and how the run ended.

## 1. Treat large tool catalogs as a calibrated routing problem

Tool-Prune places an offline candidate selector in front of MCP or SDK catalogs, returns no tools for out-of-domain requests, and permits direct dispatch only above a confidence threshold. The practical pattern is stronger than generic embedding search: use a stable full catalog, derive a small per-request view, preserve an abstention path, and measure the selector independently from the downstream model.

Why it matters: injecting 60 to 443 schemas into every prompt wastes context, degrades small local models, and can break provider prefix caching when the active tool list changes each turn. Tool selection is its own control surface with recall, calibration, and abstention requirements.

Fit in the stack: this is the discovery and gateway layer between the canonical capability registry and the model-visible tool set. The registry owns identity and authorization. The selector only proposes candidates. The runtime still enforces policy and argument validation.

Evidence: the paper reports 96.5% to 97.5% Top-5 recall over 443 BFCL tools for the offline tier, 99.5% for the two-stage tier, and a 71% prompt-token reduction while preserving 97.5% accuracy in a 60-tool benchmark. The public JavaScript and Python package is versioned at 0.4.0 with a GitHub repository and PyPI release.

Implementable now:
- benchmark catalog retrieval separately from task success
- set minimum recall and maximum candidate-count gates per tool family
- include a no-tool outcome for out-of-domain requests
- shadow confidence-based direct dispatch before enabling it
- keep authorization and schema validation outside the selector
- preserve a stable catalog identity so caching and audit remain possible

Weak point: the paper is single-author and evaluates the author's own library. The reported latency, accuracy, and live-cost results need independent replay before production trust.

Implementability score: **0.78**

Core source: [Tool-Prune v1](https://arxiv.org/abs/2612.12523v1)

Implementation artifact: [hemanth/tool-prune](https://github.com/hemanth/tool-prune)

## 2. Encode approval ownership and terminal outcomes in the agent protocol

AG-UI's December 8 release adds a Strands harness adapter that exposes harness approval as a `tool_call` interrupt, keeps client-side tool approval in the client, and reports explicit run outcomes with pending tool-call IDs. It also gives each thread its own message copy and prevents idle cleanup from releasing a thread that is blocked on a frontend tool checkpoint.

Why it matters: approval is ambiguous when the frontend, harness, and remote tool server can all own tools. A generic interrupt without ownership can approve the wrong execution surface. A generic finished event can also hide cancellation or unresolved tool calls.

Fit in the stack: this belongs in the UI-to-runtime protocol. The event schema should name approval owner, tool identity, thread identity, terminal outcome, and pending calls. Cleanup and shutdown logic should consume those same semantics.

Implementable now:
- distinguish harness-owned, client-owned, and remote-owned tools
- bind each approval request to one owner, thread, run, and tool call
- report `success` and `cancelled` as explicit terminal outcomes
- include pending tool-call IDs on terminal events
- keep checkpoint-blocked threads out of idle eviction
- test overlapping shutdown, cancellation, and approval waits as protocol states

Weak point: this is release evidence rather than a comparative benchmark. It proves the protocol surface exists, not that every adapter preserves it correctly.

Implementability score: **0.93**

Core source: [AG-UI release 2026-12-08](https://github.com/ag-ui-protocol/ag-ui/releases/tag/release/2026-12-08)

Implementation artifact: [ag-ui-protocol/ag-ui](https://github.com/ag-ui-protocol/ag-ui)

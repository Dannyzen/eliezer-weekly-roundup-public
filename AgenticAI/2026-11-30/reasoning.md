# AgenticAI daily analysis: 2026-11-30

Today’s strongest signal is that model judgment should propose candidate behavior, while deterministic machinery should compile, execute, and grade it. Memory and requirement clarification show the same boundary: measure whether retrieved or requested information changes downstream work, not whether the system merely produced more context.

## 1. Compile agent proposals into deterministic metamorphic tests

AMoRE explores a live website with a vision-language model, proposes structured metamorphic relations, compiles them into Playwright tests, and then executes and grades paired runs without further model calls. Across Amazon, Booking, Airbnb, MediaMarkt, and GitHub, 63 of 100 exploration attempts compiled and 48 completed an initial paired run. The median compiled relation required 10.5 minutes and 19.3 model calls, with about USD 0.05 of model usage.

This is a practical answer to the test-oracle problem. The model searches for useful relations such as idempotence, subset, permutation, and inverse behavior. Deterministic code owns the verdict. Compilation still does not prove that a relation is meaningful, and the paper keeps human review at the promotion gate.

Fit in the stack: test generation and browser harness. The reusable pattern is propose, compile, replay, grade, promote.

Worth exploring now:
- [a-coman/AMoRE](https://github.com/a-coman/AMoRE), inspected read-only, populated MIT repository on the paper’s version
- Playwright paired source and follow-up executions
- typed metamorphic-relation schemas and deterministic observable comparators
- promotion gates that reject weak, brittle, misaligned, or non-evaluable relations

Implementability score: **0.90**

Core source: [AMoRE, arXiv:2611.37418v1](https://arxiv.org/abs/2611.37418v1)

## 2. Evaluate memory by downstream use, not retrieval volume

A matched study compared Mem0, Hindsight, Acontext, and a stateless baseline on 40 six-step MemoryArena tasks across GPT-5.5, Claude Opus 4.8, and Gemini 3.5 Flash. Three repeats per configuration produced 1,440 task-level observations and 8,640 subtask evaluations.

Mem0 and Hindsight raised mean partial progress from 0.238 to 0.316 and 0.311, respectively, with medium-to-large paired effects. End-to-end reliability remained poor: Pass@1 stayed below 1.5% for every memory system, and Pass@3 reached only 2.5% for Mem0 and Hindsight. Retrieval activity therefore cannot stand in for successful memory use.

Fit in the stack: memory evaluation and observability. Instrument storage, retrieval, answer overlap, marked use, subtask position, and final task progress as separate events.

Worth exploring now:
- a matched memory adapter over stateless, Mem0, Hindsight, and Acontext conditions
- dependent-task fixtures rather than isolated recall questions
- per-position progression, answer-overlap, marked-use, and final-completion metrics
- model-by-memory interaction analysis before choosing a default memory backend

Implementability score: **0.82**

Core source: [Memory Matters, but Retrieval Is Not Enough, arXiv:2611.35997v1](https://arxiv.org/abs/2611.35997v1)

## 3. Separate when to clarify from what to ask

The Interactive Prompting Assistant uses a lightweight controller to choose Wait, Track, or Verify while a requirement is being written. A larger reasoning model runs only after the controller decides that enough evidence exists to verify a concern and generate a question.

On 100 HiL-Bench software tasks with 353 requirement blockers, adding within-turn clarification before a matched post-hoc stage improved blocker response by 4.5 to 13.0 percentage points across three simulated author models. The strongest effect was recovering omitted requirements, which occurred 2.3 to 5.0 times as often as activating repairs for ambiguities or contradictions.

Fit in the stack: intake and coding-agent control. The design avoids running a large verifier on every token and turns clarification timing into a separately testable policy.

Worth exploring now:
- a cheap Wait, Track, Verify state machine over evolving specs
- evidence thresholds and cooldowns before expensive verification
- source-linked clarification questions that write answers back into the task contract
- blocker-response evaluation separated from downstream coding quality

Caveat: the study used LLMs as simulated authors, so it is controlled evidence rather than proof of human usability. The paper’s HTML also contains draft conference metadata.

Implementability score: **0.72**

Core source: [Interactive Prompting Assistant, arXiv:2611.35585v1](https://arxiv.org/abs/2611.35585v1)

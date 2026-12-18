# Strategy daily analysis: 2026-12-02

Today's strategy signal is that sovereign agent research needs owned environments, owned graders, and explicit transfer tests. Local weights alone are insufficient if training depends on paid search APIs, hidden corpora, or external evaluation infrastructure.

## 1. Own the research environment, not only the model weights

Ai2 released DR Tulu 2, a 4B deep-research agent, with model weights, training and evaluation code, local search datastores, recipes, and the DR-Anything environment-building method. DR-Anything turns a document collection and seed questions into local search tasks, grading criteria, and searchable corpora, moving reinforcement-learning rollouts away from commercial search APIs.

The reported model reaches 49.3 average accuracy across ten benchmarks after sequential general-web, science, and finance training, up from 30.8 for the starting model. Ai2 reports that it leads open deep-research agents on nine of ten benchmarks and transfers from simulated search to live web search without an observed gap. Those are vendor-authored results, but the release is unusually inspectable: the Apache-2.0 repository contains client, tests, training recipes, multi-node launchers, and index builders, and the model and datasets are public.

Fit in the stack: sovereign training and evaluation substrate. The reusable pattern is to version the corpus, retrieval index, questions, graders, rollout environment, and live-transfer suite as one evidence-bearing package.

Worth exploring now:
- [allenai/dr-tulu2](https://github.com/allenai/dr-tulu2), inspected read-only
- [DR-Tulu2-4B](https://huggingface.co/allenai/DR-Tulu2-4B)
- local BM25 search environments for bounded research domains
- generated questions with held-out grading criteria
- simulated-to-live transfer tests with frozen query sets
- provenance and license manifests for every training corpus

Caveat: reproducing the full reinforcement-learning pipeline requires meaningful GPU and distributed-training infrastructure. The local search service, evaluation harness, and environment-generation pattern are much easier to adopt than the complete training recipe.

Implementability score: **0.62**

Core source: [Introducing DR Tulu 2](https://huggingface.co/blog/allenai/dr-tulu2)

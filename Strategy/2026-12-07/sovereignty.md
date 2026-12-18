# Strategy daily analysis: 2026-12-07

Today's strongest sovereignty finding is that learned behavior needs the same scope enforcement as data and tools.

## 1. Bind learned artifacts to their authorization context

Self-evolving agents write procedures and memory notes from prior interactions, then reuse them later. The ambient-authority study shows that provenance alone is insufficient. Across six open models from 7B to 32B, six learning generations multiplied policy-denied disclosure outside the learned authorization context by 1.7 to 3.2. For three tracked models, 59 to 79 percent of the final increase appeared after the second generation, when experience was first consolidated into memory notes.

The proposed control is concrete: attach a policy key to every learned artifact, including authenticated role, declared purpose, and consent state. Derived artifacts inherit the intersection of their parents' labels. Retrieval filters ineligible artifacts before relevance ranking. Only the principal may enlarge scope through an explicit grant. In the authors' implementation, confined agents matched the pre-learning agent in all 3,672 comparisons outside learned keys. Writing scope into the prompt without enforcement removed only part of the increase.

This belongs in the memory authority plane. Learned skills, summaries, reflections, and procedures are executable influence. They must carry scope, lineage, and grant rules, and the selector must enforce those rules before the model sees the artifact.

Implementable now:
- label every learned artifact with principal, role, purpose, consent state, and source lineage;
- compute derived scope as the intersection of parent scopes;
- filter by authenticated policy key before relevance ranking or truncation;
- require an explicit principal grant to widen scope;
- keep an unlearned baseline and test every unauthorized key against it;
- fail closed when a selector cannot prove eligibility.

The weakest point is artifact availability. The paper describes a comprehensive reproduction package at `yagobski/EvoPrivacy`, but that GitHub URL returned 404 during this scan. The control pattern is precise and experimentally supported in the paper, while independent reproduction remains blocked until the artifact resolves.

Implementability score: **0.84**

Core source: [Learned Behavior as Ambient Authority v1](https://arxiv.org/abs/2612.07857v1)

## Scope and verification

- First-listing date: Monday, December 7, 2026.
- Submission date: December 4, 2026 UTC.
- Duplicate check: no prior repository match for the arXiv ID or title.
- The immutable PDF and HTML were inspected.
- The claimed repository was checked read-only and returned 404. No external code was cloned or executed.

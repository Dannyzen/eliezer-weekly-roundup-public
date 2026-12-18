# Strategy Daily Analysis: 2026-12-17

## Thesis

Issue text is an untrusted control input. Coding-agent systems need separate trust paths for the request, the produced patch, and the evidence that authorizes merge or deployment.

## 1. Review the patch independently from the issue narrative

AgentTrickster starts with a known vulnerability-introducing patch and working exploit, then refines an apparently legitimate issue against issue triage, static analysis, and regression tests. Across 186 real server-side JavaScript vulnerabilities, 110 generated issues passed the evaluated defenses and induced exploitable patches, a 59.1% evasion rate. The study's code reviewer detected 45 of those 110 vulnerable patches when shown the motivating issue, versus 79 when reviewing the patch without the issue narrative.

Why it matters: the issue can become a persuasive cover story inside the review context. Request provenance and patch evidence belong in separate channels, with the patch judged against repository policy and security invariants before the narrative is considered.

Stack fit: untrusted-data boundaries, coding-agent admission, and merge authorization.

Implementable now:
- require maintainer or trusted-policy admission before untrusted issues trigger an agent;
- run one artifact-centered review that excludes the issue narrative;
- compare the diff against repository invariants, static analysis, tests, and exploit-oriented security checks;
- prevent agents from weakening tests or analysis configuration without explicit approval;
- keep merge and deployment authority outside the issue-solving agent.

Caveat: the attacker begins with a known vulnerable patch and working exploit, the evaluation covers automated defenses rather than real maintainer merge decisions, and the study does not establish the same rate for novel vulnerabilities or other ecosystems.

Artifact status: no public implementation repository was resolved from the primary source during this scan.

Implementability score: **0.83**

Core source: [AgentTrickster v1](https://arxiv.org/abs/2612.26660v1)

## Working conclusion

A ticket can request work, but it cannot authorize the resulting effect. Separate issue admission, artifact review, merge approval, and deployment receipts so persuasive context cannot collapse the trust boundary.

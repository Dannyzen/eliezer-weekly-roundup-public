# Strategy daily analysis: 2026-12-05

The key strategic finding is that request-level permission is insufficient when the backend expands a permitted operation to related objects.

## 1. Authorize the backend projection, not only the tool arguments

[OverReach](https://arxiv.org/abs/2612.04826v1) demonstrates a gap between MCP gateway policy and backend behavior. A gateway can permit a call whose named tool and arguments are in scope, while the backend returns or changes related objects outside the grant. Examples include issue dependency reads and comment-generated cross-references.

Why it matters: least privilege fails when policy models the request but not the backend projection. Tool name, arguments, and an approved target do not prove which records a shared credential will reveal or mutate.

Strategy fit: agent gateway governance, execution control, scoped grants, principal identity, and effect receipts.

Practical methods worth exploring now:
- run backend calls under the narrowest user or project principal available;
- preflight or simulate the set of objects a call can reach;
- compare actual returned and changed object identities with the grant;
- block or redact out-of-grant projection results;
- record grant, principal, relation state, and touched objects in one receipt;
- test benign and violating witness pairs with identical tool arguments.

Evidence: the artifact includes 58 Gitea cases, 21 GitLab cases, synthetic testbeds, frozen policies, harnesses, oracle logic, and analysis outputs. The paper also reports that a GitLab project access token stopped all 28 measured cross-project cells without refusing the tested benign calls, showing that backend principal scope can close failures that request policy cannot see.

Artifact status: [lamnguyentt92/overreach-conf](https://github.com/lamnguyentt92/overreach-conf) resolves with a populated MIT-licensed tree and versioned research artifacts. It was inspected read-only and not executed. The work is a single-author preprint and still needs independent replication.

Implementability score: **0.82**

Core source: [OverReach v1](https://arxiv.org/abs/2612.04826v1)

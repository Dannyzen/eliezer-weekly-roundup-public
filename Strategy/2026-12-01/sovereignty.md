# Strategy daily analysis: 2026-12-01

Today's strategy signal is that client identity and user approval must bind to a concrete execution boundary. A remembered credential or friendly application name is weaker than verified publisher identity, service-level capability policy, optimistic concurrency, and a receipt for the resulting effect.

## 1. Bind local MCP trust to verified client identity and scoped mutation policy

iMCP 1.9.0 can approve a stdio client by the code signature of the application that launches it. The approval names the signing identifier and verified publisher, and later versions of the same app can reconnect without a pasted credential. The release also adds per-service switches for change-making tools, keeps Notes and Files writes off by default, confines file tools to selected roots, requires a last-seen modified time or SHA-256 before replacement unless overwrite is explicit, and uses the verified client identity in the photo picker.

This is a stronger local-agent boundary than a self-reported client name or copied bearer credential. It still has an honest limit: software running as the same user outside App Sandbox can start a trusted client with commands of its choice. Code-signature trust identifies the launcher. It does not prove user intent for each invocation.

Fit in the stack: local MCP gateway and execution control. Use verified process identity as one input to policy, then preserve service scope, write enablement, object version, and action receipts at call time.

Worth exploring now:
- [mattt/iMCP](https://github.com/mattt/iMCP), inspected read-only
- code-signature or workload-identity based client admission
- separate read and write tool catalogs per service
- folder and calendar allowlists resolved before tool exposure
- compare-and-set writes using modified time or content hash
- explicit approval for consequential calls even from trusted clients

Caveat: the signature verifier is macOS-specific, and same-user software can still drive an approved client. Other platforms need equivalent workload identity plus a separate invocation authorization layer.

Implementability score: **0.88**

Core source: [iMCP 1.9.0](https://github.com/mattt/iMCP/releases/tag/1.9.0)

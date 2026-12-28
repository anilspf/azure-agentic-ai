# Security model

## Trust boundaries

1. Human operator: authenticates through Entra ID and approves specific change requests.
2. Supervisor: coordinates agents but has no Azure write permissions.
3. Monitoring agent: Monitoring Reader only.
4. Security agent: Reader + Security Reader.
5. Deployment agent: no Azure write permissions in baseline; requests changes through a controlled workflow.
6. MCP executor: no Azure write permissions in baseline; validates approved requests and is the future execution boundary.
7. Argo CD: Kubernetes namespace-scoped permissions; no subscription-wide Azure role.

## Approval contract

An approval must be bound to:
- requesting principal and approver principal
- action name and schema version
- exact resource ID and environment
- validated before/after values
- expiration time and unique request ID
- policy decision and audit correlation ID

Approval is not a blanket permission. Any changed parameter requires a new approval.

## Production controls to add before enabling writes

- Custom Azure role with exact `Actions` and `NotActions`.
- Scope role assignment to a dedicated resource group or individual resource.
- MCP allowlist for resource IDs and operations.
- Policy engine and schema validation.
- Deny arbitrary command execution and arbitrary ARM templates.
- Rate limits, idempotency keys, timeouts, and audit trail.
- Break-glass process outside the agent.

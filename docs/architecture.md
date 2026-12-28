# Architecture

- Private AKS API endpoint, public FQDN disabled.
- VNet with separate AKS and private-endpoint subnets.
- AKS managed identity for cluster operations.
- Entra integration and Azure RBAC for Kubernetes authorization.
- OIDC issuer and Workload Identity enabled.
- Separate user-assigned managed identity per agent.
- Azure OpenAI access will use a dedicated workload identity and private endpoint in the next phase.
- Argo CD deploys workloads from Git; it does not receive Azure subscription Contributor.
- MCP write operations remain disabled until approval enforcement and a narrowly scoped custom role are implemented.

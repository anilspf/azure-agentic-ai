# Azure Secure Agentic AI Platform

Private AKS + Terragrunt + Azure OpenAI + Entra Workload Identity + Argo CD.

## Deployment sequence

1. Bootstrap the Terraform remote-state storage (local state).
2. Configure `infrastructure/live/dev/terragrunt.hcl` with your subscription and tenant IDs.
3. Deploy `network`, then `aks`, then `identities` with Terragrunt.
4. Connect from a machine with private VNet connectivity (VPN/peering/Bastion-connected runner).
5. Install Argo CD and deploy the platform from the separate GitOps repository.

## Prerequisites

- Azure subscription with permissions to create resource groups, networking, AKS, identities and role assignments.
- Azure CLI, Terraform, Terragrunt, kubectl.
- A private network path to the AKS API endpoint before using kubectl.
- A GitHub Actions self-hosted runner or other private runner for private-cluster GitOps operations.

## Important security notes

- The bootstrap storage account is created with public network access enabled to allow initial setup. Restrict its network access to your trusted admin/runner egress IPs or private endpoint before production use.
- The AKS API server is private and its public FQDN is disabled.
- Agent managed identities are separate. Monitoring receives Monitoring Reader; security receives Reader and Security Reader.
- MCP executor and deployment identities intentionally receive **no write role assignments** in this baseline. Add a narrowly scoped custom role only after the approval workflow and exact action/resource scope are implemented and reviewed.
- Argo CD does not receive Azure subscription permissions. Its Kubernetes permissions are configured separately in the cluster.
- This is a secure starting baseline, not a completed production certification. Validate region/SKU/quota availability, private DNS resolution, egress requirements, policies, backup, and cost before applying.

## Bootstrap state

```bash
cd infrastructure/bootstrap
terraform init
terraform apply
```

Copy the outputs into `infrastructure/live/dev/terragrunt.hcl`. Also set the tenant ID in `infrastructure/live/dev/aks/terragrunt.hcl`.

## Deploy infrastructure

```bash
cd infrastructure/live/dev/network
terragrunt init
terragrunt plan
terragrunt apply

cd ../aks
terragrunt init
terragrunt plan
terragrunt apply

cd ../identities
terragrunt init
terragrunt plan
terragrunt apply
```

Run `terragrunt output` in each unit as needed. Never apply without reviewing the plan.

## Connect to private AKS

Run these commands from a host that can resolve/reach the private AKS API endpoint:

```bash
az login
az account set --subscription "<SUBSCRIPTION_ID>"
az aks get-credentials --resource-group rg-agentic-dev --name aks-agentic-dev
kubectl get nodes
```

The AKS cluster disables local accounts and uses Entra ID with Azure RBAC for Kubernetes authorization. Before connecting, assign your Entra security group the appropriate `Azure Kubernetes Service RBAC Cluster Admin` (or narrower) role on the AKS resource. The identity deploying Terraform also needs `Storage Blob Data Contributor` on the state container/storage account for Entra-authenticated backend access.

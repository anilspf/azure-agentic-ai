# Dev environment

Update the parent `terragrunt.hcl` placeholders before running Terragrunt.
Deploy in dependency order: network -> aks -> identities.
Private AKS requires private network connectivity for kubectl and in-cluster management.

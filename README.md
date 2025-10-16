# Terragrunt Evaluation Demo

This repository recreates the Terraform VPC stack using **Terragrunt** to evaluate pros/cons for multi-environment
management (DRY, remote state, dependencies).

## Structure
```
terragrunt-evaluation-demo/
  terragrunt.hcl
  live/
    dev/
      vpc/terragrunt.hcl
    prod/
      vpc/terragrunt.hcl
```
## Findings (example)
- ✅ Terragrunt improves reusability and environment orchestration
- ⚠️ Adds tool complexity and learning curve
- 🧩 For small teams/projects, plain Terraform may be simpler

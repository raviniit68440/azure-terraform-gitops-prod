# `infra/environments/`

> **Repository:** [azure-terraform-gitops-prod](https://github.com/raviniit68440/azure-terraform-gitops-prod)

## Overview
Environment-specific Terraform configurations (`dev`, `prod`) with isolated state and CAF naming.

## Contents

### Files
_No direct files (contains subdirectories)._

### Subdirectories
- `dev/`
- `prod/`

## Standards & Best Practices
- **Security & Compliance**: Aligned with CIS Azure Benchmarks & NIST SP 800-53.
- **CI/CD**: Validated automatically via GitHub Actions (`.github/workflows/`) and Azure DevOps (`pipelines/`).
- **Governance**: Enforces Cloud Adoption Framework (CAF) naming and tagging conventions.

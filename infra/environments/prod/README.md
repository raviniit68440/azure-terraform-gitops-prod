# `infra/environments/prod/`

> **Repository:** [azure-terraform-gitops-prod](https://github.com/raviniit68440/azure-terraform-gitops-prod)

## Overview
Production environment Terraform root module with hardened security, Zero-Trust defaults, and OIDC state.

## Contents

### Files
- `backend.tf`
- `locals.tf`
- `main.tf`
- `variables.tf`

### Subdirectories
_None_

## Standards & Best Practices
- **Security & Compliance**: Aligned with CIS Azure Benchmarks & NIST SP 800-53.
- **CI/CD**: Validated automatically via GitHub Actions (`.github/workflows/`) and Azure DevOps (`pipelines/`).
- **Governance**: Enforces Cloud Adoption Framework (CAF) naming and tagging conventions.

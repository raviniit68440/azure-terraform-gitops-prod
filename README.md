# Azure Enterprise GitOps (AKS) Landing Zone

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.9.0-623CE4?logo=terraform)
![Azure](https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?logo=microsoftazure)
![Security](https://img.shields.io/badge/Security-SAST%20%7C%20SCA%20%7C%20DAST-success)

Production Azure Kubernetes Service (AKS) GitOps platform with OIDC Workload Identity, Azure Container Registry (`AcrPull` RBAC, admin disabled), autoscaling node pools, and a GitOps Workload API.

## Architecture

```mermaid
flowchart LR
    GHA[GitHub Actions / ADO] -->|OIDC| TF[Terraform]
    TF --> RG[rg-gitops-prod-eus2-001]
    RG --> AKS[aks-gitops-prod-eus2-001<br/>OIDC + Workload Identity]
    RG --> ACR[acrgitopsprod001<br/>Premium / Admin Disabled]
    AKS -->|AcrPull RBAC| ACR
    GHA -->|SAST/SCA/DAST| APP[GitOps Workload API]
```

## Zero-Trust & Compliance Baseline

| Control | Standard | Implementation |
|---|---|---|
| Workload Identity | CIS AKS 5.1 | `oidc_issuer_enabled = true`, `workload_identity_enabled = true` |
| ACR Admin Disabled | CIS Azure 9.1 | `admin_enabled = false` + `AcrPull` RBAC |
| Autoscaling | FinOps + Reliability | `enable_auto_scaling = true` (min 2, max 5) |

## Repository Structure

```text
├── .github/workflows/
│   ├── infra-cicd.yml          # Terraform fmt/validate, tfsec, checkov, OIDC plan/apply
│   └── app-cicd.yml            # pytest, bandit, semgrep, pip-audit, trivy, deploy, OWASP ZAP
├── pipelines/
│   ├── azure-pipelines-infra.yml
│   └── azure-pipelines-app.yml
├── infra/
│   ├── environments/
│   │   ├── dev/
│   │   └── prod/
│   └── modules/
└── app/                        # Hardened non-root FastAPI microservice + Dockerfile + tests
```

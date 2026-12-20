# Azure Enterprise GitOps (AKS) Landing Zone

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.9.0-623CE4?logo=terraform)
![Azure](https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?logo=microsoftazure)
![Security](https://img.shields.io/badge/Security-SAST%20%7C%20SCA%20%7C%20DAST-success)
![CAF](https://img.shields.io/badge/Framework-Azure%20CAF-blue)

## Executive Summary

Production Azure Kubernetes Service (AKS) GitOps platform with OIDC Workload Identity, Azure Container Registry (`AcrPull` RBAC, admin disabled), autoscaling node pools, and a GitOps Workload API.

## Architecture Diagram

```mermaid
flowchart LR
    GHA[GitHub Actions / ADO] -->|OIDC| TF[Terraform]
    TF --> RG[rg-gitops-prod-eus2-001]
    RG --> AKS[aks-gitops-prod-eus2-001<br/>OIDC + Workload Identity]
    RG --> ACR[acrgitopsprod001<br/>Premium / Admin Disabled]
    AKS -->|AcrPull RBAC| ACR
    GHA -->|SAST/SCA/DAST| APP[GitOps Workload API]
```

## Zero-Trust, Compliance & Governance Matrix

| Control | Standard | Implementation |
|---|---|---|
| Workload Identity | CIS AKS 5.1 | `oidc_issuer_enabled = true`, `workload_identity_enabled = true` |
| ACR Admin Disabled | CIS Azure 9.1 | `admin_enabled = false` + `AcrPull` RBAC |
| Autoscaling | FinOps + Reliability | `enable_auto_scaling = true` (min 2, max 5) |

## CI/CD & DevSecOps Pipeline Architecture

### 1. GitHub Actions (`.github/workflows/`)
- **`infra-cicd.yml`**:
  - `terraform fmt -check` & `terraform validate`
  - **IaC SAST**: `tfsec` (hard-fail on high/critical) & `checkov` (SARIF uploaded to GitHub Security tab)
  - **OIDC Authentication**: Passwordless `azure/login@v2` using federated credentials
  - **Plan & Apply**: Automated `terraform plan` on PRs; gated `terraform apply` on `main`
- **`app-cicd.yml`** *(where applicable)*:
  - **Unit Tests**: `pytest`
  - **SAST**: `bandit` & `semgrep` (`p/python`, `p/owasp-top-ten`)
  - **SCA**: `pip-audit` for Python dependencies & `trivy` for container image vulnerabilities
  - **DAST**: `OWASP ZAP` baseline scan post-deployment

### 2. Azure DevOps (`pipelines/`)
- **`azure-pipelines-infra.yml`**: Multi-stage pipeline (`Validate_And_SAST` → `Plan` → `Apply` with `production` environment approval gate).
- **`azure-pipelines-app.yml`** *(where applicable)*: Multi-stage pipeline (`SAST_And_SCA` → `Build_And_Trivy` → `Deploy_And_DAST`).

---

## Prerequisites & OIDC Setup

1. **Azure CLI** (`>= 2.60`) & **Terraform** (`>= 1.9.0`)
2. **Remote State Backend**:
   ```bash
   az group create -n rg-tfstate-prod -l eastus2
   az storage account create -n sttfstateprod001 -g rg-tfstate-prod --sku Standard_LRS --min-tls-version TLS1_2
   az storage container create -n tfstate --account-name sttfstateprod001
   ```
3. **GitHub Secrets**: Configure `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, and `AZURE_SUBSCRIPTION_ID` for OIDC.

## Quick Start

```bash
cd infra/environments/prod || cd infra
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

# 🌐 Omni Deploy Action

> **Secure, multi-cloud CI/CD deployment for static sites and infrastructure-as-code.**
>
> Powered by [CDK for Terraform (CDKTF)](https://developer.hashicorp.com/terraform/cdktf) — designed for **financial-grade environments**.

![GitHub Marketplace](https://img.shields.io/badge/GitHub%20Action-Omni--Deploy-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Security](https://img.shields.io/badge/security-verified-brightgreen)
![Terraform](https://img.shields.io/badge/terraform-CDKTF-purple)

---

## 🧭 Overview

**Omni Deploy Action** simplifies secure multi-cloud deployments through GitHub Actions.  
It abstracts away Terraform, CDKTF, and provider setup — enabling you to deploy to AWS, GCP, Hetzner, and more using a single workflow.

Built with **regulator-level security** in mind, Omni Deploy meets the requirements of financial institutions (APRA CPS 234, SOC 2, ISO 27001).

---

## 🚀 Quick Start

Deploy your static website with one workflow:

```yaml
name: Deploy
on: [push]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - uses: your-org/omni-deploy-action@v1
        with:
          provider: aws
          path: ./dist
          domain: myapp.example.com
```

## 🧩 Features
- 🌍 Multi-cloud support: AWS, GCP, Hetzner (extensible)
- 🧱 Infrastructure as Code: Fully managed via CDKTF
- 🔐 Financial-grade security: OIDC federation, least privilege, encrypted state
- 🪶 Lightweight developer experience: No Terraform config or backend setup required
- 🪄 Custom domains + SSL: Auto-provision via CloudFront/Route53 or GCP equivalents
- 🪣 Immutable deployments: Remote state, deterministic hashing
- 📜 Audit trail: Immutable deployment logs + SBOM generation
- 🧩 Compliance-ready: Aligns with APRA CPS 234, SOC 2, ISO 27001

## ⚙️ Inputs
| Name       | Description                              | Required | Example       |
| ---------- | ---------------------------------------- | -------- | ------------- |
| `provider` | Cloud provider (`aws`, `gcp`, `hetzner`) | ✅        | `aws`         |
| `path`     | Path to static site directory            | ✅        | `./dist`      |
| `domain`   | Custom domain (optional)                 | ❌        | `example.com` |


## 🔒 Security & Compliance
Omni Deploy Action follows financial regulator-level controls:

| Control Area          | Implementation                                |
| --------------------- | --------------------------------------------- |
| **Identity**          | OIDC → IAM Role assumption (no static keys)   |
| **Access Control**    | Scoped IAM roles (least privilege)            |
| **Encryption**        | TLS + AES-256 at rest and in transit          |
| **Secrets**           | GitHub Encrypted Secrets, no local storage    |
| **Provenance**        | Cosign-signed container, SBOM per release     |
| **Change Management** | Branch protection + PR reviews required       |
| **Auditability**      | Immutable deployment logs & traceable outputs |
| **Rollback**          | Automatic rollback on failed `apply`          |


## 🧱 Example: Secure AWS Deployment (OIDC)

```yaml
name: Deploy to AWS

on:
  push:
    branches: [main]

permissions:
  id-token: write
  contents: read

jobs:
  deploy:
    runs-on: ubuntu-latest
    environment: production
    steps:
      - uses: actions/checkout@v4
      - uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: arn:aws:iam::123456789012:role/github-omni-deployer
          aws-region: us-east-1
      - uses: your-org/omni-deploy-action@v1
        with:
          provider: aws
          path: ./dist
          domain: finance.example.com
```

## 🧾 Outputs
| Name            | Description                       | Example                       |
| --------------- | --------------------------------- | ----------------------------- |
| `url`           | Public endpoint for deployed site | `https://finance.example.com` |
| `deployment_id` | Unique hash of deployment plan    | `8d39ab7`                     |
| `provider`      | Cloud provider used               | `aws`                         |


## 🛡️ Compliance Mapping
| Control Area            | Implemented Measure                   |
| ----------------------- | ------------------------------------- |
| **Identity Management** | OIDC + IAM role assumption            |
| **Access Control**      | Scoped IAM permissions                |
| **Encryption**          | TLS / AES-256                         |
| **Change Control**      | Branch protection + peer review       |
| **Provenance**          | Signed container + SBOM               |
| **Auditability**        | Append-only logs per commit           |
| **DR & Rollback**       | Auto-rollback via CDKTF state restore |


## 🧰 Development
To build and test locally:

```bash
git clone https://github.com/your-org/omni-deploy-action.git
cd omni-deploy-action
docker build -t omni-deploy .
docker run -it omni-deploy aws ./dist example.com
```

## 🧩 Roadmap

- [] Multi-cloud failover (DNS latency routing)
- [] Cost forecasting (Terraform cost API)
- [] Secret rotation & keyless signing
- [] Policy-as-Code (OPA for CDKTF)
- [] Prometheus metrics export

## 📜 License
MIT © Your Organization

🏗️ Repository Structure

```sh
omni-deploy-action/
├── action.yml
├── Dockerfile
├── entrypoint.sh
├── stacks/
│   ├── aws/
│   ├── gcp/
│   └── hetzner/
└── README.md
```


## 🤝 Contributing

Contributions are welcome!

Please ensure all pull requests:
- Include tests or verifiable examples.
- Pass pre-commit hooks (shellcheck, hadolint, npm audit).
- Include updated documentation if changing behavior.

Omni Deploy Action — Multi-cloud deployments made secure, compliant, and effortless.

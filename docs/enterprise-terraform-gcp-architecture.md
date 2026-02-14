# Enterprise-Grade Terraform Architecture on GCP

## 1) Repository strategy

Use **two layers of repositories**:

1. **Reusable modules repository** (single repo)
   - Owns composable infrastructure modules such as:
     - `gke`
     - `cloud-run`
     - `gcs`
   - Versioned with semantic tags (`v1.0.0`, `v1.1.0`, etc.).
   - Breaking changes require major version bump.

2. **Environment repositories** (one repo per environment)
   - `infra-dev`
   - `infra-staging`
   - `infra-prod`
   - Each repo consumes remote modules from the modules repo via pinned Git tags.
   - Each repo has its own CI/CD and applies only to one environment.

This model gives strong blast-radius control and clean promotion workflows.

## 2) Module consumption via Git source + version tags

Pin every module to an immutable tag:

```hcl
module "gke" {
  source = "git::https://github.com/<org>/terraform-gcp-modules.git//modules/gke?ref=v1.2.0"
}
```

Best practices:
- Never consume `main` or floating refs in production.
- Promote by pull request that updates `ref=` versions.
- Maintain module changelog and upgrade guides.

## 3) Remote backend and state isolation

Use GCS backend for every environment repository.

- One state bucket per organization or per environment (both valid).
- Use unique prefixes per stack/component for isolation.
- Enable bucket versioning and optional retention policies.
- Enforce least-privilege IAM on backend bucket.

Example isolation pattern:
- `bucket = "tf-state-enterprise"`
- `prefix = "dev/network"`, `"dev/platform"`, `"prod/platform"`, etc.

## 4) Recommended directory model

### Modules repository

- `modules/gke`
- `modules/cloud-run`
- `modules/gcs`
- `examples/` per module
- `README.md`, `CHANGELOG.md`

### Environment repository

- `environments/dev`
- `environments/staging`
- `environments/prod`
- shared `providers.tf`, `versions.tf`, and optional wrapper scripts

## 5) Delivery workflow

1. Build/modify module in modules repo.
2. Validate (fmt, validate, tests) and merge.
3. Create semantic tag release (`vX.Y.Z`).
4. Update environment repo module references to new tag.
5. Run `plan` in CI for target environment.
6. Approve and apply with protected branch / manual gate for prod.

## 6) CI/CD controls

For both repo types:
- `terraform fmt -check`
- `terraform init -backend=false`
- `terraform validate`

For environment repos:
- PR: `terraform plan`
- Main branch: gated `terraform apply`
- Use workload identity / OIDC federation for short-lived credentials.

## 7) Governance and security

- Enforce branch protection and required reviewers.
- Require CODEOWNERS for module and environment critical paths.
- Scan IaC with policy tools (Sentinel/OPA/Conftest/tfsec/checkov).
- Restrict who can apply in staging/prod.
- Keep state bucket encrypted and audited.

## 8) Scaling pattern

As platform grows:
- Split by domain stacks (network, platform, data, apps).
- Keep small state files and low coupling.
- Introduce orchestration (e.g., CI matrix, Terragrunt, or pipeline stages) only when needed.
- Treat modules as products with version lifecycle and deprecation policy.

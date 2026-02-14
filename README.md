# Enterprise Terraform Architecture for GCP

This repository contains a **reference architecture** for building an enterprise-grade Terraform platform on Google Cloud with:

- A dedicated **modules repository** for reusable infrastructure components.
- Separate **environment repositories** for `dev`, `staging`, and `prod`.
- **Remote module consumption** over Git with semantic version tags.
- **GCS remote backend** with per-environment state isolation.

## What is included

- `docs/enterprise-terraform-gcp-architecture.md`: Opinionated architecture and operating model.
- `templates/modules-repo/`: Suggested reusable module repository layout (`gke`, `cloud-run`, `gcs`).
- `templates/environment-repo/`: Suggested per-environment repository layout consuming modules from Git tags.

Use these templates as a starting point for your organization’s own repositories.

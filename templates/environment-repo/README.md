# environment repo template

A template for a single environment repository (`dev`, `staging`, or `prod`).

## Key principles

- This repo owns one environment only.
- Modules are consumed from the remote modules repository with pinned tags.
- Terraform state is isolated in GCS backend prefix.

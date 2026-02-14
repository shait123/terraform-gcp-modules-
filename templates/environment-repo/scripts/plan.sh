#!/usr/bin/env bash
set -euo pipefail

ENVIRONMENT="${1:-dev}"

terraform -chdir="environments/${ENVIRONMENT}" init
terraform -chdir="environments/${ENVIRONMENT}" plan

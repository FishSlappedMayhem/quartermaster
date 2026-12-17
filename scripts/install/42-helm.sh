#!/usr/bin/env bash
# Helm, latest v4 release, using its official installer (which verifies checksums).
# https://helm.sh/docs/intro/install/
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

if command -v helm > /dev/null 2>&1; then
    echo "helm already present; skipping install"
else
    curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-4 | bash
fi

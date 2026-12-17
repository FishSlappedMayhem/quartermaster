#!/usr/bin/env bash
# Helm, latest v4 release, using the official installer from a fixed version of
# its repository. The installer verifies the download's checksum.
# https://helm.sh/docs/intro/install/
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

if command -v helm > /dev/null 2>&1; then
    echo "helm already present; skipping install"
else
    curl -fsSL https://raw.githubusercontent.com/helm/helm/v4.3.3/scripts/get-helm-4 | bash
fi

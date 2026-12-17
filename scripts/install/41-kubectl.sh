#!/usr/bin/env bash
# kubectl, latest stable release, checked against its published checksum.
# https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

if command -v kubectl > /dev/null 2>&1; then
    echo "kubectl already present; skipping install"
    exit 0
fi

url="https://dl.k8s.io/release/$(curl -fsSL https://dl.k8s.io/release/stable.txt)/bin/linux/$(dpkg --print-architecture)/kubectl"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
curl -fsSL "$url" -o "$tmp"
echo "$(curl -fsSL "$url.sha256")  $tmp" | sha256sum --check --quiet
install -m 755 "$tmp" /usr/local/bin/kubectl

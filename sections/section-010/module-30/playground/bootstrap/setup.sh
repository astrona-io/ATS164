#!/usr/bin/env bash
set -euo pipefail
context="kind-astro-ats-164-playground-010-03"
if [[ "$(kubectl config current-context)" != "$context" ]]; then
  printf 'Refusing to operate on another Kubernetes context\n' >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
kubectl wait --for=condition=Ready nodes --all --timeout=180s
kubectl -n kube-system rollout status daemonset/kindnet --timeout=180s

#!/usr/bin/env bash
set -euo pipefail
context="${ASTRONA_KUBE_CONTEXT:-kind-astro-ats-164-lab-010-02-01}"
if [[ "$(kubectl config current-context)" != "$context" ]]; then
  printf 'Refusing to operate on another Kubernetes context\n' >&2
  exit 1
fi
solution_directory="$(cd "$(dirname "$0")" && pwd)"
first=$(kubectl -n starfleet-164-010-02-01 get configmap scout-start -o jsonpath='{.data.pods}' | cut -d' ' -f1)
kubectl -n starfleet-164-010-02-01 delete pod "$first"
kubectl apply -f "$solution_directory/scout-deployment.yaml"
kubectl -n starfleet-164-010-02-01 delete pod drifter
kubectl -n starfleet-164-010-02-01 rollout status deployment/scout --timeout=180s

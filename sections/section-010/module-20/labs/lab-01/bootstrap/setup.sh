#!/usr/bin/env bash
set -euo pipefail
context="${ASTRONA_KUBE_CONTEXT:-kind-astro-ats-164-lab-010-02-01}"
if [[ "$(kubectl config current-context)" != "$context" ]]; then
  printf 'Refusing to operate on another Kubernetes context\n' >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
kubectl apply -f "$lab_directory/bootstrap/manifests/start.yaml"
# Made imperatively on purpose: the Deployment starts without a last-applied annotation.
kubectl -n starfleet-164-010-02-01 create deployment scout --image=docker.io/library/nginx:1.30.8-alpine --replicas=3
kubectl -n starfleet-164-010-02-01 rollout status deployment/scout --timeout=180s
for attempt in $(seq 1 30); do
  [ "$(kubectl -n starfleet-164-010-02-01 get pods -l app=scout --no-headers | wc -l | tr -d ' ')" = 3 ] && break
  sleep 2
done
pods=$(kubectl -n starfleet-164-010-02-01 get pods -l app=scout -o jsonpath='{.items[*].metadata.name}')
kubectl -n starfleet-164-010-02-01 create configmap scout-start --from-literal=pods="$pods"
kubectl -n starfleet-164-010-02-01 run drifter --image=docker.io/library/nginx:1.30.8-alpine
kubectl -n starfleet-164-010-02-01 wait --for=condition=Ready pod/drifter --timeout=180s

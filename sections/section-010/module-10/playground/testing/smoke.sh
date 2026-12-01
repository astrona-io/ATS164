#!/usr/bin/env bash
set -euo pipefail
context="kind-astro-ats-164-playground-010-01"
if [[ "$(kubectl config current-context)" != "$context" ]]; then
  printf 'Refusing to operate on another Kubernetes context\n' >&2
  exit 1
fi
fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
[ "$(kubectl get nodes --no-headers | grep -c ' Ready ')" = 2 ] || fail 'two Ready nodes'
[ "$(kubectl -n starfleet get deployment bridge -o jsonpath='{.status.readyReplicas}')" = 3 ] || fail 'bridge has 3 ready pods'
victim=$(kubectl -n starfleet get pods -l app=bridge -o jsonpath='{.items[0].metadata.name}')
kubectl -n starfleet delete pod "$victim"
kubectl -n starfleet rollout status deployment/bridge --timeout=120s
for attempt in $(seq 1 30); do
  [ "$(kubectl -n starfleet get deployment bridge -o jsonpath='{.status.readyReplicas}')" = 3 ] && break
  sleep 2
done
[ "$(kubectl -n starfleet get deployment bridge -o jsonpath='{.status.readyReplicas}')" = 3 ] || fail 'deleted pod was replaced'
kubectl -n starfleet get pod "$victim" >/dev/null 2>&1 && fail 'deleted pod still exists'
kubectl -n starfleet scale deployment bridge --replicas=5
kubectl -n starfleet rollout status deployment/bridge --timeout=120s
[ "$(kubectl -n starfleet get pods -l app=bridge --no-headers | grep -c Running)" = 5 ] || fail 'scaled to 5'
kubectl -n starfleet scale deployment bridge --replicas=3
kubectl -n starfleet rollout status deployment/bridge --timeout=120s
echo 'PASS: smoke'

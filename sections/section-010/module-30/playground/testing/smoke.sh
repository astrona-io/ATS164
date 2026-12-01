#!/usr/bin/env bash
set -euo pipefail
context="kind-astro-ats-164-playground-010-03"
if [[ "$(kubectl config current-context)" != "$context" ]]; then
  printf 'Refusing to operate on another Kubernetes context\n' >&2
  exit 1
fi
fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
# grep -q quits at the first match; with pipefail that can kill the writer (SIGPIPE).
has() { grep "$@" >/dev/null; }
[ "$(kubectl get nodes --no-headers | grep -c ' Ready ')" = 2 ] || fail 'two Ready nodes'
runtimes=$(kubectl get nodes -o jsonpath='{range .items[*]}{.status.nodeInfo.containerRuntimeVersion}{"\n"}{end}')
printf '%s\n' "$runtimes" | has '^containerd://' || fail 'nodes run containerd'
kubectl get --raw /version | has '"gitVersion": "v1.35.0"' || fail 'API server is v1.35.0'
[ "$(kubectl -n kube-system get pods -l app=kindnet --no-headers | grep -c Running)" = 2 ] || fail 'kindnet runs on both nodes'
[ -z "$(kubectl get csidrivers --no-headers 2>/dev/null)" ] || fail 'no CSI driver expected'
kubectl get storageclass standard >/dev/null || fail 'standard storage class'
echo 'PASS: smoke'

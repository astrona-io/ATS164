#!/usr/bin/env bash
set -euo pipefail
context="kind-astro-ats-164-playground-010-02"
if [[ "$(kubectl config current-context)" != "$context" ]]; then
  printf 'Refusing to operate on another Kubernetes context\n' >&2
  exit 1
fi
fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
# grep -q quits at the first match; with pipefail that can kill the writer (SIGPIPE).
has() { grep "$@" >/dev/null; }
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
cat > "$work/scout.yaml" <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: scout
  namespace: starfleet
spec:
  replicas: 3
  selector:
    matchLabels:
      app: scout
  template:
    metadata:
      labels:
        app: scout
    spec:
      containers:
      - name: web
        image: docker.io/library/nginx:1.30.8-alpine
EOF
kubectl -n starfleet create deployment probe --image=docker.io/library/nginx:1.30.8-alpine --replicas=2
kubectl -n starfleet delete deployment probe
kubectl apply -f "$work/scout.yaml" | has created || fail 'first apply creates'
kubectl -n starfleet rollout status deployment/scout --timeout=180s
kubectl apply -f "$work/scout.yaml" | has unchanged || fail 'second apply is unchanged'
[ "$(kubectl -n starfleet get pods -l app=scout -o 'jsonpath={.items[0].metadata.ownerReferences[0].kind}')" = ReplicaSet ] || fail 'pods owned by a ReplicaSet'
kubectl -n kube-system get pods -l component=kube-controller-manager --no-headers | has Running || fail 'controller manager runs'
kubectl -n starfleet run drifter --image=docker.io/library/nginx:1.30.8-alpine
kubectl -n starfleet wait --for=condition=Ready pod/drifter --timeout=120s
kubectl -n starfleet delete pod drifter
sleep 3
kubectl -n starfleet get pod drifter >/dev/null 2>&1 && fail 'bare pod stays deleted'
kubectl -n starfleet get deployment scout -o yaml | has last-applied-configuration || fail 'last-applied annotation'
sed -i.bak 's/replicas: 3/replicas: 4/' "$work/scout.yaml"
set +e; kubectl diff -f "$work/scout.yaml" >/dev/null; status=$?; set -e
[ "$status" = 1 ] || fail "diff exit status 1, got $status"
kubectl apply -f "$work/scout.yaml" | has configured || fail 'apply configures'
kubectl -n starfleet rollout status deployment/scout --timeout=120s
kubectl -n starfleet scale deployment scout --replicas=6
kubectl apply -f "$work/scout.yaml"
kubectl -n starfleet rollout status deployment/scout --timeout=120s
[ "$(kubectl -n starfleet get deployment scout -o jsonpath='{.spec.replicas}')" = 4 ] || fail 'apply undoes drift'
kubectl delete -f "$work/scout.yaml"
echo 'PASS: smoke'

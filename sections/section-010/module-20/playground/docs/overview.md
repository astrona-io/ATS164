# Playground Guide: Write, Apply And Change A Manifest

This playground is a kind cluster with one control plane node and one worker node, and an empty namespace `starfleet`. You create every object yourself while you read the module.

## Connect to the playground

The terminal of the browser workspace is already connected. To work from a shell on your own computer instead, select the playground's kubeconfig and check the context:

```sh
export KUBECONFIG="$(astrona kubeconfig ats-164-playground-010-02)"
test "$(kubectl config current-context)" = "kind-astro-ats-164-playground-010-02" || exit 1
```

## Write the manifest

Open `scout.yaml` in `nano` and add this:

```yaml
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
```

## Apply, look, change

```sh
kubectl apply -f scout.yaml
kubectl -n starfleet rollout status deployment/scout
kubectl -n starfleet get deployments,replicasets,pods
```

Change `replicas` to 4 in the file, then compare and apply:

```sh
kubectl diff -f scout.yaml
kubectl apply -f scout.yaml
```

Scale by hand, then apply the file again and see it win:

```sh
kubectl -n starfleet scale deployment scout --replicas=6
kubectl apply -f scout.yaml
kubectl -n starfleet get deployment scout
```

## A bare pod

```sh
kubectl -n starfleet run drifter --image=docker.io/library/nginx:1.30.8-alpine
kubectl -n starfleet delete pod drifter
kubectl -n starfleet get pods
```

Nothing brings `drifter` back.

## Clean up

```sh
kubectl delete -f scout.yaml
```

The summary page of the module removes the playground.

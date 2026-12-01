# Playground Guide: Watch Kubernetes Keep Three Pods Running

This playground is a kind cluster with one control plane node and one worker node. The namespace `starfleet` runs the Deployment `bridge` with three nginx pods. Use it while you read the module.

## Connect to the playground

The terminal of the browser workspace is already connected. To work from a shell on your own computer instead, select the playground's kubeconfig and check the context:

```sh
export KUBECONFIG="$(astrona kubeconfig ats-164-playground-010-01)"
test "$(kubectl config current-context)" = "kind-astro-ats-164-playground-010-01" || exit 1
```

The `test` line stops the shell when the context belongs to another cluster.

## Look at the cluster

List the nodes and the pods, with the node each pod runs on:

```sh
kubectl get nodes
kubectl -n starfleet get deployments
kubectl -n starfleet get pods -o wide
```

Both nodes are `Ready`, the Deployment shows `3/3`, and every pod runs on the worker node.

## Delete a pod

Copy one pod name from the list and delete it, then list the pods again:

```sh
kubectl -n starfleet delete pod <pod-name>
kubectl -n starfleet get pods
```

A new pod with a new name and a short age replaces the deleted one.

## Scale and scale back

```sh
kubectl -n starfleet scale deployment bridge --replicas=5
kubectl -n starfleet get pods
kubectl -n starfleet scale deployment bridge --replicas=3
```

Five pods run after the first command, and three after the last.

## Clean up

Nothing to clean up: the summary page of the module removes the playground.

# Playground Guide: Find The Open Standards On Your Nodes

This playground is a kind cluster with one control plane node and one worker node. It runs only the parts of Kubernetes itself. Use it while you read the part Open Standards.

## Connect to the playground

The terminal of the browser workspace is already connected. To work from a shell on your own computer instead, select the playground's kubeconfig and check the context:

```sh
export KUBECONFIG="$(astrona kubeconfig ats-164-playground-010-03)"
test "$(kubectl config current-context)" = "kind-astro-ats-164-playground-010-03" || exit 1
```

## Version and release

```sh
kubectl get --raw /version
```

`gitVersion` shows the minor version `1.35` and the patch release `0`.

## The container runtime (CRI)

```sh
kubectl get nodes -o wide
```

The last column, `CONTAINER-RUNTIME`, names the runtime the kubelet talks to through CRI.

## The network plugin (CNI)

```sh
kubectl -n kube-system get pods -l app=kindnet -o wide
```

One kindnet pod runs on each node.

## Storage (CSI)

```sh
kubectl get csidrivers
kubectl get storageclass
```

No CSI driver is registered; the `standard` storage class uses kind's local-path provisioner.

The summary page of the module removes the playground.

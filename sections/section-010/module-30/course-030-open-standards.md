# Open Standards

Kubernetes does not run containers, connect pods or store data by itself. It hands each of these jobs to other software through a published interface. Because the interfaces are open standards, you can choose the container runtime, the network plugin and the storage system, and Kubernetes works with all of them. This part names the four standards and finds two of them at work on your playground.

## OCI: the container image and runtime format

The Open Container Initiative (OCI) is a Linux Foundation project, founded in 2015, that defines how containers are packaged and run. It publishes three specifications:

- **Image specification:** the format of a container image, so an image built with Docker, Podman or any other tool runs everywhere.
- **Runtime specification:** how a low-level runtime such as runc starts a container from an unpacked image.
- **Distribution specification:** how registries such as Docker Hub store and hand out images.

Thanks to OCI, the image `docker.io/library/nginx:1.30.8-alpine` that Podman runs on your laptop is the same image that Kubernetes runs on a node.

## CRI: the kubelet and the container runtime

The kubelet is the Kubernetes agent on every node. It does not start containers itself. It talks to a container runtime through the Container Runtime Interface (CRI), a gRPC API defined by Kubernetes. Any runtime that speaks CRI can run Kubernetes pods; containerd and CRI-O are the two most common.

`kubectl get nodes -o wide` shows the runtime of each node in the last column:

```sh
kubectl get nodes -o wide
```

```text
NAME                                            STATUS   ROLES           AGE   VERSION   INTERNAL-IP   EXTERNAL-IP   OS-IMAGE                         KERNEL-VERSION           CONTAINER-RUNTIME
astro-ats-164-playground-010-03-control-plane   Ready    control-plane   12m   v1.35.0   10.89.0.19    <none>        Debian GNU/Linux 12 (bookworm)   7.1.4-200.fc44.aarch64   containerd://2.2.0
astro-ats-164-playground-010-03-worker          Ready    <none>          12m   v1.35.0   10.89.0.18    <none>        Debian GNU/Linux 12 (bookworm)   7.1.4-200.fc44.aarch64   containerd://2.2.0
```

Both nodes run containerd 2.2.0, a CNCF graduated project. The `KERNEL-VERSION` is the kernel of the machine that runs your container engine, because kind nodes are containers; it differs on your computer. Kubernetes once had built-in code to talk to Docker Engine, called dockershim. It was removed in Kubernetes 1.24, and since then every runtime is reached through CRI.

## CNI: the network plugin

Every pod gets its own IP address, and every pod can reach every other pod. Kubernetes defines this network model, but a network plugin builds it. The plugin plugs in through the Container Network Interface (CNI), a CNCF project. When a pod starts, the runtime calls the CNI plugin, which gives the pod its network interface and its address.

kind installs a small network plugin called kindnet. It runs as one pod on every node:

```sh
kubectl -n kube-system get pods -l app=kindnet -o wide
```

```text
NAME            READY   STATUS    RESTARTS   AGE   IP           NODE                                            NOMINATED NODE   READINESS GATES
kindnet-ppt76   1/1     Running   0          12m   10.89.0.18   astro-ats-164-playground-010-03-worker          <none>           <none>
kindnet-r7pxq   1/1     Running   0          12m   10.89.0.19   astro-ats-164-playground-010-03-control-plane   <none>           <none>
```

Production clusters often use other CNI plugins, such as Calico or Cilium, which add features like network policies. The pods do not notice the difference, because all plugins follow the same interface.

## CSI: the storage driver

The Container Storage Interface (CSI) connects Kubernetes to storage systems: cloud disks, network file systems and storage appliances. A storage vendor writes one CSI driver, and it works with every Kubernetes cluster and every other orchestrator that supports CSI. The registered drivers of a cluster are `CSIDriver` objects:

```sh
kubectl get csidrivers
```

```text
No resources found
```

Your playground has no CSI driver. kind provisions volumes with its own small local-path provisioner, which is enough for a test cluster. A cluster in a public cloud lists the cloud provider's CSI driver here.

![Diagram: the kubelet in the middle, connected through CRI to the container runtime, through CNI to the network plugin and through CSI to the storage driver; OCI images flow from a registry to the runtime](images/open-standards.svg)

The drawing puts the four standards together. OCI describes the images. CRI connects the kubelet to the runtime. CNI connects the runtime to the network plugin. CSI connects Kubernetes to the storage driver. Each interface lets you swap the software behind it without changing Kubernetes.

You now know the four open standards and have found the runtime and the network plugin on your playground. The summary page collects the key ideas of the module.

## Common pitfalls

> [!WARNING]
> - Removing dockershim did not stop Docker images from working. Images built with Docker follow the OCI image specification and run on containerd and CRI-O.
> - CNI, CRI and CSI are interfaces, not products. You still install a network plugin, a runtime and storage drivers that implement them.
> - kind's local-path provisioner is fine for tests but keeps data on one node; it is not a CSI driver for production storage.

# What An Orchestrator Does

The last part listed the jobs of running containers on many machines: placement, restart, scaling, updates and networking. This part shows Kubernetes doing the first three on your playground, so you can see what "the orchestrator does it for you" means in practice.

Kubernetes does not run a container on its own. It runs a pod: the smallest unit Kubernetes manages, with one or more containers that share a network address. A Deployment is an object that keeps a chosen number of identical pods running. Your playground already has one, called `bridge`.

## Look at the Deployment

The `kubectl get deployments` command lists the Deployments of a namespace. The `-n starfleet` option picks the namespace `starfleet`:

```sh
kubectl -n starfleet get deployments
```

```text
NAME     READY   UP-TO-DATE   AVAILABLE   AGE
bridge   3/3     3            3           6s
```

`READY 3/3` means that three pods are wanted and three are ready. You never told Kubernetes which node to use. Add `-o wide` to `kubectl get pods` to see where each pod runs:

```sh
kubectl -n starfleet get pods -o wide
```

```text
NAME                      READY   STATUS    RESTARTS   AGE   IP           NODE                                     NOMINATED NODE   READINESS GATES
bridge-5bc6dd9465-cknzr   1/1     Running   0          6s    10.244.1.4   astro-ats-164-playground-010-01-worker   <none>           <none>
bridge-5bc6dd9465-psqwc   1/1     Running   0          6s    10.244.1.3   astro-ats-164-playground-010-01-worker   <none>           <none>
bridge-5bc6dd9465-srsjb   1/1     Running   0          6s    10.244.1.2   astro-ats-164-playground-010-01-worker   <none>           <none>
```

The `NODE` column shows placement at work. A component of Kubernetes called the scheduler picked a node for each pod. All three landed on the worker node, because the control plane node does not take normal applications. Each pod also got its own IP address. The last part of each pod name and the IP addresses are made up when the pod starts, so they are different on your screen.

## Self-healing: a deleted pod comes back

Now play the failure. Delete one pod, as if its container had crashed or its node had failed. Copy one pod name from your own output:

```sh
kubectl -n starfleet delete pod bridge-5bc6dd9465-cknzr
```

```text
pod "bridge-5bc6dd9465-cknzr" deleted from starfleet namespace
```

List the pods again right away:

```sh
kubectl -n starfleet get pods
```

```text
NAME                      READY   STATUS              RESTARTS   AGE
bridge-5bc6dd9465-psqwc   1/1     Running             0          11s
bridge-5bc6dd9465-qzbgj   0/1     ContainerCreating   0          0s
bridge-5bc6dd9465-srsjb   1/1     Running             0          11s
```

The deleted pod is gone, and a new pod with a new name, age `0s`, is already being created. Nobody ran a restart command. The Deployment says three pods, the cluster had two, so Kubernetes started one more. That is self-healing: Kubernetes keeps working towards the number you asked for.

## Scaling: ask for more copies

To handle more traffic, you need more copies. The `kubectl scale` command changes the number of pods a Deployment wants. This number is called the replica count:

```sh
kubectl -n starfleet scale deployment bridge --replicas=5
```

```text
deployment.apps/bridge scaled
```

A few seconds later, five pods run:

```sh
kubectl -n starfleet get pods
```

```text
NAME                      READY   STATUS    RESTARTS   AGE
bridge-5bc6dd9465-5vgj2   1/1     Running   0          4s
bridge-5bc6dd9465-gznjl   1/1     Running   0          4s
bridge-5bc6dd9465-psqwc   1/1     Running   0          15s
bridge-5bc6dd9465-qzbgj   1/1     Running   0          4s
bridge-5bc6dd9465-srsjb   1/1     Running   0          15s
```

Kubernetes placed two new pods and started them. To undo the change, scale back to three pods. Kubernetes then stops two of them:

```sh
kubectl -n starfleet scale deployment bridge --replicas=3
```

## What else an orchestrator does

The playground showed placement, self-healing and scaling. Kubernetes does the other jobs too, and later courses of the track show each of them:

- **Rolling updates:** a Deployment replaces old pods with new ones a few at a time, and can roll back to the old version.
- **Service discovery and load balancing:** a Service gives a set of pods one stable name and address, and spreads requests over the pods.
- **Configuration and storage:** ConfigMaps, Secrets and volumes give pods their settings and disks on any node.
- **Autoscaling:** Kubernetes can change the replica count on its own, based on measured load such as CPU use.

In every case, you describe the result you want, and Kubernetes does the steps. You have now seen an orchestrator keep three pods alive, replace a lost one and add more on request. The next part explains where this way of working comes from.

## Common pitfalls

> [!WARNING]
> - Deleting a pod that a Deployment owns does not remove the application. The Deployment starts a new pod at once. To remove the application, delete the Deployment.
> - A new pod gets a new name and a new IP address. Never depend on the address of one pod; a Service gives a stable address.
> - `kubectl scale` changes the live object only. If the Deployment came from a YAML file, the next `kubectl apply` of that file sets the replica count back.

# Controllers And The Reconcile Loop

You handed Kubernetes a manifest that asks for three pods, and three pods appeared. No single command started them. This part shows which programs did, and how they keep doing it for as long as the Deployment exists.

## Desired state and current state

Two states matter for every object:

- **Desired state:** what you asked for, stored in the object's `spec`. For `scout`, that is three replicas of one nginx container.
- **Current state:** what really runs right now, reported in the object's `status` and visible as pods on the nodes.

When the two match, there is nothing to do. When they differ, something must act.

## Controllers

A controller is a program that watches one kind of object and works to make the current state match the desired state. Kubernetes ships with many controllers, one for each built-in object type. They run inside one control plane component, the kube-controller-manager. List it in your playground:

```sh
kubectl -n kube-system get pods -l component=kube-controller-manager
```

```text
NAME                                                                    READY   STATUS    RESTARTS   AGE
kube-controller-manager-astro-ats-164-playground-010-02-control-plane   1/1     Running   0          8m9s
```

Every controller repeats the same three steps, again and again:

1. **Observe:** read the desired state and the current state from the API server.
2. **Compare:** find the difference.
3. **Act:** create, change or delete objects to close the difference.

This repeating cycle is called the reconcile loop, or control loop.

![Diagram: the reconcile loop of a controller: observe the desired and current state, compare them, act, and start again](images/reconcile-loop.svg)

The drawing shows the loop. The controller never finishes; it keeps watching, so it also notices changes that happen long after you applied the manifest.

## From Deployment to ReplicaSet to pods

A Deployment does not create pods directly. It creates a ReplicaSet, and the ReplicaSet creates the pods. List all three kinds of objects at once:

```sh
kubectl -n starfleet get deployments,replicasets,pods
```

```text
NAME                    READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/scout   3/3     3            3           2s

NAME                               DESIRED   CURRENT   READY   AGE
replicaset.apps/scout-779cfb4696   3         3         3       2s

NAME                         READY   STATUS    RESTARTS   AGE
pod/scout-779cfb4696-cf5pz   1/1     Running   0          2s
pod/scout-779cfb4696-lrppt   1/1     Running   0          2s
pod/scout-779cfb4696-mnlgk   1/1     Running   0          2s
```

The names show the chain. The ReplicaSet is named after the Deployment plus a hash of the pod template, and each pod is named after its ReplicaSet plus a random part. Two controllers share the work:

- The **Deployment controller** makes sure a ReplicaSet with the current pod template exists, with the right replica count.
- The **ReplicaSet controller** makes sure exactly that many pods with the template run.

Each pod also records its owner in `metadata.ownerReferences`. The `custom-columns` output prints only the fields you name:

```sh
kubectl -n starfleet get pods -o 'custom-columns=NAME:.metadata.name,OWNER:.metadata.ownerReferences[0].kind'
```

```text
NAME                     OWNER
scout-779cfb4696-cf5pz   ReplicaSet
scout-779cfb4696-lrppt   ReplicaSet
scout-779cfb4696-mnlgk   ReplicaSet
```

## Watch the loop fix a difference

Delete one `scout` pod. Copy a name from your own output:

```sh
kubectl -n starfleet delete pod scout-779cfb4696-cf5pz
```

```text
pod "scout-779cfb4696-cf5pz" deleted from starfleet namespace
```

The ReplicaSet controller observes two pods where three are wanted, and acts. Its events show the action. An event is a short record that a component writes about an object:

```sh
kubectl -n starfleet get events --field-selector involvedObject.name=scout-779cfb4696
```

```text
LAST SEEN   TYPE     REASON             OBJECT                         MESSAGE
5s          Normal   SuccessfulCreate   replicaset/scout-779cfb4696    Created pod: scout-779cfb4696-lrppt
5s          Normal   SuccessfulCreate   replicaset/scout-779cfb4696    Created pod: scout-779cfb4696-mnlgk
5s          Normal   SuccessfulCreate   replicaset/scout-779cfb4696    Created pod: scout-779cfb4696-cf5pz
4s          Normal   SuccessfulCreate   replicaset/scout-779cfb4696    Created pod: scout-779cfb4696-s9k96
```

The first three lines are the pods from the apply; the last line is the replacement for the pod you deleted.

## A pod without an owner

Not every pod has a controller. `kubectl run` creates a single pod, often called a bare pod, with no owner:

```sh
kubectl -n starfleet run drifter --image=docker.io/library/nginx:1.30.8-alpine
```

```text
pod/drifter created
```

```sh
kubectl -n starfleet get pods -o 'custom-columns=NAME:.metadata.name,OWNER:.metadata.ownerReferences[0].kind'
```

```text
NAME                     OWNER
drifter                  <none>
scout-779cfb4696-lrppt   ReplicaSet
scout-779cfb4696-mnlgk   ReplicaSet
scout-779cfb4696-s9k96   ReplicaSet
```

Delete it and list the pods again:

```sh
kubectl -n starfleet delete pod drifter
kubectl -n starfleet get pods
```

```text
pod "drifter" deleted from starfleet namespace
NAME                     READY   STATUS    RESTARTS   AGE
scout-779cfb4696-lrppt   1/1     Running   0          17s
scout-779cfb4696-mnlgk   1/1     Running   0          17s
scout-779cfb4696-s9k96   1/1     Running   0          15s
```

`drifter` stays gone. No controller wanted it, so no controller brings it back. That is why real applications run in Deployments and other controller-managed objects, not in bare pods.

You now know how controllers keep the desired state. The next part shows the everyday way to change that desired state: edit the manifest and apply it again.

## Common pitfalls

> [!WARNING]
> - Deleting the pods of a Deployment never removes the application. Delete or change the Deployment instead.
> - A bare pod from `kubectl run` is not restarted on another node when its node fails. Use a Deployment for anything that must keep running.
> - Do not edit or delete the ReplicaSet of a Deployment by hand. The Deployment controller owns it and puts it back.

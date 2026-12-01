# Apply A Manifest

The manifest is now the description of `scout`. To change the application, you change the file and apply it again. This part walks through that cycle: compare, apply, check, and finally delete. It also shows what happens when someone changes the live object behind the file's back.

## Look at what apply remembers

`kubectl apply` stores the file it last applied in an annotation on the object, so that the next apply can work out which fields you removed. Print the top of the object:

```sh
kubectl -n starfleet get deployment scout -o yaml | head -9
```

```text
apiVersion: apps/v1
kind: Deployment
metadata:
  annotations:
    deployment.kubernetes.io/revision: "1"
    kubectl.kubernetes.io/last-applied-configuration: |
      {"apiVersion":"apps/v1","kind":"Deployment","metadata":{"annotations":{},"name":"scout","namespace":"starfleet"},"spec":{"replicas":3,"selector":{"matchLabels":{"app":"scout"}},"template":{"metadata":{"labels":{"app":"scout"}},"spec":{"containers":[{"image":"docker.io/library/nginx:1.30.8-alpine","name":"web"}]}}}}
  creationTimestamp: "2026-12-01T11:57:07Z"
  generation: 1
```

The annotation `kubectl.kubernetes.io/last-applied-configuration` holds your file as JSON. An object made with `kubectl create` has no such annotation. The `generation` counts the changes to the `spec`.

## Compare before you apply

Change the desired state: open `scout.yaml` in `nano` and change the replica count from 3 to 4:

```yaml
  replicas: 4
```

Before you apply a change, `kubectl diff` shows what it would change in the cluster. The output is shortened to the lines that differ, with a few lines of context:

```sh
kubectl diff -f scout.yaml
```

```text
@@ -6,14 +6,14 @@
   creationTimestamp: "2026-12-01T11:57:07Z"
-  generation: 1
+  generation: 2
   name: scout
...
 spec:
   progressDeadlineSeconds: 600
-  replicas: 3
+  replicas: 4
   revisionHistoryLimit: 10
```

Lines with `-` are the live object, lines with `+` the result after the apply. Only the replica count changes, and with it the generation. `kubectl diff` exits with status 1 when it finds differences, and 0 when there are none, so scripts can use it as a check.

## Apply the change

```sh
kubectl apply -f scout.yaml
```

```text
deployment.apps/scout configured
```

`configured` means the object existed and changed. Check the result:

```sh
kubectl -n starfleet get deployment scout
```

```text
NAME    READY   UP-TO-DATE   AVAILABLE   AGE
scout   4/4     4            4           12s
```

## When the live object drifts

Someone now scales the Deployment by hand, outside the file:

```sh
kubectl -n starfleet scale deployment scout --replicas=6
```

```text
deployment.apps/scout scaled
```

The cluster now runs six pods, but the file still says four. This gap between the file and the live object is called drift. Apply the file again:

```sh
kubectl apply -f scout.yaml
kubectl -n starfleet get deployment scout
```

```text
deployment.apps/scout configured
NAME    READY   UP-TO-DATE   AVAILABLE   AGE
scout   4/4     4            4           15s
```

The file wins: the apply sets the replica count back to four, and the ReplicaSet deletes the two extra pods. If the change by hand was right, put it into the file, or the next apply undoes it.

![Diagram: the manifest file, kubectl apply, the API server storing the desired state, and the controllers making the pods match](images/apply-flow.svg)

The drawing shows the whole path. The file holds the desired state. `kubectl apply` sends it to the API server, which stores it. The controllers read it from there and change the pods until they match.

## Delete with the same file

The file also tells `kubectl` what to delete:

```sh
kubectl delete -f scout.yaml
```

```text
deployment.apps "scout" deleted from starfleet namespace
```

Deleting the Deployment also deletes its ReplicaSet and pods, because they name it as their owner. Kubernetes removes owned objects together with their owner; this is called garbage collection.

You can now write, compare, apply, change and delete a manifest, and you know what happens to a change made by hand. The lab after this page asks you to do the same on a fresh cluster.

## Common pitfalls

> [!WARNING]
> - A change made with `kubectl scale` or `kubectl edit` is lost at the next `kubectl apply` of the old file. Change the file, then apply it.
> - `kubectl apply` on an object made with `kubectl create` works, but prints a warning about the missing last-applied annotation; the next apply adds it.
> - `kubectl diff` exit status 1 means "differences found", not an error. Exit status greater than 1 is an error.

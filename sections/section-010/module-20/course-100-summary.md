# Summary

Kubernetes is declarative. You describe the result you want in a manifest, a YAML file with an `apiVersion`, a `kind`, `metadata` and a `spec`, and you hand it to the cluster with `kubectl apply`. Applying the same file again changes nothing, so the file can live in Git and be applied as often as needed. Imperative commands such as `kubectl create`, `kubectl scale` and `kubectl run` are quick for tests, but leave no lasting record of what you wanted.

The `spec` of an object is its desired state; the `status` and the running pods are its current state. Controllers inside the kube-controller-manager run a reconcile loop: they observe both states, compare them and act to close any difference. A Deployment creates a ReplicaSet, and the ReplicaSet creates the pods; each pod names its ReplicaSet in `metadata.ownerReferences`. A bare pod from `kubectl run` has no owner, so nothing replaces it when it is deleted.

To change an application, you edit the manifest, check the change with `kubectl diff`, and apply it. `kubectl apply` records the applied file in the `kubectl.kubernetes.io/last-applied-configuration` annotation. A change made by hand on the live object is drift: the next apply of the file undoes it. `kubectl delete -f` removes the objects in the file, and garbage collection removes the objects they own.

Key facts to remember:

- `spec` is the desired state; `status` is the current state.
- A controller observes, compares and acts, again and again.
- Deployment, then ReplicaSet, then pods; deleting a pod of a Deployment starts a new one.
- `kubectl apply -f` creates or updates; `kubectl diff -f` previews; `kubectl delete -f` removes.
- The file wins: the next apply undoes changes made by hand.

<!-- astrona:playground:destroy -->

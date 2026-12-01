# Apply A Manifest And Remove A Bare Pod — Solution

You solve this lab with `kubectl delete`, `nano` and `kubectl apply`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

List the Deployment, its pods and the bare pod, with the owner of each pod:

```sh
kubectl -n starfleet-164-010-02-01 get deployments
kubectl -n starfleet-164-010-02-01 get pods -o 'custom-columns=NAME:.metadata.name,OWNER:.metadata.ownerReferences[0].kind'
kubectl -n starfleet-164-010-02-01 get configmap scout-start -o jsonpath='{.data.pods}'; echo
```

The three `scout` pods name a ReplicaSet as their owner; `drifter` has none. The ConfigMap prints the names of the three original pods.

## Step 2: delete an original pod (check `pod-replaced`)

Copy one name from the ConfigMap and delete that pod:

```sh
kubectl -n starfleet-164-010-02-01 delete pod <pod-name>
kubectl -n starfleet-164-010-02-01 get pods -l app=scout
```

The pod is gone, and a new `scout` pod with a new name and a short age has taken its place. The ReplicaSet controller saw two pods where three are wanted, and created one.

## Step 3: apply the manifest with 4 replicas (check `desired-four`)

Open the manifest in `nano`:

```sh
nano ~/resources/scout-deployment.yaml
```

Change the replica count from 3 to 4, so the line reads:

```yaml
  replicas: 4
```

Save with Ctrl+O and Enter, and leave with Ctrl+X. Preview the change, then apply it:

```sh
kubectl diff -f ~/resources/scout-deployment.yaml
kubectl apply -f ~/resources/scout-deployment.yaml
```

`kubectl diff` shows `replicas` going from 3 to 4. Because the Deployment was made with `kubectl create`, the apply prints a warning that the `kubectl.kubernetes.io/last-applied-configuration` annotation is missing, and then `deployment.apps/scout configured`. The warning is expected: this first apply adds the annotation. Wait for the fourth pod:

```sh
kubectl -n starfleet-164-010-02-01 rollout status deployment/scout
kubectl -n starfleet-164-010-02-01 get deployment scout
```

`READY` shows `4/4`.

## Step 4: delete the bare pod (check `bare-pod-gone`)

```sh
kubectl -n starfleet-164-010-02-01 delete pod drifter
kubectl -n starfleet-164-010-02-01 get pods
```

`drifter` stays gone, because no controller owns it. The four `scout` pods keep running.

## Check your work

```sh
astrona submit
```

Every check passes.

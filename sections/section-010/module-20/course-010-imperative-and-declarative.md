# Imperative And Declarative

There are two ways to tell Kubernetes what to do. You can give it a command, such as "create a Deployment with two pods". Or you can hand it a description of the result, such as "this Deployment, with these settings, should exist". Both work, but they behave very differently over time.

This part shows both ways on your playground and explains why Kubernetes is built around the second one.

## An imperative command

An imperative command says what to do now. `kubectl create deployment` is one. It creates a Deployment called `probe` with two pods:

```sh
kubectl -n starfleet create deployment probe --image=docker.io/library/nginx:1.30.8-alpine --replicas=2
```

```text
deployment.apps/probe created
```

The command worked, and Kubernetes now keeps two `probe` pods running. But the only record of what you wanted is the command in your shell history. A colleague cannot review it, and when you run it a second time, it fails because the Deployment already exists.

Remove the Deployment again, because the rest of the module uses the declarative way:

```sh
kubectl -n starfleet delete deployment probe
```

```text
deployment.apps "probe" deleted from starfleet namespace
```

## A declarative manifest

A declarative manifest describes the object you want, not the steps to get there. It is a YAML file. Open `scout.yaml` in `nano` and add this:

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

Each top-level field has a job:

- **`apiVersion` and `kind`** name the type of object: a Deployment from the `apps/v1` API.
- **`metadata`** names the object and its namespace.
- **`spec`** is the desired state: three replicas of a pod with one nginx container. The `selector` tells the Deployment which pods are its own, and the `template` is the pattern for each new pod.

Save the file with Ctrl+O and Enter, and leave `nano` with Ctrl+X. Then hand the file to the cluster with `kubectl apply`:

```sh
kubectl apply -f scout.yaml
```

```text
deployment.apps/scout created
```

Wait until all three pods are ready. `kubectl rollout status` prints the progress and returns when the Deployment is done:

```sh
kubectl -n starfleet rollout status deployment/scout
```

```text
Waiting for deployment "scout" rollout to finish: 0 of 3 updated replicas are available...
Waiting for deployment "scout" rollout to finish: 1 of 3 updated replicas are available...
Waiting for deployment "scout" rollout to finish: 2 of 3 updated replicas are available...
deployment "scout" successfully rolled out
```

## Apply the same file again

Now run exactly the same command a second time:

```sh
kubectl apply -f scout.yaml
```

```text
deployment.apps/scout unchanged
```

Nothing failed and nothing changed. `kubectl apply` compares the file with the object in the cluster and only sends the differences. That makes it safe to apply the same file as often as you like. People say the operation is idempotent.

![Diagram: an imperative command says what to do once; a manifest says what should exist and can be applied again and again](images/imperative-vs-declarative.svg)

The drawing compares the two ways. The imperative command is a one-time instruction. The manifest is a lasting description: you can keep it in Git, review a change before you apply it, and apply it again on a new cluster to get the same result.

## Why Kubernetes prefers declarative

Kubernetes itself works declaratively. Every object has a `spec`, the state you want, and most objects have a `status`, the state the cluster reports. The cluster always works to make the status match the spec. A manifest fits that model directly: it is the `spec`, written down in a file.

Imperative commands are still useful. `kubectl create`, `kubectl scale` and `kubectl delete` are quick for tests and for looking around. For anything that should last, keep a manifest and use `kubectl apply`.

You now know the difference between a command and a description. The next part looks at the programs that read the description and make it true.

## Common pitfalls

> [!WARNING]
> - `kubectl create -f` fails when the object already exists. `kubectl apply -f` creates the object the first time and updates it afterwards.
> - YAML uses spaces for indentation, never tabs. A wrong indentation moves a field to another level, and the API server rejects or ignores it.
> - The labels under `selector.matchLabels` must match the labels in `template.metadata.labels`, or the API server rejects the Deployment.

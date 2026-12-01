# Apply A Manifest And Remove A Bare Pod

The namespace `starfleet-164-010-02-01` runs the Deployment `scout` (three pods) and the bare pod `drifter`. The ConfigMap `scout-start` lists the original `scout` pods. The manifest `~/resources/scout-deployment.yaml` describes `scout`.

1. Delete one of the pods listed in `scout-start`, and let the Deployment replace it.
2. Change the manifest to 4 replicas and apply it with `kubectl apply`, so that 4 pods are ready.
3. Delete the pod `drifter`.

You are done when `astrona submit --watch` shows every check passing. Do not delete or recreate the Deployment `scout`, and do not change the ConfigMap `scout-start`.

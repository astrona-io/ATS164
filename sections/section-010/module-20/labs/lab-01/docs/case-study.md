# Starting Environment

The namespace `starfleet-164-010-02-01` runs the Deployment `scout` with three nginx pods (label `app: scout`, container `nginx`). The Deployment was made with `kubectl create deployment`, so it has no `kubectl.kubernetes.io/last-applied-configuration` annotation. The ConfigMap `scout-start` lists the names of the three original pods. The bare pod `drifter` runs in the same namespace without an owner.

The lab terminal has the manifest `~/resources/scout-deployment.yaml`, which describes the same Deployment with `replicas: 3`.

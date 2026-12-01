---
title: Common Mistakes
order: 2
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is always one or two commands.

## `desired-four` stays red after kubectl scale

`kubectl -n starfleet-164-010-02-01 scale deployment scout --replicas=4` changes the live object, but not the last-applied configuration. Change `replicas` to 4 in `~/resources/scout-deployment.yaml` and run `kubectl apply -f` on the file.

## The apply printed a warning

The warning about the missing `kubectl.kubernetes.io/last-applied-configuration` annotation is expected on the first apply of an object made with `kubectl create`. The apply still worked and added the annotation. Check with `kubectl -n starfleet-164-010-02-01 get deployment scout`.

## `pod-replaced` stays red

You deleted a pod that was not in `scout-start`, for example the new pod from an earlier delete, or the fourth pod. Delete a pod whose name `kubectl -n starfleet-164-010-02-01 get configmap scout-start -o jsonpath='{.data.pods}'` prints and that still exists.

## The Deployment is gone

`kubectl delete deployment scout` or `kubectl delete -f` on the manifest removes the Deployment, its ReplicaSet and all its pods, together with the original pod names that `pod-replaced` needs. Restart the lab to get a fresh starting state.

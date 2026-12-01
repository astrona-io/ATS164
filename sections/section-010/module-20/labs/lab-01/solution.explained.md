---
title: Why Each Step Works
order: 1
summary: Which controller acts at each step, and what kubectl apply stores on the Deployment.
---

# Why Each Step Works

This page explains what each step of the solution changes in the cluster. Read it after you finished the lab, or when a check stays red and you want to know why.

## Why the deleted pod comes back

The Deployment `scout` owns a ReplicaSet, and the ReplicaSet owns the pods. The ReplicaSet controller runs a reconcile loop: it compares the number of pods it wants with the number that exist. After your delete, it wants three and finds two, so it creates one pod from the pod template. The new pod gets a new random name, which is why the `pod-replaced` check looks for an original name that is missing and a name that is new.

## What kubectl apply stores

`kubectl apply` sends the manifest to the API server and records it as JSON in the annotation `kubectl.kubernetes.io/last-applied-configuration`. The next apply compares the new file with that record and the live object, so it knows which fields you changed or removed. The `desired-four` check reads the annotation, so it passes only when the 4 replicas came from an applied manifest, not from `kubectl scale` or `kubectl edit`.

The pod template in the manifest is the same as the one `kubectl create deployment` made: container `nginx` with the same image. Only `replicas` changes, so the Deployment keeps its ReplicaSet and only adds one pod. A change to the template would start a rollout with a new ReplicaSet.

## Why drifter stays deleted

`kubectl run` creates a pod with no `ownerReferences`. No controller wants it, so no controller recreates it after a delete. That makes bare pods a poor fit for anything that must keep running.

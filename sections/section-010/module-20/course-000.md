# Declarative Desired State

In the last module, you deleted a pod and Kubernetes started a new one without being asked. That is not a special recovery feature. It is the way all of Kubernetes works: you tell the cluster what you want, and programs inside the cluster keep making it true.

This module explains that idea, the desired state, and the programs that keep it, the controllers. You write your first manifest, apply it with `kubectl apply`, change it, and watch Kubernetes follow the file.

**KCNA link:** Kubernetes Fundamentals — Kubernetes Core Concepts

## What you will learn

After this module, you can:

- tell an imperative command from a declarative manifest;
- explain the desired state, the current state and the reconcile loop of a controller;
- follow the chain from a Deployment to its ReplicaSet to its pods;
- create, change, compare and delete a Deployment with `kubectl apply`, `kubectl diff` and `kubectl delete -f`.

## How the module is laid out

**Imperative And Declarative** compares the two ways of telling Kubernetes what to do. **Controllers And The Reconcile Loop** shows the programs that compare what you want with what runs, and fix the difference. **Apply A Manifest** walks through the everyday cycle of writing, comparing, applying and deleting a manifest. A graded lab follows that part, and a knowledge check closes the module.

## Before you start

You should know what a pod, a Deployment and a node are, from the module Why Container Orchestration. The manifests are YAML maps and lists, which you wrote in [YAML & Config Fundamentals: YAML Syntax](https://github.com/astrona-io/ATS161); [YAML & Config Fundamentals: Config In Practice](https://github.com/astrona-io/ATS163) showed a first Kubernetes manifest. You need a text editor in the terminal; the pages use `nano`, from [Linux Fundamentals: Files And The Filesystem](https://github.com/astrona-io/ATS149).

## Your playground

Your playground is a kind cluster with one control plane node and one worker node, and an empty namespace called `starfleet`. You create every object yourself while you read.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->

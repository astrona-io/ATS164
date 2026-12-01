# Why Container Orchestration

A container packages an application with its files and libraries, so it runs the same way on every machine. That solves the "it works on my laptop" problem. It does not solve the next problem: who starts the containers, on which machine, and what happens when one of them stops at three in the morning?

This module explains the work that appears when you run many containers on many machines, what a container orchestrator does about it, and how Kubernetes fits into the cloud native way of building and running software.

**KCNA link:** Cloud Native Architecture — Cloud Native Ecosystem and Principles; Kubernetes Fundamentals — Containerization

## What you will learn

After this module, you can:

- list the tasks that become hard when you run containers by hand on several machines;
- explain what a container orchestrator does: scheduling, self-healing, scaling, rolling updates and service discovery;
- see Kubernetes replace a deleted pod and scale a Deployment on a real cluster;
- explain what cloud native means, and where Kubernetes came from.

## How the module is laid out

You start with **Containers On Many Machines**, which shows the work an operator does by hand without an orchestrator. **What An Orchestrator Does** shows the same work done by Kubernetes on your playground. **Cloud Native And Kubernetes** places Kubernetes in the wider cloud native picture and tells where it came from. The module has no lab; a knowledge check closes it.

## Before you start

You need a terminal and the commands `cd`, `ls` and `cat`, from [Linux Fundamentals: Linux And The Shell](https://github.com/astrona-io/ATS148). You should know what a container image is: a packaged file system and start command from which a container engine such as Docker or Podman starts a container. [Docker Fundamentals: Container Basics](https://github.com/astrona-io/ATS136) and [Podman Fundamentals: Containers And Images](https://github.com/astrona-io/ATS143) teach images and containers, and [Docker Fundamentals: Multi-Container Apps](https://github.com/astrona-io/ATS141) shows the limits of running several containers on one machine, which this module starts from.

## Your playground

Your playground is a kind cluster with two nodes: one control plane node and one worker node. The namespace `starfleet` runs a Deployment called `bridge` with three copies of an nginx web server. `kubectl` in the playground terminal already talks to this cluster.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->

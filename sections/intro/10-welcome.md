# Welcome To The Course

Welcome, and thank you for joining. This course is about one question: why do teams run their containers on Kubernetes, and what does Kubernetes actually do for them? You will start a real cluster on your own machine, change it, break it and watch Kubernetes repair it.

This page tells you who the course is for, what you will be able to do, and how the course works. Read it once before you start. It takes about five minutes.

## Who this course is for

This course is for people who are new to Kubernetes. You should know what a container is and be able to run a few commands in a terminal, such as `cd`, `ls` and `cat`. You do not need to know Kubernetes, YAML or any cloud platform. The course explains every term the first time it appears.

The course is part of the Kubernetes Fundamentals track of Astrona.io, and it is worth 10% of the track. The track has no exam of its own. It follows the curriculum of the Kubernetes and Cloud Native Associate (KCNA) exam from the Cloud Native Computing Foundation (CNCF) and the Linux Foundation, so it is also a good start if you plan to take that exam later. Each module names the part of the KCNA curriculum it covers.

## What you will be able to do

When you finish, you will be able to:

- Explain why containers need an orchestrator and what Kubernetes does for an application.
- Tell the difference between an imperative command and a declarative manifest.
- Describe how a controller compares the desired state with the actual state and fixes the difference.
- Create, change and remove a Deployment with `kubectl apply` and a YAML manifest.
- Explain what the CNCF is, how its projects mature, and how the Kubernetes community makes decisions.
- Name the open standards that let Kubernetes work with many container runtimes, networks and storage systems.

## Words you will see

A few words come back on almost every page. The course uses the real Kubernetes terms, because these are the words you meet in the documentation, in the logs and in `kubectl` output.

- **Container:** a process that runs from an image, with its own files and its own view of the system.
- **Cluster:** a group of machines that run Kubernetes together.
- **Node:** one machine in the cluster. The control plane node runs the cluster's management parts; a worker node runs your applications.
- **Pod:** the smallest unit Kubernetes runs. A pod holds one or more containers that share a network address.
- **Deployment:** an object that keeps a number of identical pods running and replaces them when they fail.
- **Namespace:** a named group of objects inside a cluster.
- **Manifest:** a YAML file that describes a Kubernetes object you want to create.
- **kubectl:** the Kubernetes command-line tool. It sends your requests to the cluster.

Each module defines the other terms it needs when they first appear.

## The example application

Every example and lab uses the same small set of names, so you can focus on Kubernetes and not on a new application each time. The workloads have short names: `bridge`, `scout`, `shuttle`, `probe` and `drifter`. Most of them run in a namespace called `starfleet`.

The names have no technical meaning. They are just easy to tell apart in a command or a log line. In a lab, the namespace names get a number at the end, for example `starfleet-164-010-02-01`, so that each lab has its own namespace and labs never get in each other's way.

## How the course is laid out

The course is one section with several modules, and each module covers one topic. A module has four kinds of pages. The landing page lists the goals, what you should know first and the order of the parts. The parts do the real teaching, one idea per part. A graded lab comes right after the part it practises. The summary page closes the module and repeats the key ideas.

Every module comes with a playground. A playground is a private, ungraded practice environment that runs on your machine. Here it is a kind cluster: kind (Kubernetes in Docker) is a tool that runs each Kubernetes node as a container, and a cluster starts in about a minute. You use the playground to follow the hands-on steps in the parts. Labs run in their own separate cluster, so you can try things in the playground without any risk to your lab score.

## How to read a page

Each part reads like a short chapter of a book. It opens with the problem it solves, explains how Kubernetes works, and then shows it on the playground. You run each command yourself and compare your output with the output on the page. Names that Kubernetes makes up, such as the random end of a pod name, and ages such as `15s` are different on your screen.

Each part ends with a "Common pitfalls" box. It lists the mistakes people make most often with that topic. Read it carefully, because many problems in real clusters come from exactly these details.

When you reach a lab, try to solve the task on your own first. The task tells you what the result must look like, and the platform checks your cluster when you submit. Open the solution only when you are done or truly stuck.

Ready? The next page shows you how to set up your machine for the course.

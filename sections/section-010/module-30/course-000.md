# The CNCF And The Community

Kubernetes does not belong to one company. It is built in the open by thousands of people from hundreds of companies, under the roof of a foundation. That shapes how Kubernetes changes, how often new versions appear, and why so many other tools work with it.

This module introduces the Cloud Native Computing Foundation (CNCF), the way the Kubernetes community makes decisions, and the open standards that let container images, runtimes, networks and storage from different projects fit together.

**KCNA link:** Cloud Native Architecture — Cloud Native Community and Collaboration; Cloud Native Architecture — Cloud Native Ecosystem and Principles

## What you will learn

After this module, you can:

- explain what the CNCF does and the three maturity levels of its projects;
- describe how the Kubernetes community is organised in SIGs and how a change goes through a KEP;
- explain the Kubernetes release cycle and the alpha, beta and stable stages of a feature;
- name the open standards OCI, CRI, CNI and CSI, and find them at work in your playground.

## How the module is laid out

**The CNCF And Its Projects** explains the foundation and the path a project takes from sandbox to graduated. **How Kubernetes Is Made** shows the people and the process behind each release. **Open Standards** looks at the interfaces that connect Kubernetes to container images, runtimes, networks and storage, and finds them on your playground nodes. The module has no lab; a knowledge check closes it.

## Before you start

You should know what a node and a pod are. The last part uses `kubectl get` with the `-o wide` option, which you met in the module Why Container Orchestration. It also names the image format and the registries from [Docker Fundamentals: Images And Registries](https://github.com/astrona-io/ATS137), and the runtime containerd, which you met in [Docker Fundamentals: Container Basics](https://github.com/astrona-io/ATS136).

## Your playground

Your playground is a kind cluster with one control plane node and one worker node. It runs nothing but the parts of Kubernetes itself, so you can look at the runtime and the network plugin on its nodes.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->

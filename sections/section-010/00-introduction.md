# Why Kubernetes And Cloud Native

Containers made it easy to package an application with everything it needs. Running one container on one machine is simple. Running hundreds of containers on many machines, and keeping them healthy day and night, is not. This section explains the problem, the tool that solves it, and the community that builds that tool.

The section starts with container orchestration. You learn what goes wrong when people start, restart and move containers by hand, what an orchestrator does instead, and where Kubernetes fits in the cloud native way of building software.

Next, you meet the idea at the centre of Kubernetes: the desired state. You write down what you want in a manifest, and controllers inside the cluster compare that with what is really running and fix any difference. You see this loop at work when you delete a pod and Kubernetes starts a new one.

Last, you learn who makes Kubernetes. The Cloud Native Computing Foundation (CNCF) hosts Kubernetes and many other open source projects, and a large community decides how they change. Open standards for container images, runtimes, networks and storage let all these projects work together.

## What you will learn

When you finish this section, you will be able to:

- Explain the problems of running containers by hand and what a container orchestrator does about them.
- Describe what cloud native means and how Kubernetes supports it.
- Tell an imperative command from a declarative manifest, and explain the desired state and the reconcile loop of a controller.
- Create, change and remove a Deployment with `kubectl apply`, and see Kubernetes replace a deleted pod.
- Explain the role of the CNCF, the maturity levels of its projects, and how the Kubernetes community makes decisions.
- Name the open standards OCI, CRI, CNI and CSI and say what each one connects.

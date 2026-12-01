# Containers On Many Machines

One container on one laptop is easy to manage. You start it with one command and stop it with another. A real application is different: it has many containers, it runs on several machines, and it must keep running when a machine fails or a container crashes.

This part looks at the work that appears as soon as you leave the single machine, and why doing that work by hand does not scale.

## One container, one command

With a container engine such as Docker or Podman, starting a web server is one command, for example `podman run -d nginx`. The engine pulls the image, starts the process and gives it its own file system. When the process stops, the container stops, and it stays stopped until someone starts it again.

That is fine for a test. For a service that users depend on, someone must watch the container and restart it. Someone must also decide what happens when the machine itself goes away.

## The jobs that appear on many machines

As soon as an application runs as many containers on several machines, a list of jobs appears. Each job is simple on its own. Together they are a full-time task:

- **Placement:** pick a machine with enough free CPU and memory for each new container.
- **Restart:** notice a crashed container or a failed machine and start the container again somewhere.
- **Scaling:** start more copies when traffic grows, and stop copies when it falls.
- **Updates:** replace the old version with a new one without taking the whole service down, and go back when the new version is broken.
- **Networking:** give clients one stable address, even though containers come and go and change their IP addresses.
- **Configuration and storage:** give each container its settings, its passwords and the disks it needs, on whichever machine it lands.

Teams first did these jobs with scripts and checklists. Scripts break when the environment changes, and a person must be awake to run them. The jobs are the same in every company, so they belong in a tool.

![Diagram: the jobs of running containers on many machines, done by hand by an operator or by an orchestrator](images/by-hand-vs-orchestrator.svg)

The drawing shows the same jobs twice. On the left, an operator runs commands on each machine. On the right, the operator writes down the wanted result once, and an orchestrator does the jobs on every machine, day and night.

## A cluster instead of separate machines

A container orchestrator is a program that runs containers across a group of machines and does the jobs above for you. You no longer talk to each machine. You talk to the orchestrator, and it treats the machines as one pool of CPU and memory. Kubernetes calls that group of machines a cluster, and each machine in it a node.

Your playground is such a cluster, even though both of its nodes run as containers on your own computer. The `kubectl get nodes` command lists the nodes of the cluster:

```sh
kubectl get nodes
```

```text
NAME                                            STATUS   ROLES           AGE     VERSION
astro-ats-164-playground-010-01-control-plane   Ready    control-plane   3m37s   v1.35.0
astro-ats-164-playground-010-01-worker          Ready    <none>          3m26s   v1.35.0
```

The cluster has two nodes, and both are `Ready`. The control plane node runs the parts that manage the cluster. The worker node runs the applications. The `VERSION` column shows the Kubernetes version, v1.35.0. The ages on your screen differ, because they count from the moment your playground started.

You now know why containers need a tool once they leave a single machine, and what jobs that tool must do. The next part shows Kubernetes doing those jobs on your playground.

## Common pitfalls

> [!WARNING]
> - A container engine such as Docker or Podman runs containers on one machine. It does not move them to another machine or restart them after the machine fails. That is the job of an orchestrator.
> - A restart policy on one machine is not self-healing for the whole service. When the machine is gone, its containers are gone too.
> - Kubernetes does not replace the container engine. It tells a container runtime on each node which containers to start.

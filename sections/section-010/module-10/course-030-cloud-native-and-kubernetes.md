# Cloud Native And Kubernetes

You will meet the words "Cloud Native" in job adverts, product names and the name of the foundation that hosts Kubernetes. The words have a concrete meaning, and that meaning explains many design choices in Kubernetes. This part explains what Cloud Native means, how it changes the way applications are built, and where Kubernetes came from.

## What Cloud Native means

The Cloud Native Computing Foundation (CNCF) describes Cloud Native technologies as ones that let organisations build and run scalable applications in modern, dynamic environments such as public, private and hybrid clouds. Containers, service meshes, microservices, immutable infrastructure and declarative APIs are the typical examples it names.

In plain terms, a Cloud Native application is built to run on machines that come and go. It does not assume that one server lives forever. It expects to be started, stopped, copied and moved by automation, and it is built so that this is safe.

## Monoliths and microservices

A monolith is an application built and deployed as one unit. All features live in one program, so a change to one feature means a new release of the whole program. A monolith is simple to start with, and many good applications are monoliths.

A microservice architecture splits the application into small services. Each service does one job, owns its data and talks to the others over the network, usually with HTTP or gRPC. Each service can be released, scaled and fixed on its own. The price is more moving parts: more containers, more network calls and more things that can fail.

That price is exactly the list of jobs an orchestrator takes over. Microservices became practical at scale once containers and orchestrators made it cheap to run and connect many small services.

## Ideas that come with Cloud Native

A few ideas appear again and again in Cloud Native systems. Kubernetes is built around them:

- **Immutable infrastructure:** you do not patch a running container. You build a new image and replace the old containers with new ones.
- **Declarative configuration:** you describe the result you want in a file, and the system works out the steps.
- **Automation:** restarts, scaling and updates happen without a person typing commands.
- **Elastic scaling:** the number of copies grows and shrinks with the load. Autoscaling does this on its own, from measured values such as CPU use.
- **Observability:** the system exposes logs, metrics and traces, so you can see what it does from the outside.

Serverless computing pushes the same ideas one step further. With a serverless platform, you hand over only your code or your container, and the platform starts it when a request arrives and can scale it down to zero. Projects such as Knative run serverless workloads on top of Kubernetes.

## Where Kubernetes came from

Kubernetes started at Google, which had run its own services in containers for many years with internal systems called Borg and Omega. Google released Kubernetes as open source in 2014. The name comes from the Greek word for the helmsman of a ship, and people often write it as K8s: a K, eight letters, and an s.

Version 1.0 came out in July 2015. At the same time, Google gave Kubernetes to the newly founded CNCF, which is part of the Linux Foundation. Kubernetes was the first project of the CNCF, and in 2018 it was the first to reach the foundation's highest maturity level, graduated. Today many companies, not one vendor, build Kubernetes together in the open.

![Diagram: from one container engine on one machine to a Kubernetes cluster that runs many services](images/cloud-native-stack.svg)

The drawing shows the layers of a Cloud Native platform: applications packaged as container images at the top, Kubernetes in the middle, and the machines of any cloud or data centre at the bottom. Because Kubernetes hides the machines, the same manifests run on a laptop, in a data centre and in every large public cloud.

You now know what Cloud Native means, why microservices need an orchestrator, and how Kubernetes became the shared base of the Cloud Native world. The summary page collects the key ideas of the module.

## Common pitfalls

> [!WARNING]
> - Cloud Native does not mean "runs in a public cloud". A cluster in your own data centre, or kind on your laptop, is just as Cloud Native.
> - Microservices are not always better than a monolith. They trade a simpler code base for more operational work.
> - Kubernetes is open source and owned by the CNCF, not by one cloud provider. Managed Kubernetes services from cloud providers run the same open source project.

# Summary

A container engine such as Docker or Podman runs containers on one machine. As soon as an application runs as many containers on several machines, a list of jobs appears: placing containers on machines, restarting them after a failure, scaling them, updating them without downtime, and giving clients a stable address. A container orchestrator does these jobs for you.

Kubernetes is that orchestrator. It treats a group of machines, called nodes, as one cluster. It runs your containers inside pods, and a Deployment keeps a chosen number of identical pods running. When a pod disappears, the Deployment starts a new one; when you ask for more replicas, Kubernetes places and starts them.

Cloud native describes applications that are built to run on machines that come and go, managed by automation. Microservices, immutable infrastructure, declarative configuration and elastic scaling are its typical ideas, and Kubernetes is built around them. Google released Kubernetes as open source in 2014 and gave it to the Cloud Native Computing Foundation (CNCF), where it was the first project and the first to graduate.

Key facts to remember:

- A node is one machine of the cluster; the control plane manages the cluster and worker nodes run the applications.
- A pod is the smallest unit Kubernetes runs; a Deployment keeps a number of identical pods running.
- Deleting a pod that a Deployment owns starts a new pod; deleting the Deployment removes the application.
- Kubernetes is open source, hosted by the CNCF, and runs the same way on a laptop, in a data centre and in public clouds.

<!-- astrona:playground:destroy -->

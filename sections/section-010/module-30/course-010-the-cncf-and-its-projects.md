# The CNCF And Its Projects

When you read about Kubernetes tools, you keep seeing the words "a CNCF graduated project". This part explains what the Cloud Native Computing Foundation is, why it exists, and what the maturity levels of its projects tell you.

## A home for open source projects

The Cloud Native Computing Foundation (CNCF) was founded in 2015 as part of the Linux Foundation, a non-profit organisation that hosts many open source projects. Google gave Kubernetes to the new foundation as its first project.

The CNCF does not write the code of its projects. The projects' own communities do that. The foundation gives them a neutral home:

- **Neutral ownership:** the trademarks and the project assets belong to the foundation, not to one company, so competitors can work on the same project.
- **Services:** money for testing infrastructure, security audits, documentation and events.
- **Events and training:** the KubeCon + CloudNativeCon conferences, and certifications such as the Kubernetes and Cloud Native Associate (KCNA).

Companies pay a membership fee to support this work. The member companies do not get control over a project's technical decisions; those stay with the project's maintainers.

## Three maturity levels

The CNCF hosts more than a hundred projects, and they are not all equally mature. Each project sits at one of three levels:

- **Sandbox:** the entry level for early projects. The foundation offers a home and visibility. A sandbox project may still change a lot, or stop.
- **Incubating:** the project has real users in production, a healthy group of committers and a clear process.
- **Graduated:** the highest level. The project has many production users and committers from several organisations, has passed an independent security audit, and has a documented, mature governance.

The Technical Oversight Committee (TOC) of the CNCF decides when a project moves up a level. Kubernetes was the first project to graduate, in 2018. Other graduated projects you meet in this track are containerd, the container runtime of your playground nodes; CoreDNS, the cluster DNS server; etcd, the database of the control plane; Helm, the package manager; Flux, the GitOps tool; and Prometheus, the monitoring system.

![Diagram: the three CNCF maturity levels, sandbox, incubating and graduated, with what each level requires](images/cncf-maturity.svg)

The drawing shows the path from sandbox to graduated. A higher level is a signal about the health of the project and its community. It is not a guarantee that the project fits your problem.

## The cloud native landscape

Because there are so many projects, the CNCF publishes the Cloud Native Landscape, an interactive map at landscape.cncf.io. It groups CNCF projects and many commercial products into areas such as orchestration, runtime, networking, storage, observability and application delivery. The landscape is a good place to find the tools that do one job and see which of them are CNCF projects.

You now know what the CNCF is and what the maturity levels mean. The next part looks inside one project, Kubernetes, and how its community works.

## Common pitfalls

> [!WARNING]
> - The CNCF does not develop the projects. Each project's maintainers decide its technical direction.
> - "Graduated" says the project is mature and well governed. It does not say the project is the right choice for every team.
> - Not every tool on the Cloud Native Landscape is a CNCF project. Many entries are commercial products.

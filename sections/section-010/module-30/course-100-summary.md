# Summary

The Cloud Native Computing Foundation (CNCF), part of the Linux Foundation since 2015, gives cloud native open source projects a neutral home. It owns their trademarks, pays for shared services and runs events and certifications, while each project's maintainers keep the technical decisions. Projects move through three maturity levels: sandbox, incubating and graduated. The Technical Oversight Committee decides the moves, and Kubernetes was the first project to graduate, in 2018.

The Kubernetes community works in special interest groups (SIGs), each owning one area such as SIG Node, SIG Network or SIG Storage, with an elected Steering Committee for governance. A larger change starts as a Kubernetes Enhancement Proposal (KEP) and moves through the alpha, beta and stable stages. Kubernetes ships about three minor versions a year and supports the newest three, so each minor version gets about 14 months of patches.

Open standards connect Kubernetes to the software around it. OCI defines container images, runtimes and registries. The kubelet talks to the container runtime through CRI; your playground uses containerd. Network plugins implement CNI; kind uses kindnet. Storage drivers implement CSI. Because the interfaces are open, you can swap the software behind each of them.

Key facts to remember:

- Sandbox, incubating, graduated: the CNCF maturity levels, decided by the TOC.
- SIGs own areas of Kubernetes; KEPs propose changes; features go alpha, beta, stable.
- About three Kubernetes minor releases a year; upgrade at least once a year.
- OCI: images. CRI: runtime. CNI: network. CSI: storage.

<!-- astrona:playground:destroy -->

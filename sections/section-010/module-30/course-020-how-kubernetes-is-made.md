# How Kubernetes Is Made

Kubernetes is one of the largest open source projects in the world. Thousands of people contribute every year, and still a new version comes out on a fixed schedule. This part shows how the community is organised, how a new feature is proposed, and what the release cycle means for you as a user.

## Special interest groups

The Kubernetes community splits its work into special interest groups (SIGs). Each SIG owns one area of the project, its code, its documentation and its decisions. A few examples:

- **SIG Node:** the kubelet and how pods run on a node.
- **SIG Network:** Services, DNS, the network model and the Gateway API.
- **SIG Storage:** volumes and the storage interface.
- **SIG Apps:** workload objects such as Deployments and Jobs.
- **SIG Release:** the release process and schedule.
- **SIG Docs:** the documentation on kubernetes.io.

Working groups bring people from several SIGs together for a shared question that crosses their areas. An elected Steering Committee looks after the governance of the whole project. Everyone may join a SIG meeting; the meetings are public and announced in the kubernetes/community repository on GitHub.

## Kubernetes Enhancement Proposals

A large change to Kubernetes starts as a Kubernetes Enhancement Proposal (KEP). A KEP is a design document in the kubernetes/enhancements repository. It explains the problem, the planned change, how it is tested and how it moves to general availability. The owning SIG reviews and approves it, and the KEP is tracked through each release.

A new feature moves through three stages:

- **Alpha:** off by default, behind a feature gate. It can change or disappear in any release.
- **Beta:** well tested. New beta APIs are off by default; beta features may be on. Details can still change.
- **Stable (GA, generally available):** on by default, and kept compatible in later releases.

The stage of an API shows in its version. `apps/v1`, which you used for the Deployment, is stable. An API version such as `v1beta1` is beta, and `v1alpha1` is alpha.

## The release cycle

Kubernetes ships a new minor version about three times a year. Your playground runs v1.35.0; the `1.35` is the minor version and the last number is the patch release. Patch releases with bug and security fixes come out regularly for each supported minor version. The project supports the three newest minor versions, which gives each minor version about 14 months of patches.

![Diagram: a Kubernetes feature moves from KEP to alpha, beta and stable across several releases](images/feature-stages.svg)

The drawing shows a feature travelling through the stages over several releases. For you as a user, this means two things. Plan to upgrade your clusters at least once a year to stay on a supported version. And read the release notes: they list the features that changed stage and the APIs that are deprecated or removed.

## How you can take part

Contributing to Kubernetes does not start with code. Answering a question, fixing a page of the documentation, testing a beta feature or reporting a bug all help. The kubernetes/community repository has a contributor guide, and the project's Slack workspace has a channel for each SIG. Everyone who takes part agrees to the CNCF code of conduct.

You now know who makes Kubernetes and how a change gets in. The next part looks at the open standards that let Kubernetes work with tools from other projects.

## Common pitfalls

> [!WARNING]
> - Do not build production systems on alpha features. They are off by default for a reason and can change without notice.
> - A Kubernetes minor version is supported for about 14 months. A cluster that is never upgraded runs out of security fixes.
> - Beta does not mean "on": check the documentation of each beta API or feature gate before you rely on it.

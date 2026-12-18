# Deployment Packages, Virtual Machines, and Containers

## From Source Code to a Running Application

Writing code is only the beginning. A **build** turns source code into an application ready to distribute. A **deployment** makes a particular version available in an environment, such as development, user acceptance testing (UAT), or production.

The same application can be deployed in different ways. A deployment package describes what is delivered; a virtual machine or a container provides a place to run it.

## Deployment Packages

A deployment package is a distributable collection of application files and, sometimes, installation instructions. Examples include a ZIP archive, a Windows MSI installer, or a Linux DEB or RPM package.

For example, a web application might be built into a ZIP file, copied to a Windows server, and configured to run under IIS. The server still needs the required operating system, runtime, configuration, and permissions.

Packages are useful when deploying to existing servers, but consistent installation, updates, and removal require care. Keep packages versioned, preserve their origin, and test deployment and rollback.

## Virtual Machines

A virtual machine (VM) is an isolated computer environment created by software called a **hypervisor**. Each VM has its own guest operating system and kernel: the core that manages resources and processes.

VMs provide a familiar environment for applications that need a full operating system, including traditional Windows services, IIS, and SQL Server. They can provide strong isolation, but each guest OS consumes resources and must be maintained and patched.

A VM image is a starting point for creating VMs; a deployment package can be installed inside the resulting VM.

## Containers

A [container](https://docs.docker.com/learn/content/what-is-a-container/) is an isolated environment for running processes. A **container image** contains the application and its filesystem dependencies; a container is a running instance of that image. A [container runtime](https://docs.docker.com/engine/) creates and manages containers.

Containers normally share the host operating system's kernel, rather than each running a separate guest OS. This makes them different from VMs, although containers can also run inside VMs. The container's operating system and architecture must be compatible with the host and runtime; isolation options vary by platform.

Images, such as those described by the [Open Container Initiative (OCI) Image Specification](https://github.com/opencontainers/image-spec), help make dependencies consistent across environments. They do not automatically make an application secure or portable: base images need updates, configuration differs by environment, and state may need external storage.

Docker and Podman are examples of tools for building or running containers. They can use OCI images, but their setup and some runtime behavior differ. Choose a tool that works for the team's operating systems and deployment target, and check its current installation and licensing requirements before standardizing on it.

## WSL Containers

Microsoft announced [WSL Containers](https://blogs.windows.com/windowsdeveloper/2026/09/29/wsl-containers-now-generally-available/) as generally available in September 2026. The feature adds a Windows CLI, `wslc.exe` (also available through the `container.exe` alias), and an API that Windows applications can use to manage Linux containers. It is a distinct container runtime, not another name for Docker Desktop or Podman.

The following read-only commands show the installed WSL components and the WSL Containers client and session state:

```powershell
wsl --version
wslc.exe system info
```

The first reports WSL component versions; the second reports container-system information, including session state. The CLI is delivered with updated WSL; see Microsoft's [WSL basic commands](https://learn.microsoft.com/en-us/windows/wsl/basic-commands#update-wsl) and the [WSL release notes](https://github.com/microsoft/WSL/releases) before updating or installing it. Container filesystems are not a substitute for durable storage: use volumes for data that must outlive a container, and check the [architecture overview](https://devblogs.microsoft.com/commandline/wslc-architecture-deep-dive/) for how sessions and storage work.

WSL Containers has its own command set and integration requirements, so do not assume that a Docker or Podman command, extension, or Compose workflow will work unchanged. Compose support was still on the roadmap in the GA announcement; check the current release notes before relying on it. Aspire is listed as an integration that can use WSL Containers as a container runtime; see the [Aspire chapter](60-aspire.md).

For managed Windows environments, the announcement also describes Intune controls for enabling WSL Containers and restricting image registries, plus Microsoft Defender integration. Review the current [WSL enterprise guidance](https://learn.microsoft.com/en-us/windows/wsl/enterprise) with an organization's administrators before using it on a managed device.

## Why Containers Have Become Popular

Containers are popular because they combine a repeatable application package with a relatively lightweight way to run it:

- **Efficient resource use:** containers share the host kernel instead of each booting a full guest operating system, so a machine can often run more isolated workloads. The trade-off is that containers share a kernel, while VMs provide a separate guest operating system.
- **Consistent environments:** an image packages the application and its dependencies, helping reduce differences between development, testing, and production.
- **Repeatable delivery:** teams can build an image once, publish it to a registry, and deploy that version in different environments. The OCI image format supports interoperability among image-building and runtime tools.
- **Automation at scale:** platforms such as [Kubernetes](https://kubernetes.io/docs/concepts/overview/) can schedule containers across machines and help automate scaling and recovery.

These benefits are most useful when teams can maintain images, configuration, security updates, and the platform that runs them. Containers are an option, not a requirement; a package on a VM may be simpler for some applications.

## How They Fit Together

One application might follow either path:

1. Build a versioned package, install it on a VM, and run it as a service.
2. Build a versioned container image, publish it to an image registry, and run it with a container runtime on a server or VM.

For many containers, an **orchestrator**, such as [Kubernetes](https://kubernetes.io/docs/concepts/overview/), can schedule and manage them across machines. It adds capabilities such as scaling and recovery, but also operational complexity; it is not required for every application.

## Cloud Container Services

Cloud platforms offer separate services for storing container images and running containers:

- On AWS, [Amazon ECR](https://docs.aws.amazon.com/AmazonECR/latest/userguide/what-is-ecr.html) stores and distributes container images. [Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/Welcome.html) runs and orchestrates containerized applications.
- On Azure, [Azure Container Registry](https://learn.microsoft.com/en-us/azure/container-registry/container-registry-intro) provides the image-registry role. For running workloads, [Azure Container Apps](https://learn.microsoft.com/en-us/azure/container-apps/overview) offers a managed application platform, while [Azure Kubernetes Service (AKS)](https://learn.microsoft.com/en-us/azure/aks/what-is-aks) provides managed Kubernetes.

These are not exact one-to-one matches: ECS uses AWS's orchestration model, whereas AKS is Kubernetes. Choose the runtime service according to the level of control and Kubernetes compatibility the application needs; the registry and runtime do not have to come from the same provider.

## Build Once, Promote Deliberately

A continuous integration and delivery (CI/CD) pipeline automates checks and the steps that prepare or release an application. A useful release process builds a versioned package or container image once, tests that artifact, and promotes that same artifact through development, user acceptance testing, and production. This makes it possible to identify which tested version is running in each environment.

Promotion can pause for a review or approval at each environment. If a candidate is rejected, fix the source and build a new artifact rather than silently rebuilding a different version under the same identity. Supply environment-specific configuration when deploying, and keep secrets outside the artifact.

## Release Small Changes, Learn Quickly

Releasing often means making small, finished increments of value available, such as a focused bug fix or one narrowly scoped feature. It does not mean pushing every commit or AI-generated change straight to production. Small releases are easier to test and make it easier to connect a problem to the change that caused it. Choose a pace the team can verify and support; release frequency is not a goal by itself.

When deployments are small and well checked, deploying often can:

- expose configuration or integration problems earlier, while fewer changes are involved;
- make changes easier to review and narrow down when something goes wrong;
- get fixes and improvements to users sooner, allowing the team to learn from feedback;
- make the deployment process routine and reveal manual steps that could be automated.

**Deployment** places an artifact in an environment; **release** makes its capability available to users. A deployment to a test environment is not yet a production release.

AI tools can help produce code and tests more quickly, which can make short feedback loops more valuable. But generated code is a proposal, not proof that a change works. Keep review, automated tests, security checks, staged rollout, monitoring, and rollback in the process. Increase release speed only as the team's ability to verify, diagnose, and recover keeps pace. See the [Git chapter](07-git.md) for branching workflows, and [OpenTelemetry](55-opentelemetry.md) for observing running applications.

Database changes are part of the release plan too. A migration may need to run before or after application deployment, and should be compatible with any old and new application versions that can run during the transition. See the [database schema migrations chapter](37-database-schema-migrations.md) for review and rollout strategies.

## Choosing and Operating a Deployment

Choose according to application requirements, operating-system compatibility, team skills, isolation needs, cost, and operational complexity. Existing applications often work well on VMs; containers can be helpful when consistent dependencies and repeatable deployments matter.

Regardless of the approach:

- build and identify a versioned artifact, and test it before promoting it between environments;
- keep environment-specific configuration separate from the artifact and secrets out of packages and images;
- use least-privilege [workload identities](45-workload-identity.md) rather than embedding credentials;
- patch operating systems, runtimes, dependencies, and container base images;
- monitor health and logs, and plan for persistent data, backups, and rollback.

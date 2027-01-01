# from-main-to-exit

## What Happened Before You Read This

- I bought a PC.
- I installed VS Code.
- I brainstormed with AI to find a memorable name for a project that covers the complete developer journey.
- I am adding Git to preserve and share the work.

The long-term learning journey is intended to follow this practical order. Some stages below are future work and do not yet have chapters; the [chapter index](chapters/README.md) lists material that exists, and [ROADMAP.md](ROADMAP.md) tracks candidate topics.

1. Prepare the PC and install the essential tools.
2. Install VS Code and learn to use it for writing, navigation, and debugging.
3. Use AI to brainstorm, explain concepts, compare approaches, and review ideas.
4. Install and learn Git, then create the first repository.
5. Learn how operating systems and processes support running software.
6. Build the smallest useful programs, then gradually add files, libraries, networking, databases, and infrastructure.

AI is part of the learning process, but every result is checked, understood, and tested. Git records the journey so that ideas and decisions remain available over time.

This repository starts in the era of AI and is written from the perspective of an experienced developer approaching retirement. It is a place to document, explain, and revisit programming from first principles: from developer tools, through operating systems and software, all the way to an application running and eventually exiting.

## Chapter Skeleton

See the [chapter index](chapters/README.md).
See [ROADMAP.md](ROADMAP.md) for candidate topics that have not yet been written.

- [PC and Essential Tools](chapters/01-pc-and-tools.md)
- [Visual Studio Code](chapters/05-vscode.md)
- [Git and Version Control](chapters/07-git.md)
- [Agent Instructions and Repository Conventions](chapters/10-agent-instructions-and-repository-conventions.md)
- [JSON, JSONC, TOML, and YAML](chapters/30-configuration-file-formats.md)
- [Parquet and Data Ecosystem Governance](chapters/35-data-formats-and-governance.md)
- [Database Schema Migrations](chapters/37-database-schema-migrations.md)
- [Network Protocols and Email](chapters/42-network-protocols.md)
- [Application and Transport Security](chapters/40-security-cve-owasp-csp-ssllabs.md)
- [Browser APIs, Baseline, and Accessible Interfaces](chapters/44-browser-apis-and-accessibility.md)
- [Workload Identity and Access](chapters/45-workload-identity.md)
- [Deployment Packages, Virtual Machines, and Containers](chapters/50-deployment-packages-vms-containers.md#deploying-a-container-from-azure-devops-to-aws)
- [OpenTelemetry](chapters/55-opentelemetry.md)
- [Aspire](chapters/60-aspire.md)
- [Legacy .NET Framework 4.x and Modernization](chapters/65-dotnet-framework-legacy-modernization.md)

## Code Areas

- [`src/`](src/) will hold the canonical, runnable code developed alongside the chapters.
- [`src_/`](src_/) is a staging area for candidate code from other repositories. Record its origin and license, then review and move useful parts into `src/` incrementally.
- See [CONTRIBUTING.md](CONTRIBUTING.md) for the shared branch-name and commit-message conventions.

## Agent and Specification Examples

- [Agent skill](skills/spec-authoring/SKILL.md): a task-specific workflow for drafting or reviewing a small specification.
- [Specifications](specs/README.md): a reusable template and a filled example based on the Hello World API.
- [Agent instructions and repository conventions](chapters/10-agent-instructions-and-repository-conventions.md): explains how these tools fit together.

## Azure Pipelines

The root [`azure-pipelines.yml`](azure-pipelines.yml) defines the current CI pipeline. It runs for changes to `main` and for GitHub pull requests that target `main`. It checks Terraform formatting, validation, and the planned changes. It also builds the Hello World container, runs it, checks the HTTP response, and inspects the image. The pipeline does not deploy to Azure or push the image to a registry.

Keep the pipeline in this file while it remains small. Put reusable YAML templates in `pipelines/templates/` when needed. If sharing templates from another repository later, declare it as a repository resource and reference templates by alias. Azure Pipelines uses “resources” for external dependencies, so avoid that name for a templates folder.

The [AWS deployment sketch](chapters/50-deployment-packages-vms-containers.md#deploying-a-container-from-azure-devops-to-aws) describes how ECR publishing and gated Terraform plan/apply stages could extend this pipeline. It is guidance only; the current YAML remains a build-and-test pipeline.

The [AWS Terraform layout](src/terraform-aws/README.md) separates the ECR registry from future ECS Express Mode and Lambda deployment roots. A shared values file and environment-specific `.tfvars` files support `dev`, `uat`, and `prd`; CI does not create AWS resources.

See Microsoft's documentation on [YAML templates](https://learn.microsoft.com/en-us/azure/devops/pipelines/process/templates?view=azure-devops) and [pipeline resources](https://learn.microsoft.com/en-us/azure/devops/pipelines/process/resources?view=azure-devops).

And here we go.

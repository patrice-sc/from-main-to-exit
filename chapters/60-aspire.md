# Aspire

## What Aspire Does

[Aspire](https://aspire.dev/) helps developers describe and run a distributed application: an application made up of cooperating components, such as a web application and a database.

An Aspire [**AppHost**](https://aspire.dev/get-started/app-host/) describes these [resources and their relationships](https://aspire.dev/get-started/resources/). Aspire can use this description to orchestrate them: start and coordinate the components needed by the application. We will begin with an ASP.NET Core application and explore other languages later.

The [Aspire dashboard](https://aspire.dev/dashboard/overview/) lets developers inspect resources and view logs, traces, and metrics. It can receive [OpenTelemetry](55-opentelemetry.md) data, but Aspire and OpenTelemetry can also be used independently.

## Running Locally

The `aspire run` command runs an AppHost in development mode. It builds and starts the AppHost and its configured resources, then starts the dashboard and displays its address. Resources may include application projects and containers; container resources require an appropriate container runtime.

The dashboard helps you inspect the running components and investigate their telemetry. Pressing `Ctrl+C` requests a graceful shutdown of the AppHost.

Microsoft's [WSL Containers announcement](https://blogs.windows.com/windowsdeveloper/2026/09/29/wsl-containers-now-generally-available/) lists Aspire as an integration that can use WSL Containers as a container runtime. This is another local runtime option; check the Aspire and WSL versions and prerequisites for the project. The [deployment chapter](50-deployment-packages-vms-containers.md) explains how WSL Containers differs from other container tools.

## Preparing for Deployment

The `aspire publish` command generates deployment artifacts from the AppHost by executing the publishing steps registered in the application model. These artifacts are files that deployment tools can use. Their contents depend on the configured deployment target and publishing integration; they are not necessarily the same for every application.

By default, the generated files are placed in an `aspire-output` directory alongside the AppHost. Publishing does not itself deploy the application: `aspire deploy` is a separate command that executes the configured deployment steps.

In short, `aspire run` runs the application for development, while `aspire publish` prepares files for deployment. Aspire's local orchestration is not itself a production orchestrator; the target environment still determines how the application runs in production.

See the official references for [aspire run](https://aspire.dev/reference/cli/commands/aspire-run/) and [aspire publish](https://aspire.dev/reference/cli/commands/aspire-publish/) for prerequisites, options, and version-specific behavior.

## Local Dependencies and Deployed Infrastructure

An application can use the same kind of dependency in different ways across environments. For local development, an AppHost might start a PostgreSQL container with a persistent data volume. A deployed application might instead connect to a managed PostgreSQL service. The application still needs a connection, but the service that provides the database can differ.

Keep that boundary clear: Aspire can describe and coordinate application resources, while an infrastructure tool such as Terraform can provision cloud resources such as a network or managed database. Configure the deployed connection through the environment's configuration and secret-management mechanisms; do not place production credentials in the AppHost source or container image. Aspire publishing produces artifacts for a configured target, but does not by itself provision every cloud resource the application depends on.

## Learning Path

1. Run a small ASP.NET Core application with an AppHost.
2. Inspect its resources and telemetry in the dashboard.
3. Add a dependency and observe how the AppHost coordinates it.
4. Configure a deployment target and inspect the artifacts produced by publishing.

This chapter complements [deployment packages, virtual machines, and containers](50-deployment-packages-vms-containers.md).

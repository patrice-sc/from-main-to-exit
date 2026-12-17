# OpenTelemetry

## Why Observability Matters

An application can start successfully and still fail when handling a request. **Observability** helps us understand what a running application is doing and investigate problems.

Three complementary kinds of telemetry are:

- **Traces** follow an operation, such as a request, across the work it triggers.
- **Metrics** summarize measurements over time, such as request counts and durations.
- **Logs** record events and their context, such as an error while processing a request.

Together, they can help answer where a request spent time, whether errors increased, and what happened when a particular operation failed.

## OpenTelemetry

[OpenTelemetry](https://opentelemetry.io/) is a vendor-neutral set of standards, libraries, and tools for producing and exchanging telemetry. **Instrumentation** is the code or library that records telemetry about an application's work.

OpenTelemetry can send telemetry using the OpenTelemetry Protocol (OTLP) to a compatible destination. An optional OpenTelemetry Collector can receive, process, and forward telemetry to one or more observability systems. OpenTelemetry itself is not a storage system or a complete monitoring product.

We will start with an ASP.NET Core application and use .NET instrumentation to observe incoming requests and application behavior. Later, we can follow a request across .NET, Python, and JavaScript or TypeScript services using shared **trace context**: information passed between components to connect their parts of the same trace.

Telemetry can contain sensitive information. Choose what to record, avoid capturing secrets or personal data unnecessarily, and apply appropriate access and retention controls.

## .NET Instrumentation and OTLP

The [OpenTelemetry .NET documentation](https://opentelemetry.io/docs/languages/dotnet/) describes the .NET APIs and SDK. Microsoft also provides the [`Microsoft.OpenTelemetry` NuGet package](https://learn.microsoft.com/en-us/microsoft-agent-365/developer/microsoft-opentelemetry), a distribution that combines OpenTelemetry components with Microsoft-maintained defaults and integrations.

Install the package in an ASP.NET Core project with `dotnet add package Microsoft.OpenTelemetry`. If it is not available from the configured NuGet feeds, follow the package-feed instructions in Microsoft's documentation.

Start an [OpenTelemetry Collector](https://opentelemetry.io/docs/collector/) configured to receive OTLP on `localhost:4317` before running the application. The following is the ASP.NET Core registration fragment, not a complete application:

```csharp
using Microsoft.OpenTelemetry;

var builder = WebApplication.CreateBuilder(args);

builder.UseMicrosoftOpenTelemetry(options =>
{
    options.Exporters = ExportTarget.Otlp;
    options.OtlpEndpoint = new Uri("http://localhost:4317");
});
```

The Collector can then forward telemetry to a backend. This keeps the application's instrumentation and OTLP format separate from the monitoring vendor; configure the Collector and endpoint for the chosen environment, and protect any credentials.

Possible destinations include:

- [Azure Monitor](https://learn.microsoft.com/en-us/azure/azure-monitor/containers/opentelemetry-options), which supports OpenTelemetry and OTLP-based ingestion as well as Microsoft's distribution and integrations;
- [Elastic Observability](https://www.elastic.co/docs/solutions/observability/get-started/opentelemetry/start-with-otel), which can receive OpenTelemetry through supported OTLP ingestion paths. The endpoint or Collector setup depends on the Elastic deployment.

The `Microsoft.OpenTelemetry` distribution is built on OpenTelemetry, but includes Microsoft-specific defaults; use the standard OpenTelemetry .NET SDK packages directly if you need to choose every instrumentation and exporter component yourself.

## Learning Path

1. Run a small ASP.NET Core application and observe a request.
2. Introduce OpenTelemetry instrumentation and inspect its traces and metrics.
3. Add another service and follow a request across service boundaries.
4. Explore how the same concepts apply to Python and JavaScript or TypeScript.

This builds on the journey from [source code to an application](25-first-program-to-application.md). The [Aspire chapter](60-aspire.md) introduces one way to run and observe an application and its dependencies together.

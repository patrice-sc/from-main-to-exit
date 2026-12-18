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

We will start with an ASP.NET Core application and use .NET instrumentation to observe incoming requests and application behavior. Later, we can follow a request across .NET, Python, and JavaScript or TypeScript services using shared **trace context**: information passed between components to connect their parts of the same trace. The [W3C Trace Context](https://www.w3.org/TR/trace-context-1/) standard defines how this context is carried between services over HTTP.

Telemetry can contain sensitive information. Choose what to record, avoid capturing secrets or personal data unnecessarily, and apply appropriate access and retention controls.

## W3C Trace Context

When one service calls another, each service can record a **span** describing its part of the work. To connect those spans into one trace, the calling service passes trace context to the next service. W3C Trace Context standardizes HTTP headers for carrying that context, helping different languages and observability tools participate in the same trace.

The main header is `traceparent`. Its value identifies the trace, the calling span, and trace options. For example:

```text
traceparent: 00-4bf92f3577b34da6a3ce929d0e0e4736-00f067aa0ba902b7-01
```

In this example, the hyphen-separated fields are hexadecimal: a two-character format version (`00`), a 32-character trace ID, a 16-character caller span ID, and two trace-flag characters (`01`). The `01` marks the trace as sampled by the caller; it does not guarantee every system will retain the telemetry. These identifiers let the receiving service create a span linked to the same trace, but they do not carry the full span data. An optional `tracestate` header can carry tracing-system-specific information while the request crosses services.

Application instrumentation usually reads incoming context and adds context to outgoing requests automatically. If a proxy or an application does not forward these headers, the trace may appear disconnected. Trace headers are observability metadata, not proof of identity or authorization; treat incoming values as untrusted and do not put secrets or personal information in them.

## Trace IDs in API Errors

When an API returns an unexpected `5xx` error, a generic [Problem Details](https://learn.microsoft.com/en-us/aspnet/core/fundamentals/error-handling-api?view=aspnetcore-10.0&tabs=minimal-apis#problem-details) response can include the current distributed trace ID as a `traceId` extension:

```json
{
  "title": "An unexpected error occurred.",
  "status": 500,
  "traceId": "4bf92f3577b34da6a3ce929d0e0e4736"
}
```

The user can include this value in a support ticket, and the team can search for the same ID in its traces and correlated logs. In .NET, use the current `Activity`'s `TraceId` for distributed-trace correlation. `HttpContext.TraceIdentifier` is a request identifier and may not be the same ID as the distributed trace. This lookup is useful only when tracing is enabled and the telemetry is retained. Return the identifier, not exception details or a stack trace.

ASP.NET Core's [error-handling guidance](https://learn.microsoft.com/en-us/aspnet/core/fundamentals/error-handling?view=aspnetcore-10.0#problem-details) describes exception handling and Problem Details customization; the [API error-handling guidance](https://learn.microsoft.com/en-us/aspnet/core/fundamentals/error-handling-api?view=aspnetcore-10.0&tabs=minimal-apis#problem-details) covers standardized API responses.

## .NET Instrumentation and OTLP

### Configure Console Logging from `appsettings.json`

Before exporting telemetry, a small ASP.NET Core application can write ordinary log messages to the console. `WebApplication.CreateBuilder(args)` loads `appsettings.json` by default and applies its `Logging` settings. This example keeps the Console provider and uses the configuration file to set the minimum log levels.

`appsettings.json`:

```json
{
  "Logging": {
    "LogLevel": {
      "Default": "Information",
      "Microsoft.AspNetCore": "Warning"
    }
  }
}
```

`Program.cs`:

```csharp
using Microsoft.AspNetCore.Builder;
using Microsoft.Extensions.Logging;

var builder = WebApplication.CreateBuilder(args);
builder.Logging.ClearProviders();
builder.Logging.AddConsole();

var app = builder.Build();

app.MapGet("/", () =>
{
    app.Logger.LogInformation("Handling the home page request");
    return "Hello, world!";
});

app.Run();
```

Open the application in a browser and the request message appears in the process console. `ClearProviders` removes the other default logging providers, while `AddConsole` writes log messages to standard output. The configured levels control which messages are shown. This example demonstrates .NET logging only: it does not create distributed traces or metrics, and it does not require an OpenTelemetry Collector.

The [OpenTelemetry .NET documentation](https://opentelemetry.io/docs/languages/dotnet/) describes the .NET APIs and SDK. Microsoft also provides the [`Microsoft.OpenTelemetry` NuGet package](https://learn.microsoft.com/en-us/microsoft-agent-365/developer/microsoft-opentelemetry), a distribution that combines OpenTelemetry components with Microsoft-maintained defaults and integrations.

Install the package in an ASP.NET Core project with `dotnet add package Microsoft.OpenTelemetry`. If it is not available from the configured NuGet feeds, follow the package-feed instructions in Microsoft's documentation.

Put the settings that can vary by application in `appsettings.json`. This example uses the OpenTelemetry Console exporter, so it does not need a Collector:

```json
{
  "OpenTelemetry": {
    "Exporters": "Console",
    "Instrumentation": {
      "EnableTracing": false,
      "EnableMetrics": false,
      "EnableLogging": false,
      "EnableAspNetCoreInstrumentation": false,
      "EnableHttpClientInstrumentation": false,
      "EnableSqlClientInstrumentation": false,
      "EnableAzureSdkInstrumentation": false,
      "EnableOpenAIInstrumentation": false,
      "EnableSemanticKernelInstrumentation": false,
      "EnableAgentFrameworkInstrumentation": false,
      "EnableAgent365Instrumentation": false
    }
  }
}
```

In `Program.cs`, bind the distribution's settings to its `MicrosoftOpenTelemetryOptions`:

```csharp
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.OpenTelemetry;

var builder = WebApplication.CreateBuilder(args);
var openTelemetry = builder.Configuration.GetRequiredSection("OpenTelemetry");

builder.Services.AddOpenTelemetry()
    .UseMicrosoftOpenTelemetry(options => openTelemetry.Bind(options));

var app = builder.Build();
app.MapGet("/", () => "Hello from OpenTelemetry");
app.Run();
```

`WebApplication.CreateBuilder(args)` loads `appsettings.json` by default. The exporter selection and all instrumentation switches bind to `MicrosoftOpenTelemetryOptions`. The Console exporter writes telemetry to the process output, which is useful for a local demonstration. This example leaves the service resource at its default.

All instrumentation switches are `false` here to demonstrate disabling them, so the exporter has no application telemetry to display. Set the signals and instrumentations you need to `true` when you want to collect them. For example, enable both `EnableTracing` and `EnableAspNetCoreInstrumentation` to see HTTP request spans in the console.

Possible destinations include:

- [Azure Monitor](https://learn.microsoft.com/en-us/azure/azure-monitor/containers/opentelemetry-options), which supports OpenTelemetry and OTLP-based ingestion as well as Microsoft's distribution and integrations;
- [Elastic APM](https://www.elastic.co/docs/solutions/observability/apm/opentelemetry), which can receive OpenTelemetry through supported OTLP ingestion paths. The endpoint or Collector setup depends on the Elastic deployment.

### Historical Backend and Possible Migration

The historical application-monitoring reference for this journey is [Azure Monitor Application Insights](https://learn.microsoft.com/en-us/azure/azure-monitor/app/app-insights-overview?tabs=webapps). A longer-term destination to explore is [Elastic APM](https://www.elastic.co/docs/solutions/observability/apm/opentelemetry).

Keeping application instrumentation on OpenTelemetry can reduce backend-specific code when changing destinations, but it does not make the migration automatic. Compare which traces, metrics, and logs arrive, and plan separately for dashboards, alerts, sampling, retention, access controls, and cost. Validate that a trace ID from an API error can still be found in the selected backend before treating the move as complete.

The `Microsoft.OpenTelemetry` distribution is built on OpenTelemetry, but includes Microsoft-specific defaults; use the standard OpenTelemetry .NET SDK packages directly if you need to choose every instrumentation and exporter component yourself.

## Learning Path

1. Run a small ASP.NET Core application and observe a request.
2. Introduce OpenTelemetry instrumentation and inspect its traces and metrics.
3. Add another service and follow a request across service boundaries.
4. Explore how the same concepts apply to Python and JavaScript or TypeScript.

The [Aspire chapter](60-aspire.md) introduces one way to run and observe an application and its dependencies together.

# Legacy .NET Framework 4.x and Modernization

## Scope

Many business applications still run on .NET Framework 4.x. Understanding its relationship to modern .NET helps teams maintain these applications and make deliberate migration decisions.

## .NET Framework and Modern .NET

.NET Framework 4.x is a Windows-based application framework. [The .NET Framework support policy](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-framework) identifies 4.8.1 as the latest version and explains that Framework support follows the lifecycle of the supported Windows version where it is installed.

Modern .NET is a separate, actively evolving platform. Moving an application to it is not always a simple change to a project file: application models, APIs, libraries, hosting, and operating-system dependencies may differ. A working application on a supported platform does not automatically need an immediate rewrite or migration.

## Assess Before Migrating

Start by understanding the application and its constraints:

- identify project types, target Framework versions, and how the application is deployed;
- inventory NuGet packages, third-party components, and whether their vendors support modern .NET;
- find Windows-only APIs, operating-system integrations, and dependencies on IIS or other Windows services;
- document authentication, sessions, databases, external integrations, background jobs, and important user journeys;
- add or verify tests for behavior that must remain unchanged.

The assessment helps distinguish work that can be upgraded independently from components that need redesign or replacement.

## Choose a Migration Path

There is no single correct path:

- **Maintain the existing application:** keep its Framework version and dependencies supported on a supported Windows platform, apply security and compatibility updates, and plan for eventual change.
- **Migrate the whole application:** move the application and its dependencies to modern .NET together when the project structure, libraries, and tests make a coordinated migration practical.
- **Migrate incrementally:** for a large ASP.NET Framework application, create an ASP.NET Core application alongside it and gradually move routes or features.

For the incremental web approach, [Microsoft's migration guide](https://learn.microsoft.com/en-us/aspnet/core/migration/fx-to-core/start?view=aspnetcore-11.0) describes using [YARP](https://learn.microsoft.com/en-us/aspnet/core/fundamentals/servers/yarp/getting-started?view=aspnetcore-11.0) as a reverse proxy. The new application can handle migrated routes and forward other requests to the existing application. This is a web-application strategy, not a general migration method for every type of .NET Framework program.

## Reduce Risk

Keep the existing application available while validating changes. Migrate small components or routes, run tests, and observe behavior before moving more users to the new implementation. Plan explicitly for shared authentication, cookies and sessions, data access, API contracts, and rollback; a reverse proxy does not automatically make these concerns compatible.

Some shared libraries may be able to target .NET Standard 2.0 as a temporary bridge between .NET Framework and modern .NET. Check each library's APIs and dependencies rather than assuming it can be shared unchanged.

## Guiding Principle

Choose the smallest safe step that meets the application's support, security, and business needs. Prefer measured modernization over an untested rewrite, and follow current Microsoft guidance for the application's specific project type.

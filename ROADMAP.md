# Roadmap

This roadmap collects possible learning topics; it is not a release schedule or a promise to implement every item. The [chapter index](chapters/README.md) lists material that currently exists. Promote a candidate into a chapter or code project when its scope and examples are ready.

## Next Topics to Explore

- **HTTP APIs and contracts:** REST, OpenAPI, versioning, idempotency, Problem Details, correlating errors with trace IDs, and generating client code from OpenAPI documents. Explore [Microsoft Data API Builder](https://learn.microsoft.com/en-us/azure/data-api-builder/), which can expose database data through REST and GraphQL, and compare when it fits better than a custom API.
- **Testing and data quality:** unit, integration, and end-to-end tests; schema and data-contract checks; where browser and data-transformation tools fit; and how AI can suggest test cases without replacing review of what those tests actually verify.
- **AI-assisted specifications and repository structure:** turn goals into clear requirements, acceptance criteria, implementation tasks, and verification; compare [OpenSpec](https://openspec.dev/), [GitHub Spec Kit](https://github.com/github/spec-kit), and [BMAD](https://docs.bmad-method.org/). Explore whether a monorepo or multiple repositories better fit related applications, and how explicit specs, clear module boundaries, scoped tests, and review help AI tools make safe cross-component changes. Specs can give agents shared context, but they do not replace sound architecture or verification.
- **CI/CD and environment promotion:** build and validate a versioned artifact once, then promote it through development, UAT, and production; explore how small, frequent releases shorten feedback loops and what review, testing, monitoring, and recovery are needed as AI increases code throughput.

## Later Topics to Explore

- **User authentication and authorization:** distinguish human sign-in from workload identity; explore sessions, OAuth 2.0, OpenID Connect, and a self-hosted Keycloak experiment.
- **Open-source search and observability tools:** use [OpenSearch](https://opensearch.org/) to learn how full-text search and analytics systems index and query data, and how they can complement application databases and [OpenTelemetry](chapters/55-opentelemetry.md). A small observability stack could also introduce [Prometheus](https://prometheus.io/) for metrics, [Grafana](https://grafana.com/) for dashboards, and [Loki](https://grafana.com/oss/loki/) for logs. The French government's [SILL catalog](https://code.gouv.fr/sill/list) is a useful source of candidate free-software tools; compare licensing, maintenance, security, and operational needs rather than treating inclusion as a guarantee of suitability.
- **Asynchronous messaging:** queues, background work, retries, duplicate delivery, and idempotency.
- **An end-to-end learning application:** bring together a browser interface, API, database, tests, identity, deployment, and observability in small steps.

Revisit this list as the project develops. Keep it focused on useful learning outcomes rather than trying to catalog every technology or product.

# Roadmap

This roadmap collects possible learning topics; it is not a release schedule or a promise to implement every item. The [chapter index](chapters/README.md) lists material that currently exists. Promote a candidate into a chapter or code project when its scope and examples are ready.

## Next Topics to Explore

- **HTTP APIs and contracts:** REST, OpenAPI, versioning, idempotency, Problem Details, and correlating errors with trace IDs.
- **Testing and data quality:** unit, integration, and end-to-end tests; schema and data-contract checks; where browser and data-transformation tools fit; and how AI can suggest test cases without replacing review of what those tests actually verify.
- **AI-assisted specification-driven development:** turn goals into clear requirements, acceptance criteria, implementation tasks, and verification; compare [OpenSpec](https://openspec.dev/), [GitHub Spec Kit](https://github.com/github/spec-kit), and [BMAD](https://docs.bmad-method.org/), including when the added planning is useful and how to check AI-generated plans.
- **CI/CD and environment promotion:** build and validate a versioned artifact once, then promote it through development, UAT, and production; explore how small, frequent releases shorten feedback loops and what review, testing, monitoring, and recovery are needed as AI increases code throughput.

## Later Topics to Explore

- **User authentication and authorization:** distinguish human sign-in from workload identity; explore sessions, OAuth 2.0, OpenID Connect, and a self-hosted Keycloak experiment.
- **Asynchronous messaging:** queues, background work, retries, duplicate delivery, and idempotency.
- **An end-to-end learning application:** bring together a browser interface, API, database, tests, identity, deployment, and observability in small steps.

Revisit this list as the project develops. Keep it focused on useful learning outcomes rather than trying to catalog every technology or product.

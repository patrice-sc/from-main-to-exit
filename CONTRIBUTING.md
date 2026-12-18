# Contributing

This file is the source of truth for branch names and commit messages in this repository, and records the current release-versioning guidance. The root [AGENTS.md](AGENTS.md) points coding agents here instead of duplicating these conventions.

## Branch Names

Branch naming is a repository convention; the Conventional Commits specification does not define branch names. Use a short, lowercase, kebab-case name with a category prefix:

- `docs/<topic>` for documentation changes, such as `docs/explain-agent-instructions`
- `feat/<topic>` for new code or capabilities, such as `feat/add-first-sample`
- `fix/<topic>` for bug fixes, such as `fix/otel-config-example`
- `chore/<topic>` for maintenance, such as `chore/update-tooling`

Keep a branch focused on one related change.

## Commit Messages

Use [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/):

```text
<type>[optional scope][!]: <description>
```

Examples:

- `docs(chapters): explain agent instructions`
- `feat(src): add first runnable example`
- `fix(opentelemetry): correct configuration sample`

Use a type that describes the change, such as `feat`, `fix`, `docs`, `test`, `refactor`, or `chore`. Add `!` after the type or scope when the change is breaking, and explain the breaking change in the commit body or footer.

## Versioning and Releases

Follow [Semantic Versioning 2.0.0](https://semver.org/) if this repository begins publishing versioned software with a declared public API:

- increment **MAJOR** for incompatible public API changes;
- increment **MINOR** for backward-compatible functionality;
- increment **PATCH** for backward-compatible bug fixes.

SemVer defines `0.y.z` as initial development: the public API should not be considered stable, and anything may change. If the repository publishes `0.y.z` versions, document how it will handle compatibility and version bumps; the normal stability expectations apply after the project declares a stable public API.

For stable releases, Conventional Commit types can help a release process classify changes: `feat` commonly maps to MINOR, `fix` to PATCH, and a breaking change to MAJOR. This mapping is a release-tool convention, not a rule that Conventional Commits enforces. Commit messages do not bump versions by themselves; the repository must deliberately adopt and configure a release process.

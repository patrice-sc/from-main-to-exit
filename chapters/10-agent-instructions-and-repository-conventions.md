# Agent Instructions and Repository Conventions

AI coding tools need project context: what the repository is for, how to build and test it, and which conventions to follow. This repository uses `AGENTS.md` files for that context.

## What `AGENTS.md` Is

[`AGENTS.md`](https://agents.md/) is an open, plain-Markdown format for instructions to coding agents. It is like a README written for agents: it can describe project goals, setup, checks, and constraints without turning those instructions into executable configuration.

Keep the audiences clear:

- `README.md` introduces the project to people.
- `AGENTS.md` gives coding agents concise project and directory-specific guidance.
- `CONTRIBUTING.md` explains the workflow and conventions shared by people and agents.
- Chapters explain the concepts and the reasons behind the conventions.

The root [AGENTS.md](../AGENTS.md) contains guidance for the whole repository. The [src instructions](../src/AGENTS.md) and [src_ instructions](../src_/AGENTS.md) add guidance for those code areas. Agent tools differ in how they discover and combine instruction files, so check the tool's documentation rather than assuming every tool applies them identically.

## Keep Conventions in One Place

The root [CONTRIBUTING.md](../CONTRIBUTING.md) is the source of truth for both branch names and commit messages. Root and directory-level `AGENTS.md` files should point to it, not copy its rules. That way, a convention has one definition to update.

This repository uses [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) for commit messages, for example `docs(chapters): explain agent instructions`. Conventional Commits is a published commit-message format. Branch naming is different: there is no corresponding universal branch-name format in that specification, so this repository defines its own category prefixes, such as `docs/`, `feat/`, and `fix/`, in `CONTRIBUTING.md`.

## Semantic Versioning

[Semantic Versioning (SemVer) 2.0.0](https://semver.org/) communicates compatibility changes with a `MAJOR.MINOR.PATCH` version: increase MAJOR for breaking public API changes, MINOR for backward-compatible functionality, and PATCH for backward-compatible bug fixes.

SemVer reserves `0.y.z` for initial development: the public API is not considered stable, and breaking changes may occur without a MAJOR-version change. A project that publishes `0.y.z` versions should define its compatibility and release-bump policy explicitly.

For stable releases, Conventional Commits can help identify changes: `feat` commonly maps to MINOR, `fix` to PATCH, and a breaking-change marker (`!` or a `BREAKING CHANGE` footer) to MAJOR. This is a relationship, not an automatic release rule: commit messages do not change a version unless a project chooses and configures a release policy. Branch prefixes describe work in progress and do not determine version numbers.

This repository records its current release guidance in [CONTRIBUTING.md](../CONTRIBUTING.md). If it later publishes versioned software, define the public API and release process there rather than inferring releases from documentation-only commits.

## Use Instructions with Judgment

An instruction file guides an agent; it does not prove that a change is correct or authorize copying code from elsewhere. Review source material and its license, keep credentials out of the repository, and run the relevant build or tests before treating a change as complete. In this repository, material staged in `src_/` should be understood, adapted, and verified before it becomes canonical code in `src/`.

# Agent Instructions

## Purpose

This repository teaches programming and software systems from first principles, beginning with developer tools and progressing toward complete applications.

## Writing Guidelines

- Keep explanations beginner-friendly.
- Use ASD-STE100 (Simplified Technical English) principles where they help: write clearly, keep sentences short, use terms consistently, and explain technical terms before use.
- Explain not only what code does, but why it is written that way.
- Prefer clear, complete examples over abstract explanations.
- Show how a concept connects to the broader journey through the system.
- Treat AI tools as aids, while explaining their limitations and verifying their results.

## Code Guidelines

- Prefer simple and readable code over clever code.
- Test every command, snippet, and example before documenting it.
- Use comments only when they clarify non-obvious behavior.
- Keep examples reproducible and platform-independent unless the subject is platform-specific.
- State prerequisites and expected output for demonstrations.
- Avoid adding dependencies unless they are necessary to explain the subject.

## Repository Guidance

- Follow the existing teaching sequence.
- Add new material rather than rewriting unrelated chapters.
- Preserve the tone of an experienced programmer sharing a practical journey.
- Use diagrams or small projects when they make system behavior easier to understand.
- Task-specific agent skills are in [`skills/`](skills/). Use a skill when it matches the task; see the [agent instructions chapter](chapters/10-agent-instructions-and-repository-conventions.md) for how skills, specs, and `AGENTS.md` differ.

## Commit and Branch Conventions

- Follow [CONTRIBUTING.md](CONTRIBUTING.md) for commit-message, branch-name, and release-versioning guidance.
- Do not duplicate those conventions in other `AGENTS.md` files.

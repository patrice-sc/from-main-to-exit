---
name: spec-authoring
description: Drafts or reviews a small, testable feature specification using this repository's template. Use when the user asks to define requirements or acceptance criteria before implementation.
---

# Draft a small feature specification

Use this skill when the user wants to make a proposed change clear before implementation. A specification describes the result people need; it does not prescribe every code detail.

1. Read the relevant source files and the applicable `AGENTS.md` files. Separate facts found in the repository from assumptions.
2. Confirm the goal, scope, and observable behavior. Ask about a decision only when different answers would change the requirements or acceptance checks.
3. Use [`specs/template.md`](../../specs/template.md). Unless the user gives a path, create `specs/<short-topic-name>.md`. Do not overwrite an existing specification.
4. Write requirements and acceptance criteria as distinct items. Make each acceptance criterion observable and give enough context to verify it.
5. State non-goals, assumptions, and open questions. Do not turn an assumption into a requirement.
6. Describe the verification steps, prerequisites, and expected results. Run the checks when practical; do not claim a check passed if it was not run.
7. Review the specification for conflicts with the existing behavior and scope. Report important gaps rather than filling them with guesses.
8. Do not implement the proposed change unless the user also asks for implementation.

For an example of a baseline specification that records existing behavior, see [`specs/examples/hello-world-api.md`](../../specs/examples/hello-world-api.md).

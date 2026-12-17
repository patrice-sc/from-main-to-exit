# Git and Repository Setup

## Learning Goals

- Installing Git
- Initializing a repository
- Files and commits
- Branches
- Remotes and publishing
- Comparing Git workflows
- Working effectively with AI coding assistants

## Git Workflows

A Git workflow defines how a team creates branches, reviews changes, releases software, and maintains stable code.

### Preferred Starting Flow

For most software projects, start with a small GitHub Flow-style model:

- `main` is the protected, releasable branch;
- features and fixes use short-lived topic branches;
- pull requests are used for review and validation;
- changes are merged and deployed in small increments;
- tags mark stable milestones;
- automated tests and monitoring support frequent feedback.

GitHub Flow works especially well for web services and projects that can deploy continuously. It is simpler to understand and operate than workflows with multiple long-lived release branches.

### GitHub Flow

GitHub Flow uses a continuously releasable `main` branch:

1. Create a short-lived branch from `main`.
2. Make commits and open a pull request early.
3. Review and test the change.
4. Merge and deploy the result.

This model usually provides faster feedback than maintaining separate branches for development and releases. It requires automated tests and reliable deployment.

### Trunk-Based Development

Trunk-based development is even simpler: developers work directly on `main` or merge very short-lived branches through pull requests. Teams use feature flags, continuous integration, and protected branches to keep `main` releasable.

### Git Flow

The Git Flow model became popular through [Vincent Driessen's 2010 article, *A successful Git branching model*](https://nvie.com/posts/a-successful-git-branching-model/). It introduces long-lived branches such as `develop` and `main`, plus `feature`, `release`, and `hotfix` branches.

It can work for projects that publish scheduled releases and need to maintain several release versions. However, Driessen later added a note to the original article explaining that its assumptions do not fit all projects. In particular, continuous deployment and continuous delivery need a simpler model:

- long-lived `develop` and `release` branches add coordination;
- merge commits and branch synchronization can become costly;
- merging often occurs well before the change reaches users;
- environments and software delivery can be modeled with tags, artifacts, and deployment automation instead.

The article remains a useful explanation of an important historical workflow. Git Flow can still fit projects that publish scheduled releases and maintain several release versions, but it is not the default recommendation for most teams.

### Working with AI Coding Assistants

AI coding assistants work best with small, focused changes:

- short-lived branches keep generated changes easy to understand;
- small pull requests provide manageable diffs for human review;
- protected branches prevent unreviewed changes from becoming the baseline;
- automated tests help detect incorrect or generated regressions;
- clear commit and pull-request conventions improve summaries and documentation;
- feature flags allow incomplete work to be integrated without exposing it to users.

Long-lived Git Flow branches increase merge conflicts and can preserve stale assumptions. Fast integration and mandatory human review are more important than asking an AI to produce a large change in one step.

### Why Frequent Deployment Matters

Frequent deployment is not only an operational practice. It also shortens the feedback loop around code and documentation changes.

Deploying infrequently can cause:

- large releases that combine many changes;
- late discovery of bugs and integration failures;
- difficult merge conflicts;
- stale assumptions about user or production behavior;
- complex rollbacks across code, data, and infrastructure;
- lower confidence and more risk around deployment events;
- work that remains unfinished or unused;
- higher incident risk.

Frequent delivery relies on automated tests, monitoring, feature flags, small changes, reversible migrations, and reliable rollback procedures. The goal is not to deploy blindly every day; it is to keep every change small enough to validate and reverse quickly.

## Agile and Finishing Work

Many flow-oriented delivery practices limit work-in-progress and emphasize a steady flow of small, valuable results; Agile itself does not prescribe a single workflow or work-in-progress limit. A team is not finished because it has started a feature; work is finished only after it is implemented, reviewed, tested, documented, and usable.

Starting many items at once creates partially completed work, repeated context switching, merge delays, and weak feedback. It is usually better to:

- select only a few high-priority items;
- break work into small releasable slices;
- finish the current slice before beginning another unrelated item;
- keep the main branch in a releasable state;
- stop and unblock work before adding new scope;
- include tests and documentation in the definition of done.

An AI coding assistant can make it easier to begin many tasks quickly, which makes work-in-progress limits even more important. Human review should verify whether a change is complete and useful, not merely generated.

## Specifications and AI-Assisted Development

Specifications help describe the intended behavior before code is generated or changed. They can reduce ambiguity and provide a reference for planning, implementation, testing, and review.

In a software project, a specification should live beside the work it describes. It should explain the goal, constraints, expected behavior, non-goals, and validation method. Documentation-only or educational repositories can use the same pattern with chapters or examples in place of application modules.

### OpenSpec

OpenSpec is suitable when the main need is a structured, open specification and a clear reviewable change. It can define requirements and expected behavior in a repository in a way that humans and AI tools can inspect.

### GitHub Spec Kit

GitHub Spec Kit is useful when specifications should integrate closely with GitHub, pull requests, issues, and AI-assisted coding workflows. It emphasizes turning requirements into executable and reviewable artifacts.

### BMAD

BMAD is a larger agent-oriented approach that assigns roles and activities to AI agents, such as planning, architecture, implementation, and review. It can be useful for complex projects, but it adds process and may be excessive for a small educational repository.

### Starting Recommendation

Begin with simple Markdown specifications and keep the process lightweight:

- describe one chapter or feature in a small specification;
- store it near the related code or chapter;
- ask an AI assistant to identify missing assumptions and test cases;
- implement a small change;
- review the specification and code together;
- update the specification when behavior or requirements change.

Adopt OpenSpec, Spec Kit, or BMAD only when Markdown specifications no longer provide enough structure or traceability. The repository should optimize for understanding and maintainable decisions, not for documentation volume.

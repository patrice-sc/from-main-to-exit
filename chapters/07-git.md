# Git and Version Control

[Git](https://git-scm.com/) records a project's history so changes can be reviewed and combined. Git works on your computer; [GitHub](https://github.com/) is one service that hosts Git repositories and adds collaboration tools. See the [Visual Studio Code chapter](05-vscode.md) for more about GitHub.

## A Small Git Workflow

Install Git first; the [PC and essential tools chapter](01-pc-and-tools.md) introduces package installation. In a new project folder, initialize a repository and set an author identity for that repository:

```text
git init -b main
git config user.name "Example Developer"
git config user.email "developer@example.invalid"
```

Because these commands run inside the repository and omit `--global`, they set identity for this repository only.

Create a `README.md` in your editor. Check the changes, select the file for the next commit, review it, and save that snapshot:

```text
git status
git add README.md
git diff --staged
git commit -m "Add project README"
git status
```

The working tree is where you edit files. `git add` selects their current contents in the staging area; `git diff --staged` lets you review that selection. A **commit** records the staged snapshot in local history. `git status` shows what is staged, modified, or not yet tracked.

## Branches and Workflows

A **branch** is a named line of work. It lets you make a change separately, then merge it back when it is ready. For example:

```text
git switch -c docs/project-summary
```

Edit `README.md`, then review and commit the change:

```text
git diff
git add README.md
git diff --staged
git commit -m "Explain the project purpose"
git switch main
git merge docs/project-summary
```

Teams choose different ways to use branches. These are workflows built on Git, not features that Git requires:

| Workflow | Typical approach | Common fit |
| --- | --- | --- |
| **[Trunk-based development](https://trunkbaseddevelopment.com/)** | Integrate small changes into one shared branch, usually `main`, frequently. Teams may commit directly or use short-lived branches. | Frequent integration and delivery; relies on automated checks and small, coordinated changes. |
| **[GitHub Flow](https://docs.github.com/en/get-started/using-github/github-flow)** | Create a short-lived branch, push it, open a pull request, review and check it, then merge to the default branch. | A lightweight review-and-release workflow, often used when the default branch should stay ready to deploy. |
| **Gitflow** | Keep long-lived `main` and `develop` branches, with feature, release, and hotfix branches around them. | More structured release cycles or products that maintain several versions; it adds branching and merge overhead. |

No workflow is right for every team. Prefer a process that fits the release cadence without creating more branches and handoffs than the work needs. For the history of Gitflow, read [Vincent Driessen's original model and 2020 reflection](https://nvie.com/posts/a-successful-git-branching-model/). He describes Gitflow as a model from 2010, cautions against treating it as a universal standard, and suggests simpler workflows for continuous delivery while noting cases where Gitflow may still fit.

After merging, inspect the history with:

```text
git log --graph --oneline --decorate --all
```

## Sharing and Safe Habits

A remote is another copy of a repository, often hosted by GitHub or another service. `git clone` makes a local copy; `git fetch` downloads remote history; `git pull` downloads and integrates changes; `git push` sends local commits to the remote. A pull request adds review and discussion before changes are merged. See GitHub's [GitHub Flow guide](https://docs.github.com/en/get-started/using-github/github-flow) for that workflow in detail.

Review `git status` and diffs before committing. Use `.gitignore` for generated files, but never commit secrets: adding a file to `.gitignore` does not remove secrets already in history. Be cautious with commands that discard changes or rewrite history. Follow this repository's [branch-name and commit-message conventions](../CONTRIBUTING.md).

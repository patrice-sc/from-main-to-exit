# Visual Studio Code

[Visual Studio Code](https://code.visualstudio.com/) (VS Code) is a code editor that runs on Windows, macOS, and Linux. It helps people open a project, read and change files, use a terminal, and run debugging tools. It is an editor, not a programming language: building or running a project may also require a language runtime, compiler, or other tools. The [official documentation](https://code.visualstudio.com/docs) has setup instructions and guides to the editor.

## Work with a Project

Open a project folder in VS Code rather than opening only one source file. The folder becomes the **[workspace](https://code.visualstudio.com/docs/editing/workspaces/workspaces)**: VS Code can show its files, search across them, and use project-specific settings.

The Explorer shows the folder and its files. Select a file to edit it, and save changes to write them to disk. Search can find text across the project; navigation features can jump to a file, symbol, or the place where a function is used.

## Extensions, Terminal, and Debugging

An **[extension](https://code.visualstudio.com/docs/configure/extensions/extensions)** adds support for a language, tool, or workflow. Start with extensions that solve a real need, such as language support or debugging. Extensions are software from their publishers, so review who provides them and what access they need before installing.

For example, [SonarQube for IDE](https://docs.sonarsource.com/sonarqube-for-vs-code/) can show code-analysis feedback in VS Code as you work. Its findings are suggestions to investigate, not proof of a defect: review the code and context before changing it or treating it as a confirmed issue.

The [integrated terminal](https://code.visualstudio.com/docs/terminal/basics) runs a shell inside the editor. It is still a real terminal: commands affect files and programs on the computer, and the current folder matters. VS Code does not make a command safe simply by displaying it in the editor.

[Debugging](https://code.visualstudio.com/docs/debugtest/debugging) lets you pause a running program at a **breakpoint**, inspect values, and step through instructions. The editor provides the interface, while a language extension or debugger connects it to the program. Available debugging features depend on the language and installed tools.

## GitHub and Why It Is Popular

[Git](https://git-scm.com/) is a version-control tool that records changes to files. [GitHub](https://github.com/) is an online service for hosting Git repositories and collaborating on projects. A project can use Git on a computer without GitHub; GitHub provides a shared home for a repository and related collaboration.

For a hands-on introduction to repositories, commits, branches, and remotes, see the [Git and Version Control chapter](07-git.md).

GitHub is popular because it combines repository hosting with tools people use around the code:

- [**Pull requests**](https://docs.github.com/en/pull-requests/reference/pull-requests) let people propose changes, discuss them, and review them before merging.
- [**Issues**](https://docs.github.com/en/issues/tracking-your-work-with-issues/learning-about-issues/about-issues) help track bugs, questions, and planned work.
- Public repositories make it easy to share and discover projects, while private repositories support work that is not public.
- Integrations and automation can connect code changes to checks, releases, and other development tools.
- A large community and ecosystem make it familiar to individual developers, open-source projects, and organizations.

GitHub is one platform for working with Git, not Git itself. Other services can host Git repositories too. VS Code can work with local files and Git, and can connect to GitHub when you choose to use that service.

## GitHub Copilot

[GitHub Copilot](https://github.com/features/copilot) is an AI coding assistant available in supported development tools, including VS Code. Depending on the enabled features, it can suggest code, answer questions about code, or help with editing tasks. See the [Copilot documentation](https://docs.github.com/en/copilot/get-started/about-github-copilot) for an overview.

Treat its output as a suggestion, not as verified work. AI-generated code can be incorrect, incomplete, insecure, or inconsistent with a project's requirements. Read and understand suggestions, check relevant documentation, and run appropriate tests. Review the product's current terms and your organization's rules before sending private code or other sensitive information to an AI service.

## GitHub Codespaces

[GitHub Codespaces](https://github.com/features/codespaces) provides a cloud-hosted development environment for a repository. You can open that environment in a browser or connect to it from VS Code. Its tools and settings can be defined for a project, helping contributors start with a more consistent setup without installing every dependency on their own computer. Read [What are GitHub Codespaces?](https://docs.github.com/en/codespaces/about-codespaces/what-are-codespaces) for setup details.

Codespaces runs on remote computing resources rather than only on your local machine. It requires an internet connection and is subject to account, organization, resource, and billing limits. Keep credentials out of project files, and check which repository and environment you have opened before making changes.

## A Beginner's Workflow

1. Open a project folder and use the Explorer to find its files.
2. Read a file, make a small change, and save it.
3. Use search and navigation to understand how related files fit together.
4. Install a relevant extension only when the project needs it.
5. Follow the project's instructions to run or debug it in the integrated terminal.
6. If using GitHub, review changes before sharing them; if using Copilot, verify its suggestions; if using Codespaces, remember that the environment is remote.

These are separate tools that can work together: VS Code is the editor, Git records project changes, GitHub hosts and coordinates collaboration, Copilot assists with coding, and Codespaces supplies a hosted development environment.

# PC and Essential Tools

## Status

This chapter is being developed. These initial notes introduce the Windows Package Manager and several language toolchains; the remaining topics below will expand the PC setup journey.

## Planned Topics

- A brief history of personal computers
- Operating system and development environment
- Package managers
- Terminal and shell
- Installing development tools

## A Short History of Personal Computers

The PC on a desk is the result of several layers of ideas built over time: a processor runs instructions, an operating system manages programs and files, and firmware prepares the hardware before the operating system starts.

- **1971 — Intel 4004:** one of the first commercially available microprocessors. It put a computer's central processing unit (CPU) on a single chip. It had a 4-bit design and was first made for calculators.
- **Mid-1970s — Z80 and 6502:** these affordable 8-bit processors helped make personal computers practical. The Z80 could run software written for the Intel 8080, including many programs for the CP/M operating system. The MOS 6502 powered computers such as the Apple II and Commodore 8-bit machines.
- **1970s–1980s — CP/M and MS-DOS:** CP/M, made by Digital Research, became a popular operating system for 8-bit business computers. Microsoft's MS-DOS became widely used on IBM-compatible PCs in the 1980s; its predecessor, 86-DOS, was influenced by CP/M.
- **1985 onward — Windows:** early Windows versions provided a graphical environment that ran on top of MS-DOS. Later Windows NT-based versions developed into a separate operating-system family.
- **1991 onward — GNU/Linux:** Linus Torvalds released the Linux kernel, which people combined with GNU tools and other software to make complete operating systems. These systems are commonly distributed as GNU/Linux distributions, often shortened to “Linux.”
- **Late 1990s–2010s — BIOS to UEFI:** Intel began developing EFI in the late 1990s, and published its EFI 1.10 specification in 2002. The UEFI Forum formed in 2005; UEFI 2.0 followed in 2006. UEFI became common on PCs during the 2010s. Firmware is software stored on the computer that runs before the operating system: the traditional PC BIOS initializes hardware and starts the boot process, while UEFI is its newer successor, with support for modern hardware and larger disks. UEFI is not an operating system; it hands control to one.

These are connected milestones, not interchangeable parts. A processor executes instructions; CP/M or MS-DOS manages programs and files; BIOS or UEFI prepares the machine to start that operating system. This distinction helps explain the layers involved when a computer powers on and eventually runs an application.

## Windows: Installing Tools with winget

On Windows, the [Windows Package Manager (`winget`)](https://learn.microsoft.com/en-us/windows/package-manager/winget/) can search for, inspect, install, and upgrade applications from PowerShell or Windows Terminal.

Search for a package, then inspect it before installing:

```powershell
winget search --name Git
winget show --id Git.Git --exact
```

For everyday development tools, prefer an installation for your Windows user when the package supports it:

```powershell
winget install --id Git.Git --exact --scope user
```

User scope avoids a machine-wide installation and usually does not require administrator rights. Not every package supports user scope. If it is unavailable, check the package's installer details and use machine scope only when a machine-wide installation is intended and you have the required administrator approval. See the [`winget install` options](https://learn.microsoft.com/en-us/windows/package-manager/winget/install).

Check for available upgrades and update a specific package with:

```powershell
winget upgrade
winget upgrade --id Git.Git --exact
```

See the [`winget show`](https://learn.microsoft.com/en-us/windows/package-manager/winget/show) and [`winget upgrade`](https://learn.microsoft.com/en-us/windows/package-manager/winget/upgrade) references for command options.

## Linux: Development with WSL

The [Windows Subsystem for Linux (WSL)](https://learn.microsoft.com/en-us/windows/wsl/) lets you run a Linux distribution and its command-line tools alongside Windows. A distribution such as Ubuntu supplies Linux programs and its own package manager; WSL provides the Windows integration and the environment in which that distribution runs.

To install WSL with its default Ubuntu distribution, Microsoft's documented command is:

```powershell
wsl --install
```

Installation may require a restart. On first launch, Ubuntu asks you to create a Linux user account. To choose another distribution, first see the [available distributions](https://learn.microsoft.com/en-us/windows/wsl/basic-commands#list-available-linux-distributions), then follow Microsoft's [WSL installation guide](https://learn.microsoft.com/en-us/windows/wsl/install).

Check which WSL components and distributions are installed:

```powershell
wsl --version
wsl --list --verbose
```

The first command reports WSL component versions. The second lists installed distributions, whether they are running, and whether each uses WSL 1 or WSL 2. WSL 2 runs a Linux kernel in a lightweight virtual machine; WSL 1 uses a different architecture. Choose based on application and tool requirements, and read Microsoft's [WSL 1 and WSL 2 comparison](https://learn.microsoft.com/en-us/windows/wsl/compare-versions) before converting a distribution.

Updating WSL with `wsl --update` updates the WSL platform, not the Linux packages inside a distribution. Use that distribution's package manager to update its programs. The [WSL basic commands reference](https://learn.microsoft.com/en-us/windows/wsl/basic-commands) describes these commands and their effects.

WSL can also be used with Linux container tools. A WSL distribution is a Linux environment, not itself a container. The [deployment chapter](50-deployment-packages-vms-containers.md) introduces containers and explains how they differ from virtual machines.

On supported Windows versions, [WSLg](https://learn.microsoft.com/en-us/windows/wsl/tutorials/gui-apps) can run Linux graphical applications alongside Windows apps. It is optional: the command-line tools in this chapter do not need it. Microsoft's guide lists the supported Windows versions and setup requirements.

## Cross-Platform Language Runtimes and Project Tools

An editor helps you work with code, but it does not necessarily run or build that code. A **runtime** executes a program; a **package manager** downloads and tracks reusable packages; and a **command-line tool** performs a focused development task. One product may provide several of these jobs, but they are still different roles.

Projects describe their dependencies in manifest files and often include a lockfile recording the exact versions selected. Keep those files with the project so that other developers and automated builds can recreate a compatible environment. Do not confuse a tool installed for your whole user account with one whose version is recorded by the project.

### Python and uv

[Python](https://www.python.org/) is a programming language; a Python interpreter executes its programs. [uv](https://docs.astral.sh/uv/) is a separate tool that can install Python versions, manage project dependencies and virtual environments, and run Python programs or command-line tools.

For example, create and run a small project:

```text
uv init hello-world
cd hello-world
uv run hello-world
```

`uv init` creates the project metadata in `pyproject.toml`. Running the project with `uv run` creates or updates its environment as needed. uv records resolved dependencies in `uv.lock`; commit that lockfile so another machine can reproduce the selected versions. Let uv update the lockfile rather than editing it by hand. See the [uv project guide](https://docs.astral.sh/uv/guides/projects/) for details.

### JavaScript and Node.js

[Node.js](https://nodejs.org/en/learn/getting-started/introduction-to-nodejs) is a runtime for JavaScript outside a web browser. [npm](https://nodejs.org/en/learn/getting-started/an-introduction-to-the-npm-package-manager) is its standard package manager: projects declare dependencies and scripts in `package.json`, while `package-lock.json` records a resolved dependency tree.

In a Node.js project, `npm install` installs dependencies and can update the lockfile. `npm ci` is intended for clean, repeatable installs, such as in continuous integration: it requires a lockfile, removes the existing `node_modules` directory, and fails rather than changing a lockfile that disagrees with `package.json`. Run a script declared by the project with `npm run test` (if it defines a `test` script).

`npx` runs a command provided by an npm package. For example, `npx eslint .` can run ESLint when it is available in the project. If the requested package is not installed locally, `npx` may fetch it into the npm cache and ask before running it. Treat that as running third-party code: check the package identity and trust it first. For repeatable project work, prefer declaring tools in `package.json` and committing the lockfile rather than relying on an unpinned package fetched on demand. See the [npx documentation](https://docs.npmjs.com/cli/v11/commands/npx) and [`npm ci` documentation](https://docs.npmjs.com/cli/v11/commands/npm-ci).

### .NET CLI Tools

The .NET SDK includes the `dotnet` command-line interface for building and running .NET projects. A .NET tool is a separately packaged command-line application, distributed as a NuGet package. A **global tool** is installed for your user; a **local tool** has its version recorded in a repository manifest, so the project can share the tool version with contributors.

For example, a repository can pin the Entity Framework Core command-line tool as a local tool:

```text
dotnet new tool-manifest
dotnet tool install dotnet-ef
```

The manifest is saved as `.config/dotnet-tools.json`. Commit it with the project. After cloning the repository, restore its listed tools and run the tool from the repository directory:

```text
dotnet tool restore
dotnet tool run dotnet-ef --version
```

The [database migrations chapter](37-database-schema-migrations.md) shows what `dotnet-ef` can do. A global install, such as `dotnet tool install --global dotnet-ef`, is convenient for personal use, but its version is not controlled by an individual project. .NET tools run with the permissions of the current user, so install tools only from publishers and sources you trust. See Microsoft's documentation for [global and local .NET tools](https://learn.microsoft.com/en-us/dotnet/core/tools/global-tools).

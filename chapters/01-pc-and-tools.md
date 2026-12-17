# PC and Essential Tools

## Status

This chapter is being developed. These initial notes cover installing tools with the Windows Package Manager; the remaining topics below will expand the PC setup journey.

## Planned Topics

- Hardware and operating system
- Package managers
- Terminal and shell
- Installing development tools

## Installing Tools with winget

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

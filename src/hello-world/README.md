# Hello World

This .NET 10 console app prints `Hello, world!`. Its `.csproj` declares the target framework and build settings. Unlike file-based app publishing, a regular project does not enable Native AOT by default, so the container runs on the .NET runtime image.

Run it with the .NET SDK:

```text
dotnet run --project src/hello-world/hello-world.csproj
```

On Windows, publish it as a Linux container image to WSL Containers from the repository root. This requires the .NET 10 SDK and WSL Containers to be installed and enabled:

```text
dotnet publish src/hello-world/hello-world.csproj --configuration Release --os linux --arch x64 /t:PublishContainer -p:ContainerRepository=hello-world -p:ContainerImageTag=local -p:LocalRegistry=Wslc
```

Run the published image locally with WSL Containers:

```text
wslc.exe container run --rm hello-world:local
```

The Azure Pipelines definition publishes the image directly to the agent's Docker daemon with the .NET SDK, runs it with Docker, and prints the full JSON from `docker inspect`. It does not create an image archive or push the image to a registry.

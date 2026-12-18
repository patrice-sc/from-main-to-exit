# Hello World API

This .NET 10 minimal API returns a JSON greeting from its `/` endpoint:

```json
{"message":"Hello, world!"}
```

Run the API from the repository root with the .NET SDK:

```text
dotnet run --project src/hello-world/hello-world.csproj --urls http://localhost:5000
```

Open `http://localhost:5000/` to see the greeting. In the Development environment, the generated OpenAPI document is available at `http://localhost:5000/openapi/v1.json`. The included [`hello-world.http`](hello-world.http) file contains requests for both endpoints.

## Using an `.http` File

An `.http` file is a plain-text collection of HTTP requests. It is useful for trying an API without writing a separate client program. In VS Code, install the [REST Client extension](https://marketplace.visualstudio.com/items?itemName=humao.rest-client) to send requests from the editor.

In [`hello-world.http`](hello-world.http):

- `@baseUrl` defines a variable so requests can share the server address.
- A line beginning with `###` separates one request from the next.
- `GET` and the URL specify the HTTP method and address.
- `Accept: application/json` says the client expects a JSON response.

Start the API with the command above, open `hello-world.http` in VS Code, then select **Send Request** above a request. The response pane shows the status code, headers, and body. The OpenAPI request works when the app is running in the Development environment. These are manual requests, not automated tests.

Publish it as a Linux container image to WSL Containers from the repository root. This requires the .NET 10 SDK and WSL Containers to be installed and enabled:

```text
dotnet publish src/hello-world/hello-world.csproj --configuration Release --os linux --arch x64 /t:PublishContainer -p:ContainerRepository=hello-world -p:ContainerImageTag=local -p:LocalRegistry=Wslc
```

Run the published image locally with WSL Containers:

```text
wslc.exe container run --rm hello-world:local
```

The Azure Pipelines definition publishes the image directly to the agent's Docker daemon with the .NET SDK, starts the API with Docker, and checks its HTTP response. It does not create an image archive or push an image to a registry.

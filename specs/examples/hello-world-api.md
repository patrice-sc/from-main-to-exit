# Hello World API baseline

**Status:** Baseline  

## Context

The existing .NET minimal API in [`src/hello-world/Program.cs`](../../src/hello-world/Program.cs) has a `GET /` endpoint. This specification records its current response. It is not a proposal to change the API.

## Goal

Describe the greeting that a client receives from the root endpoint.

## Requirements

- `GET /` returns an HTTP success response.
- The response is JSON with a `message` string whose value is `Hello, world!`.

## Out of scope

- This baseline does not define authentication, other routes, or changes to the greeting.

## Acceptance criteria

- Given the API is running, when a client sends `GET /`, then the response status is `200`.
- Given the API is running, when a client sends `GET /`, then the response body is a JSON object with `message` set to `Hello, world!`.

## Verification

Prerequisites: the .NET 10 SDK and a `curl` client.

From the repository root, start the API:

```text
dotnet run --project src/hello-world/hello-world.csproj --urls http://localhost:5000
```

In another terminal, run:

```text
curl -i http://localhost:5000/
```

The response must have status `200` and a JSON object whose `message` value is `Hello, world!`. This is a manual smoke check, not an automated test. Stop the API after the check.

## Assumptions and open questions

- None. This specification describes the current endpoint and does not request implementation work.

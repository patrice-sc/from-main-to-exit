var builder = WebApplication.CreateBuilder(args);

builder.Services.AddOpenApi();

var app = builder.Build();

app.MapGet("/", () => TypedResults.Ok(new HelloResponse("Hello, world!")))
    .WithName("GetGreeting")
    .WithSummary("Get a greeting")
    .WithDescription("Returns a simple greeting from the Hello World API.");

if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
}

app.Run();

internal sealed record HelloResponse(string Message);

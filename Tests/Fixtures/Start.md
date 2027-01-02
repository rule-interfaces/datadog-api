One organization has an API key, and most calls take an application key as well. `http` is an `HTTP.Client`:

```swift
let client = Datadog.client(
    key: try Datadog.Key(key),
    application: try Datadog.Key.Application(application),
    origin: try IETF.RFC.`3986`.URI(Datadog.origin(site: "datadoghq.eu")),
    over: http
)
let datadog = Datadog.Path(Datadog.API(over: client))
let monitor = try await datadog.v1.monitor(7).get()
let logs = try await datadog.v2.logs.events.search(filter: .init(query: "service:payment"))
```

An access token of OAuth 2 takes the place of both keys: `try Datadog.client(access: token, over: http)`.

`swift run --traits Generator "Datadog Generator" generate --description Tests/Fixtures/v2.yaml` writes the files again, and `coverage` in the place of `generate` lists what is missing.

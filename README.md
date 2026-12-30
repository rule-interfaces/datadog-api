# datadog-api

The whole API of Datadog, versions 1 and 2, as typed Swift calls written by the generator from Datadog's own description.

## Left out

- The calls Datadog marks as unstable (`x-unstable`, about 800 of the 2,282) are there as any other, and nothing in Swift marks them: Datadog may change them without a new version. `Tests/Fixtures/v2.yaml` names them.
- The five calls that make a page for someone on call and act on it (`v2.onCall.pages.create`, and `acknowledge`, `escalate`, `reroute` and `resolve` of `v2.onCall.page`), and the one that sends events of Product Analytics (`v2.prodlytics.create`), stand at hosts that do not follow from the site. Make a client for each: `Datadog.onCallOrigin(host: "beige.oncall.datadoghq.eu")` and `Datadog.browserIntakeOrigin(host: "browser-intake-datadoghq.eu")` give the address.
- Logs, events, the address ranges and the OpenID configuration go to hosts of their own at the client's site, by themselves. That works where the client's origin is `api.` and a site.
- `Content-Encoding` is a header the caller states; the body is not compressed for it.
- Datadog's own clients turn pages into one sequence, try a refused call again and get a token from a cloud's identity. This package does none of these.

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

## Notice

This package is independent of Datadog: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from Datadog's own descriptions of its API, `Tests/Fixtures/v1.yaml` and `Tests/Fixtures/v2.yaml`, which are [those of DataDog/datadog-api-client-python](https://github.com/DataDog/datadog-api-client-python/tree/ecf7493ffb30269cb699f794e539300ae9d4619d/.generator/schemas), unchanged. They keep their own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`, with Datadog's `NOTICE` beside it); the AGPL and the commercial licence cover only what we add. `Tests/Fixtures/NOTICE.md` names what is corrected in them, and from which source.

`swift run --traits Generator "Datadog Generator" generate --description Tests/Fixtures/v2.yaml` writes the files again, and `coverage` in the place of `generate` lists what is missing.

# Notice

`v1.yaml` and `v2.yaml` in this folder are Datadog's own descriptions of its API, copied unchanged from
https://github.com/DataDog/datadog-api-client-python, where they are `.generator/schemas/v1/openapi.yaml` and
`.generator/schemas/v2/openapi.yaml` on `master`. The weekly update (`.github/workflows/update.yml`) copies them again, from the
addresses in `source.json`, so the history of each file says when its copy was made.

They are Copyright 2020-Present Datadog, Inc. and licensed under the Apache License 2.0. Its text is in `LICENSE` and
Datadog's own notice is in `NOTICE`, both unchanged from there; the update stops when either changes. This package is
not affiliated with Datadog.

## One namespace

Both versions stand at one address, `api.{site}`, so one profile joins the two files. A schema that both files give one
name and two shapes has `V1` before its name where it is that of version 1, such as `V1Event` beside `Event`.

## Corrections

The generator reads the files with the corrections of `profile.json`. Neither file is changed.

| Correction | Source |
|---|---|
| Logs (`/api/v2/logs`, `/api/v2/cilogs`, `/v1/input`), events (`/api/v2/events`), the list of address ranges (`/`) and the OpenID configuration go to a host of their own at the client's site, such as `http-intake.logs.{site}` | the `servers` of each operation, whose `{subdomain}` has that default |
| The five calls of `/api/v2/on-call/pages` and `/api/v2/prodlytics` go to the address the client has | their `servers` list hosts that do not follow from the site; `Datadog.onCallOrigin(host:)` and `Datadog.browserIntakeOrigin(host:)` give them |
| `/` is `ipRanges` and `/v1/input` is `v1.input` in the chain of calls (`x-place`); their addresses are unchanged | they have no `/api` before them |
| One place in an address has one name, such as `{team_id}` for `{super_team_id}` | the operations of that address |
| A GET whose reply holds a list in `data`, or whose `operationId` begins with `List`, is `list` | the reply, the `operationId` |
| A PUT that requires no field of what it changes is `update` | the request body |
| A choice between objects is read by the field that tells them apart (`values`) | the enumerated values of `type` or `response_format` in each |
| `fileRef` and `definition` are required in the two forms of an entity's interface, and `changed_resource` in a change event, so that each is told from the other form | the only field of each form; `ChangeEventCustomAttributes`, which requires it when the event is sent |
| An ignored inferred journey is tried before a candidate | the ignored one requires `ignored_at`, and its other fields are a candidate's |
| `traceID`, `spanID` and `parentID` of a trace's spans are unsigned | their descriptions: "an unsigned 64-bit integer", with an example no signed one holds |
| `definition` of a blueprint of an app is an object | the replies' examples; the file refers to the word `appDefinitions` there |
| A field that an example of a reply leaves out, or gives as `null`, is not required there: `credentials` of `AWSIntegration`, and fields of 22 more schemas that `profile.json` lists under `components` | the examples of the replies; a reply without a required field would be unreadable |

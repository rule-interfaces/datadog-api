# datadog-api

An unofficial interface for the Datadog API. Not affiliated with or endorsed by Datadog.

The whole API of Datadog, versions 1 and 2, as typed Swift calls written by the generator from Datadog's own description.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/datadog-api", branch: "main")`
- `.product(name: "Datadog", package: "datadog-api")`
- `.product(name: "Datadog HTTP Client", package: "datadog-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Datadog Test Support", package: "datadog-api")`

## Start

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

## Products

- `Datadog` (library)
- `Datadog HTTP Client` (library)
- `Datadog Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `DatadogContracts.API.IpRanges`

- `get()`: `GET //ip-ranges.{site}/`

### `DatadogContracts.API.Unstable.Fleet.Agents.Tracers`

- `list(agentKey:_:)`: `GET /api/unstable/fleet/agents/{agentKey}/tracers`

### `DatadogContracts.API.Unstable.Fleet.Schedules`

- `create(_:)`: `POST /api/unstable/fleet/schedules`
- `update(id:_:)`: `PATCH /api/unstable/fleet/schedules/{id}`
- `delete(id:)`: `DELETE /api/unstable/fleet/schedules/{id}`
- `trigger(id:)`: `POST /api/unstable/fleet/schedules/{id}/trigger`

### `DatadogContracts.API.Unstable.Fleet.Tracers`

- `list(_:)`: `GET /api/unstable/fleet/tracers`

### `DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners`

- `list()`: `GET /api/v2/security/application_security/data_scanners`
- `create(_:)`: `POST /api/v2/security/application_security/data_scanners`
- `get(scannerId:)`: `GET /api/v2/security/application_security/data_scanners/{scannerId}`
- `replace(scannerId:_:)`: `PUT /api/v2/security/application_security/data_scanners/{scannerId}`
- `delete(scannerId:)`: `DELETE /api/v2/security/application_security/data_scanners/{scannerId}`

### `DatadogContracts1.V2.Security.Asm.Services`

- `get(serviceFilter:)`: `GET /api/v2/security/asm/services/{serviceFilter}`

### `DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules`

- `list(_:)`: `GET /api/v2/security/code_security/iac_custom_rules`
- `create(_:)`: `POST /api/v2/security/code_security/iac_custom_rules`
- `get(ruleId:)`: `GET /api/v2/security/code_security/iac_custom_rules/{ruleId}`
- `update(ruleId:_:)`: `PATCH /api/v2/security/code_security/iac_custom_rules/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/security/code_security/iac_custom_rules/{ruleId}`

### `DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Publish`

- `update(ruleId:_:)`: `PATCH /api/v2/security/code_security/iac_custom_rules/{ruleId}/publish`

### `DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Revisions`

- `list(ruleId:_:)`: `GET /api/v2/security/code_security/iac_custom_rules/{ruleId}/revisions`

### `DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Validate`

- `callAsFunction(_:)`: `POST /api/v2/security/code_security/iac_custom_rules/validate`

### `DatadogContracts1.V2.Security.Findings`

- `list(_:)`: `GET /api/v2/security/findings`

### `DatadogContracts1.V2.Security.Findings.Assignee`

- `update(_:)`: `PATCH /api/v2/security/findings/assignee`

### `DatadogContracts1.V2.Security.Findings.Automation.DefaultInboxRules`

- `list()`: `GET /api/v2/security/findings/automation/default_inbox_rules`
- `get(ruleId:)`: `GET /api/v2/security/findings/automation/default_inbox_rules/{ruleId}`
- `disable(ruleId:)`: `POST /api/v2/security/findings/automation/default_inbox_rules/{ruleId}/disable`
- `enable(ruleId:)`: `POST /api/v2/security/findings/automation/default_inbox_rules/{ruleId}/enable`

### `DatadogContracts1.V2.Security.Findings.Automation.DueDateRules`

- `list(_:)`: `GET /api/v2/security/findings/automation/due_date_rules`
- `create(_:)`: `POST /api/v2/security/findings/automation/due_date_rules`
- `get(ruleId:)`: `GET /api/v2/security/findings/automation/due_date_rules/{ruleId}`
- `replace(ruleId:_:)`: `PUT /api/v2/security/findings/automation/due_date_rules/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/security/findings/automation/due_date_rules/{ruleId}`

### `DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Reorder`

- `callAsFunction(_:)`: `POST /api/v2/security/findings/automation/due_date_rules/reorder`

### `DatadogContracts1.V2.Security.Findings.Automation.InboxRules`

- `list(_:)`: `GET /api/v2/security/findings/automation/inbox_rules`
- `create(_:)`: `POST /api/v2/security/findings/automation/inbox_rules`
- `get(ruleId:)`: `GET /api/v2/security/findings/automation/inbox_rules/{ruleId}`
- `replace(ruleId:_:)`: `PUT /api/v2/security/findings/automation/inbox_rules/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/security/findings/automation/inbox_rules/{ruleId}`

### `DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Reorder`

- `callAsFunction(_:)`: `POST /api/v2/security/findings/automation/inbox_rules/reorder`

### `DatadogContracts1.V2.Security.Findings.Automation.MuteRules`

- `list(_:)`: `GET /api/v2/security/findings/automation/mute_rules`
- `create(_:)`: `POST /api/v2/security/findings/automation/mute_rules`
- `get(ruleId:)`: `GET /api/v2/security/findings/automation/mute_rules/{ruleId}`
- `replace(ruleId:_:)`: `PUT /api/v2/security/findings/automation/mute_rules/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/security/findings/automation/mute_rules/{ruleId}`

### `DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Reorder`

- `callAsFunction(_:)`: `POST /api/v2/security/findings/automation/mute_rules/reorder`

### `DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules`

- `list(_:)`: `GET /api/v2/security/findings/automation/severity_modifier_rules`
- `create(_:)`: `POST /api/v2/security/findings/automation/severity_modifier_rules`
- `get(ruleId:)`: `GET /api/v2/security/findings/automation/severity_modifier_rules/{ruleId}`
- `replace(ruleId:_:)`: `PUT /api/v2/security/findings/automation/severity_modifier_rules/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/security/findings/automation/severity_modifier_rules/{ruleId}`

### `DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Reorder`

- `callAsFunction(_:)`: `POST /api/v2/security/findings/automation/severity_modifier_rules/reorder`

### `DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules`

- `list(_:)`: `GET /api/v2/security/findings/automation/ticket_creation_rules`
- `create(_:)`: `POST /api/v2/security/findings/automation/ticket_creation_rules`
- `get(ruleId:)`: `GET /api/v2/security/findings/automation/ticket_creation_rules/{ruleId}`
- `replace(ruleId:_:)`: `PUT /api/v2/security/findings/automation/ticket_creation_rules/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/security/findings/automation/ticket_creation_rules/{ruleId}`

### `DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Reorder`

- `callAsFunction(_:)`: `POST /api/v2/security/findings/automation/ticket_creation_rules/reorder`

### `DatadogContracts1.V2.Security.Findings.CasesValue`

- `create(_:)`: `POST /api/v2/security/findings/cases`
- `delete(_:)`: `DELETE /api/v2/security/findings/cases`
- `update(caseId:_:)`: `PATCH /api/v2/security/findings/cases/{caseId}`

### `DatadogContracts1.V2.Security.Findings.JiraIssues`

- `create(_:)`: `POST /api/v2/security/findings/jira_issues`
- `update(_:)`: `PATCH /api/v2/security/findings/jira_issues`

### `DatadogContracts1.V2.Security.Findings.LinearIssues`

- `create(_:)`: `POST /api/v2/security/findings/linear_issues`
- `update(_:)`: `PATCH /api/v2/security/findings/linear_issues`

### `DatadogContracts1.V2.Security.Findings.Mute`

- `update(_:)`: `PATCH /api/v2/security/findings/mute`

### `DatadogContracts1.V2.Security.Findings.NotificationRules`

- `list(_:)`: `GET /api/v2/security/findings/notification_rules`
- `create(_:)`: `POST /api/v2/security/findings/notification_rules`
- `get(notificationRuleId:)`: `GET /api/v2/security/findings/notification_rules/{notificationRuleId}`
- `replace(notificationRuleId:_:)`: `PUT /api/v2/security/findings/notification_rules/{notificationRuleId}`
- `delete(notificationRuleId:)`: `DELETE /api/v2/security/findings/notification_rules/{notificationRuleId}`

### `DatadogContracts1.V2.Security.Findings.NotificationRules.Preview`

- `callAsFunction(_:)`: `POST /api/v2/security/findings/notification_rules/preview`

### `DatadogContracts1.V2.Security.Findings.Search`

- `callAsFunction(_:)`: `POST /api/v2/security/findings/search`

### `DatadogContracts1.V2.Security.Findings.ServicenowTickets`

- `create(_:)`: `POST /api/v2/security/findings/servicenow_tickets`
- `update(_:)`: `PATCH /api/v2/security/findings/servicenow_tickets`

### `DatadogContracts1.V2.Security.Findings.Severity`

- `update(_:)`: `PATCH /api/v2/security/findings/severity`

### `DatadogContracts1.V2.Security.Ownership`

- `get(resourceId:)`: `GET /api/v2/security/ownership/{resourceId}`
- `get(resourceId:ownerType:_:)`: `GET /api/v2/security/ownership/{resourceId}/{ownerType}`
- `feedback(resourceId:ownerType:_:)`: `POST /api/v2/security/ownership/{resourceId}/{ownerType}/feedback`

### `DatadogContracts1.V2.Security.Ownership.Evidence`

- `get(resourceId:ownerType:_:)`: `GET /api/v2/security/ownership/{resourceId}/{ownerType}/evidence`

### `DatadogContracts1.V2.Security.Ownership.History`

- `list(resourceId:_:)`: `GET /api/v2/security/ownership/{resourceId}/history`
- `list(resourceId:ownerType:_:)`: `GET /api/v2/security/ownership/{resourceId}/{ownerType}/history`

### `DatadogContracts1.V2.Security.RemediationGroups`

- `list(_:)`: `GET /api/v2/security/remediation_groups`
- `get(remediationGroupId:)`: `GET /api/v2/security/remediation_groups/{remediationGroupId}`

### `DatadogContracts1.V2.Security.Sboms`

- `list(_:)`: `GET /api/v2/security/sboms`
- `get(assetType:_:)`: `GET /api/v2/security/sboms/{assetType}`

### `DatadogContracts1.V2.Security.ScannedAssetsMetadata`

- `list(_:)`: `GET /api/v2/security/scanned-assets-metadata`

### `DatadogContracts1.V2.Security.Siem.EntityRisks.Contributors`

- `get(entityId:_:)`: `GET /api/v2/security/siem/entity_risks/{entityId}/contributors`

### `DatadogContracts1.V2.Security.Siem.IocExplorer`

- `list(_:)`: `GET /api/v2/security/siem/ioc-explorer`

### `DatadogContracts1.V2.Security.Siem.IocExplorer.Indicator`

- `get(_:)`: `GET /api/v2/security/siem/ioc-explorer/indicator`

### `DatadogContracts1.V2.Security.Siem.IocExplorer.Triage`

- `callAsFunction(_:)`: `POST /api/v2/security/siem/ioc-explorer/triage`

### `DatadogContracts1.V2.Security.Signals.NotificationRules`

- `get()`: `GET /api/v2/security/signals/notification_rules`
- `create(_:)`: `POST /api/v2/security/signals/notification_rules`
- `get(id:)`: `GET /api/v2/security/signals/notification_rules/{id}`
- `update(id:_:)`: `PATCH /api/v2/security/signals/notification_rules/{id}`
- `delete(id:)`: `DELETE /api/v2/security/signals/notification_rules/{id}`

### `DatadogContracts1.V2.Security.ThreatIntel.Stix`

- `create(_:_:)`: `POST /api/v2/security/threat-intel/stix`

### `DatadogContracts1.V2.Security.Vulnerabilities`

- `list(_:)`: `GET /api/v2/security/vulnerabilities`
- `create(_:)`: `POST /api/v2/security/vulnerabilities`

### `DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules`

- `get()`: `GET /api/v2/security/vulnerabilities/notification_rules`
- `create(_:)`: `POST /api/v2/security/vulnerabilities/notification_rules`
- `get(id:)`: `GET /api/v2/security/vulnerabilities/notification_rules/{id}`
- `update(id:_:)`: `PATCH /api/v2/security/vulnerabilities/notification_rules/{id}`
- `delete(id:)`: `DELETE /api/v2/security/vulnerabilities/notification_rules/{id}`

### `DatadogContracts10.V2.Gpu.Benchmarks`

- `list(_:)`: `GET /api/v2/gpu/benchmarks`
- `create(_:)`: `POST /api/v2/gpu/benchmarks`
- `get(benchmarkId:)`: `GET /api/v2/gpu/benchmarks/{benchmarkId}`
- `update(benchmarkId:_:)`: `PATCH /api/v2/gpu/benchmarks/{benchmarkId}`
- `delete(benchmarkId:)`: `DELETE /api/v2/gpu/benchmarks/{benchmarkId}`

### `DatadogContracts10.V2.Gpu.Benchmarks.Datasets`

- `list(_:)`: `GET /api/v2/gpu/benchmarks/datasets`
- `create(_:)`: `POST /api/v2/gpu/benchmarks/datasets`
- `get(datasetId:)`: `GET /api/v2/gpu/benchmarks/datasets/{datasetId}`
- `delete(datasetId:)`: `DELETE /api/v2/gpu/benchmarks/datasets/{datasetId}`
- `complete(datasetId:_:)`: `POST /api/v2/gpu/benchmarks/datasets/{datasetId}/complete`

### `DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts`

- `replace(datasetId:part:_:)`: `PUT /api/v2/gpu/benchmarks/datasets/{datasetId}/parts/{part}`

### `DatadogContracts10.V2.Gpu.Benchmarks.Runs`

- `get(runId:)`: `GET /api/v2/gpu/benchmarks/runs/{runId}`
- `cancel(runId:)`: `POST /api/v2/gpu/benchmarks/runs/{runId}/cancel`
- `list(benchmarkId:_:)`: `GET /api/v2/gpu/benchmarks/{benchmarkId}/runs`
- `create(benchmarkId:_:)`: `POST /api/v2/gpu/benchmarks/{benchmarkId}/runs`

### `DatadogContracts10.V2.Gpu.Benchmarks.Runs.Compare`

- `get(runId:_:)`: `GET /api/v2/gpu/benchmarks/runs/{runId}/compare`

### `DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig`

- `replace(runId:_:)`: `PUT /api/v2/gpu/benchmarks/runs/{runId}/endpoint_config`

### `DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import`

- `callAsFunction(benchmarkId:_:)`: `POST /api/v2/gpu/benchmarks/{benchmarkId}/runs/import`

### `DatadogContracts10.V2.Gpu.Benchmarks.Sweeps`

- `get(sweepId:)`: `GET /api/v2/gpu/benchmarks/sweeps/{sweepId}`
- `cancel(sweepId:)`: `POST /api/v2/gpu/benchmarks/sweeps/{sweepId}/cancel`
- `list(benchmarkId:_:)`: `GET /api/v2/gpu/benchmarks/{benchmarkId}/sweeps`
- `create(benchmarkId:_:_:)`: `POST /api/v2/gpu/benchmarks/{benchmarkId}/sweeps`

### `DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare`

- `get(sweepId:_:)`: `GET /api/v2/gpu/benchmarks/sweeps/{sweepId}/compare`

### `DatadogContracts10.V2.Gpu.Benchmarks.TestConnection`

- `callAsFunction(_:)`: `POST /api/v2/gpu/benchmarks/test-connection`

### `DatadogContracts10.V2.Hamr`

- `get()`: `GET /api/v2/hamr`
- `create(_:)`: `POST /api/v2/hamr`

### `DatadogContracts10.V2.IdentityProviders`

- `list()`: `GET /api/v2/identity_providers`
- `update(idpId:_:)`: `PATCH /api/v2/identity_providers/{idpId}`

### `DatadogContracts10.V2.IdentityProviders.Users`

- `list(idpId:_:)`: `GET /api/v2/identity_providers/{idpId}/users`

### `DatadogContracts10.V2.Idp.EntityIntegrations`

- `get(integrationId:)`: `GET /api/v2/idp/entity_integrations/{integrationId}`
- `replace(integrationId:_:)`: `PUT /api/v2/idp/entity_integrations/{integrationId}`
- `delete(integrationId:)`: `DELETE /api/v2/idp/entity_integrations/{integrationId}`

### `DatadogContracts10.V2.Incidents`

- `list(_:)`: `GET /api/v2/incidents`
- `create(_:)`: `POST /api/v2/incidents`
- `get(incidentId:_:)`: `GET /api/v2/incidents/{incidentId}`
- `update(incidentId:_:_:)`: `PATCH /api/v2/incidents/{incidentId}`
- `delete(incidentId:)`: `DELETE /api/v2/incidents/{incidentId}`
- `page(incidentId:_:)`: `POST /api/v2/incidents/{incidentId}/page`
- `servicenowRecords(incidentId:_:)`: `POST /api/v2/incidents/{incidentId}/servicenow-records`

### `DatadogContracts10.V2.Incidents.Ai.Postmortem`

- `create(incidentId:)`: `POST /api/v2/incidents/{incidentId}/ai/postmortem`

### `DatadogContracts10.V2.Incidents.Attachments`

- `list(incidentId:_:)`: `GET /api/v2/incidents/{incidentId}/attachments`
- `create(incidentId:_:_:)`: `POST /api/v2/incidents/{incidentId}/attachments`
- `update(incidentId:attachmentId:_:_:)`: `PATCH /api/v2/incidents/{incidentId}/attachments/{attachmentId}`
- `delete(incidentId:attachmentId:)`: `DELETE /api/v2/incidents/{incidentId}/attachments/{attachmentId}`

### `DatadogContracts10.V2.Incidents.Attachments.Postmortems`

- `create(incidentId:_:)`: `POST /api/v2/incidents/{incidentId}/attachments/postmortems`

### `DatadogContracts10.V2.Incidents.CasesValue.Page`

- `create(incidentId:_:)`: `POST /api/v2/incidents/{incidentId}/cases/page`

### `DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles`

- `list(_:)`: `GET /api/v2/incidents/config/global/incident-handles`
- `create(_:_:)`: `POST /api/v2/incidents/config/global/incident-handles`
- `replace(_:_:)`: `PUT /api/v2/incidents/config/global/incident-handles`
- `delete(incidentHandleId:)`: `DELETE /api/v2/incidents/config/global/incident-handles/{incidentHandleId}`

### `DatadogContracts10.V2.Incidents.Config.Global.Settings`

- `get()`: `GET /api/v2/incidents/config/global/settings`
- `update(_:)`: `PATCH /api/v2/incidents/config/global/settings`

### `DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations`

- `create(_:)`: `POST /api/v2/incidents/config/google-chat-configurations`
- `update(id:_:)`: `PATCH /api/v2/incidents/config/google-chat-configurations/{id}`

### `DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations`

- `create(_:)`: `POST /api/v2/incidents/config/google-meet-configurations`
- `update(id:_:)`: `PATCH /api/v2/incidents/config/google-meet-configurations/{id}`

### `DatadogContracts10.V2.Incidents.Config.ImpactFields`

- `list()`: `GET /api/v2/incidents/config/impact-fields`
- `create(_:)`: `POST /api/v2/incidents/config/impact-fields`
- `replace(fieldId:_:)`: `PUT /api/v2/incidents/config/impact-fields/{fieldId}`
- `delete(fieldId:)`: `DELETE /api/v2/incidents/config/impact-fields/{fieldId}`

### `DatadogContracts10.V2.Incidents.Config.NotificationRules`

- `list(_:)`: `GET /api/v2/incidents/config/notification-rules`
- `create(_:)`: `POST /api/v2/incidents/config/notification-rules`
- `get(id:_:)`: `GET /api/v2/incidents/config/notification-rules/{id}`
- `replace(id:_:_:)`: `PUT /api/v2/incidents/config/notification-rules/{id}`
- `delete(id:_:)`: `DELETE /api/v2/incidents/config/notification-rules/{id}`

### `DatadogContracts10.V2.Incidents.Config.NotificationTemplates`

- `list(_:)`: `GET /api/v2/incidents/config/notification-templates`
- `create(_:)`: `POST /api/v2/incidents/config/notification-templates`
- `get(id:_:)`: `GET /api/v2/incidents/config/notification-templates/{id}`
- `update(id:_:_:)`: `PATCH /api/v2/incidents/config/notification-templates/{id}`
- `delete(id:_:)`: `DELETE /api/v2/incidents/config/notification-templates/{id}`

### `DatadogContracts10.V2.Incidents.Config.PostmortemTemplates`

- `list(_:)`: `GET /api/v2/incidents/config/postmortem-templates`
- `create(_:)`: `POST /api/v2/incidents/config/postmortem-templates`
- `get(templateId:)`: `GET /api/v2/incidents/config/postmortem-templates/{templateId}`
- `update(templateId:_:)`: `PATCH /api/v2/incidents/config/postmortem-templates/{templateId}`
- `delete(templateId:)`: `DELETE /api/v2/incidents/config/postmortem-templates/{templateId}`

### `DatadogContracts10.V2.Incidents.Config.Rules`

- `list(_:)`: `GET /api/v2/incidents/config/rules`
- `create(_:)`: `POST /api/v2/incidents/config/rules`
- `get(ruleId:)`: `GET /api/v2/incidents/config/rules/{ruleId}`
- `update(ruleId:_:)`: `PATCH /api/v2/incidents/config/rules/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/incidents/config/rules/{ruleId}`

### `DatadogContracts10.V2.Incidents.Config.Statuses`

- `list(_:)`: `GET /api/v2/incidents/config/statuses`
- `create(_:_:)`: `POST /api/v2/incidents/config/statuses`
- `get(statusId:_:)`: `GET /api/v2/incidents/config/statuses/{statusId}`
- `update(statusId:_:_:)`: `PATCH /api/v2/incidents/config/statuses/{statusId}`
- `delete(statusId:)`: `DELETE /api/v2/incidents/config/statuses/{statusId}`

### `DatadogContracts10.V2.Incidents.Config.TransitionForms`

- `list(_:)`: `GET /api/v2/incidents/config/transition-forms`
- `create(_:)`: `POST /api/v2/incidents/config/transition-forms`
- `update(transitionFormId:_:)`: `PATCH /api/v2/incidents/config/transition-forms/{transitionFormId}`

### `DatadogContracts10.V2.Incidents.Config.Types`

- `list(_:)`: `GET /api/v2/incidents/config/types`
- `create(_:)`: `POST /api/v2/incidents/config/types`
- `get(incidentTypeId:)`: `GET /api/v2/incidents/config/types/{incidentTypeId}`
- `update(incidentTypeId:_:)`: `PATCH /api/v2/incidents/config/types/{incidentTypeId}`
- `delete(incidentTypeId:)`: `DELETE /api/v2/incidents/config/types/{incidentTypeId}`

### `DatadogContracts10.V2.Incidents.Config.Types.OrgSettings`

- `list(_:)`: `GET /api/v2/incidents/config/types/org-settings`
- `get(incidentTypeId:_:)`: `GET /api/v2/incidents/config/types/{incidentTypeId}/org-settings`

### `DatadogContracts10.V2.Incidents.Config.UserDefinedFields`

- `list(_:)`: `GET /api/v2/incidents/config/user-defined-fields`
- `create(_:_:)`: `POST /api/v2/incidents/config/user-defined-fields`
- `get(fieldId:_:)`: `GET /api/v2/incidents/config/user-defined-fields/{fieldId}`
- `update(fieldId:_:_:)`: `PATCH /api/v2/incidents/config/user-defined-fields/{fieldId}`
- `delete(fieldId:)`: `DELETE /api/v2/incidents/config/user-defined-fields/{fieldId}`

### `DatadogContracts10.V2.Incidents.Config.UserDefinedRoles`

- `list(_:)`: `GET /api/v2/incidents/config/user-defined-roles`
- `create(_:_:)`: `POST /api/v2/incidents/config/user-defined-roles`
- `get(roleId:_:)`: `GET /api/v2/incidents/config/user-defined-roles/{roleId}`
- `update(roleId:_:_:)`: `PATCH /api/v2/incidents/config/user-defined-roles/{roleId}`
- `delete(roleId:)`: `DELETE /api/v2/incidents/config/user-defined-roles/{roleId}`

### `DatadogContracts10.V2.Incidents.Configurations`

- `create(incidentId:_:)`: `POST /api/v2/incidents/{incidentId}/configurations`
- `update(incidentId:_:)`: `PATCH /api/v2/incidents/{incidentId}/configurations`

### `DatadogContracts10.V2.Incidents.Impacts`

- `list(incidentId:_:)`: `GET /api/v2/incidents/{incidentId}/impacts`
- `create(incidentId:_:_:)`: `POST /api/v2/incidents/{incidentId}/impacts`
- `update(incidentId:impactId:_:_:)`: `PATCH /api/v2/incidents/{incidentId}/impacts/{impactId}`
- `delete(incidentId:impactId:)`: `DELETE /api/v2/incidents/{incidentId}/impacts/{impactId}`

### `DatadogContracts10.V2.Incidents.Import`

- `callAsFunction(_:_:)`: `POST /api/v2/incidents/import`

### `DatadogContracts10.V2.Incidents.Pages.Link`

- `create(incidentId:_:)`: `POST /api/v2/incidents/{incidentId}/pages/link`

### `DatadogContracts10.V2.Incidents.Relationships.Integrations`

- `list(incidentId:)`: `GET /api/v2/incidents/{incidentId}/relationships/integrations`
- `create(incidentId:_:)`: `POST /api/v2/incidents/{incidentId}/relationships/integrations`
- `get(incidentId:integrationMetadataId:)`: `GET /api/v2/incidents/{incidentId}/relationships/integrations/{integrationMetadataId}`
- `update(incidentId:integrationMetadataId:_:)`: `PATCH /api/v2/incidents/{incidentId}/relationships/integrations/{integrationMetadataId}`
- `delete(incidentId:integrationMetadataId:)`: `DELETE /api/v2/incidents/{incidentId}/relationships/integrations/{integrationMetadataId}`

### `DatadogContracts10.V2.Incidents.Relationships.Todos`

- `list(incidentId:)`: `GET /api/v2/incidents/{incidentId}/relationships/todos`
- `create(incidentId:_:)`: `POST /api/v2/incidents/{incidentId}/relationships/todos`
- `get(incidentId:todoId:)`: `GET /api/v2/incidents/{incidentId}/relationships/todos/{todoId}`
- `update(incidentId:todoId:_:)`: `PATCH /api/v2/incidents/{incidentId}/relationships/todos/{todoId}`
- `delete(incidentId:todoId:)`: `DELETE /api/v2/incidents/{incidentId}/relationships/todos/{todoId}`

### `DatadogContracts10.V2.Incidents.Responders`

- `list(incidentId:_:)`: `GET /api/v2/incidents/{incidentId}/responders`
- `create(incidentId:_:)`: `POST /api/v2/incidents/{incidentId}/responders`
- `get(incidentId:responderId:)`: `GET /api/v2/incidents/{incidentId}/responders/{responderId}`
- `delete(incidentId:responderId:)`: `DELETE /api/v2/incidents/{incidentId}/responders/{responderId}`

### `DatadogContracts10.V2.Incidents.Search`

- `callAsFunction(_:)`: `GET /api/v2/incidents/search`

### `DatadogContracts10.V2.Incidents.TimestampOverrides`

- `list(incidentId:)`: `GET /api/v2/incidents/{incidentId}/timestamp-overrides`
- `create(incidentId:_:)`: `POST /api/v2/incidents/{incidentId}/timestamp-overrides`
- `update(incidentId:id:_:)`: `PATCH /api/v2/incidents/{incidentId}/timestamp-overrides/{id}`
- `delete(incidentId:id:)`: `DELETE /api/v2/incidents/{incidentId}/timestamp-overrides/{id}`

### `DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/anthropic-usage-and-costs/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/anthropic-usage-and-costs/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/anthropic-usage-and-costs/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/anthropic-usage-and-costs/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/anthropic-usage-and-costs/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/azure-openai/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/azure-openai/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/azure-openai/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/azure-openai/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/azure-openai/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/chatgpt-enterprise/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/chatgpt-enterprise/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/chatgpt-enterprise/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/chatgpt-enterprise/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/chatgpt-enterprise/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/claude-compliance/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/claude-compliance/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/claude-compliance/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/claude-compliance/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/claude-compliance/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/coreweave-cloud/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/coreweave-cloud/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/coreweave-cloud/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/coreweave-cloud/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/coreweave-cloud/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/databricks/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/databricks/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/databricks/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/databricks/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/databricks/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/elastic-cloud/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/elastic-cloud/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/elastic-cloud/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/elastic-cloud/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/elastic-cloud/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/github-costs/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/github-costs/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/github-costs/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/github-costs/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/github-costs/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/nebius-cloud/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/nebius-cloud/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/nebius-cloud/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/nebius-cloud/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/nebius-cloud/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/openai-audit-logs/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/openai-audit-logs/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/openai-audit-logs/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/openai-audit-logs/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/openai-audit-logs/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/openai-codex/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/openai-codex/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/openai-codex/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/openai-codex/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/openai-codex/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/openai-compliance/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/openai-compliance/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/openai-compliance/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/openai-compliance/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/openai-compliance/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/openai-model-inference/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/openai-model-inference/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/openai-model-inference/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/openai-model-inference/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/openai-model-inference/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/openai-usage-and-costs/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/openai-usage-and-costs/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/openai-usage-and-costs/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/openai-usage-and-costs/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/openai-usage-and-costs/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/snowflake/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/snowflake/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/snowflake/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/snowflake/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/snowflake/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/temporal-cloud-openmetrics/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/temporal-cloud-openmetrics/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/temporal-cloud-openmetrics/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/temporal-cloud-openmetrics/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/temporal-cloud-openmetrics/accounts/{accountId}`

### `DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts`

- `list()`: `GET /api/v2/integration-interfaces/twilio/accounts`
- `create(_:)`: `POST /api/v2/integration-interfaces/twilio/accounts`
- `get(accountId:)`: `GET /api/v2/integration-interfaces/twilio/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integration-interfaces/twilio/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration-interfaces/twilio/accounts/{accountId}`

### `DatadogContracts12.V2.Integration.Aws.Accounts`

- `list(_:)`: `GET /api/v2/integration/aws/accounts`
- `create(_:)`: `POST /api/v2/integration/aws/accounts`
- `get(awsAccountConfigId:)`: `GET /api/v2/integration/aws/accounts/{awsAccountConfigId}`
- `update(awsAccountConfigId:_:)`: `PATCH /api/v2/integration/aws/accounts/{awsAccountConfigId}`
- `delete(awsAccountConfigId:)`: `DELETE /api/v2/integration/aws/accounts/{awsAccountConfigId}`

### `DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig`

- `get(awsAccountConfigId:)`: `GET /api/v2/integration/aws/accounts/{awsAccountConfigId}/ccm_config`
- `create(awsAccountConfigId:_:)`: `POST /api/v2/integration/aws/accounts/{awsAccountConfigId}/ccm_config`
- `update(awsAccountConfigId:_:)`: `PATCH /api/v2/integration/aws/accounts/{awsAccountConfigId}/ccm_config`
- `delete(awsAccountConfigId:)`: `DELETE /api/v2/integration/aws/accounts/{awsAccountConfigId}/ccm_config`

### `DatadogContracts12.V2.Integration.Aws.Accounts.MetricNameFilterPreview`

- `get(awsAccountConfigId:)`: `GET /api/v2/integration/aws/accounts/{awsAccountConfigId}/metric_name_filter_preview`
- `create(awsAccountConfigId:_:)`: `POST /api/v2/integration/aws/accounts/{awsAccountConfigId}/metric_name_filter_preview`

### `DatadogContracts12.V2.Integration.Aws.AvailableNamespaces`

- `list()`: `GET /api/v2/integration/aws/available_namespaces`

### `DatadogContracts12.V2.Integration.Aws.EventBridge`

- `list()`: `GET /api/v2/integration/aws/event_bridge`
- `create(_:)`: `POST /api/v2/integration/aws/event_bridge`
- `delete(_:)`: `DELETE /api/v2/integration/aws/event_bridge`

### `DatadogContracts12.V2.Integration.Aws.GenerateNewExternalId`

- `callAsFunction()`: `POST /api/v2/integration/aws/generate_new_external_id`

### `DatadogContracts12.V2.Integration.Aws.IamPermissions`

- `get()`: `GET /api/v2/integration/aws/iam_permissions`

### `DatadogContracts12.V2.Integration.Aws.IamPermissions.ResourceCollection`

- `get()`: `GET /api/v2/integration/aws/iam_permissions/resource_collection`

### `DatadogContracts12.V2.Integration.Aws.IamPermissions.Standard`

- `get()`: `GET /api/v2/integration/aws/iam_permissions/standard`

### `DatadogContracts12.V2.Integration.Aws.Logs.Services`

- `list()`: `GET /api/v2/integration/aws/logs/services`

### `DatadogContracts12.V2.Integration.Aws.ValidateCcmConfig`

- `callAsFunction(_:)`: `POST /api/v2/integration/aws/validate_ccm_config`

### `DatadogContracts12.V2.Integration.Aws.ValidateManagedPolicy`

- `callAsFunction(_:)`: `POST /api/v2/integration/aws/validate_managed_policy`

### `DatadogContracts12.V2.Integration.Gcp.Accounts`

- `list()`: `GET /api/v2/integration/gcp/accounts`
- `create(_:)`: `POST /api/v2/integration/gcp/accounts`
- `update(accountId:_:)`: `PATCH /api/v2/integration/gcp/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration/gcp/accounts/{accountId}`

### `DatadogContracts12.V2.Integration.Gcp.StsDelegate`

- `get()`: `GET /api/v2/integration/gcp/sts_delegate`
- `create(_:)`: `POST /api/v2/integration/gcp/sts_delegate`

### `DatadogContracts12.V2.Integration.GoogleChat.Organizations`

- `list()`: `GET /api/v2/integration/google-chat/organizations`
- `get(organizationBindingId:)`: `GET /api/v2/integration/google-chat/organizations/{organizationBindingId}`
- `delete(organizationBindingId:)`: `DELETE /api/v2/integration/google-chat/organizations/{organizationBindingId}`

### `DatadogContracts12.V2.Integration.GoogleChat.Organizations.App.NamedSpaces`

- `get(domainName:spaceDisplayName:)`: `GET /api/v2/integration/google-chat/organizations/app/named-spaces/{domainName}/{spaceDisplayName}`

### `DatadogContracts12.V2.Integration.GoogleChat.Organizations.DelegatedUser`

- `get(organizationBindingId:)`: `GET /api/v2/integration/google-chat/organizations/{organizationBindingId}/delegated-user`
- `delete(organizationBindingId:)`: `DELETE /api/v2/integration/google-chat/organizations/{organizationBindingId}/delegated-user`

### `DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles`

- `list(organizationBindingId:)`: `GET /api/v2/integration/google-chat/organizations/{organizationBindingId}/organization-handles`
- `create(organizationBindingId:_:)`: `POST /api/v2/integration/google-chat/organizations/{organizationBindingId}/organization-handles`
- `get(organizationBindingId:handleId:)`: `GET /api/v2/integration/google-chat/organizations/{organizationBindingId}/organization-handles/{handleId}`
- `update(organizationBindingId:handleId:_:)`: `PATCH /api/v2/integration/google-chat/organizations/{organizationBindingId}/organization-handles/{handleId}`
- `delete(organizationBindingId:handleId:)`: `DELETE /api/v2/integration/google-chat/organizations/{organizationBindingId}/organization-handles/{handleId}`

### `DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences`

- `list(organizationBindingId:)`: `GET /api/v2/integration/google-chat/organizations/{organizationBindingId}/target-audiences`
- `create(organizationBindingId:_:)`: `POST /api/v2/integration/google-chat/organizations/{organizationBindingId}/target-audiences`
- `get(organizationBindingId:targetAudienceId:)`: `GET /api/v2/integration/google-chat/organizations/{organizationBindingId}/target-audiences/{targetAudienceId}`
- `update(organizationBindingId:targetAudienceId:_:)`: `PATCH /api/v2/integration/google-chat/organizations/{organizationBindingId}/target-audiences/{targetAudienceId}`
- `delete(organizationBindingId:targetAudienceId:)`: `DELETE /api/v2/integration/google-chat/organizations/{organizationBindingId}/target-audiences/{targetAudienceId}`

### `DatadogContracts12.V2.Integration.Jira.Accounts`

- `list()`: `GET /api/v2/integration/jira/accounts`
- `delete(accountId:)`: `DELETE /api/v2/integration/jira/accounts/{accountId}`

### `DatadogContracts12.V2.Integration.Jira.IssueTemplates`

- `list()`: `GET /api/v2/integration/jira/issue-templates`
- `create(_:)`: `POST /api/v2/integration/jira/issue-templates`
- `get(issueTemplateId:)`: `GET /api/v2/integration/jira/issue-templates/{issueTemplateId}`
- `update(issueTemplateId:_:)`: `PATCH /api/v2/integration/jira/issue-templates/{issueTemplateId}`
- `delete(issueTemplateId:)`: `DELETE /api/v2/integration/jira/issue-templates/{issueTemplateId}`

### `DatadogContracts12.V2.Integration.MsTeams.Configuration.Channel`

- `get(tenantName:teamName:channelName:)`: `GET /api/v2/integration/ms-teams/configuration/channel/{tenantName}/{teamName}/{channelName}`

### `DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles`

- `list(_:)`: `GET /api/v2/integration/ms-teams/configuration/tenant-based-handles`
- `create(_:)`: `POST /api/v2/integration/ms-teams/configuration/tenant-based-handles`
- `get(handleId:)`: `GET /api/v2/integration/ms-teams/configuration/tenant-based-handles/{handleId}`
- `update(handleId:_:)`: `PATCH /api/v2/integration/ms-teams/configuration/tenant-based-handles/{handleId}`
- `delete(handleId:)`: `DELETE /api/v2/integration/ms-teams/configuration/tenant-based-handles/{handleId}`

### `DatadogContracts12.V2.Integration.MsTeams.Configuration.UserBinding`

- `delete(tenantId:)`: `DELETE /api/v2/integration/ms-teams/configuration/user-binding/{tenantId}`

### `DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles`

- `list(_:)`: `GET /api/v2/integration/ms-teams/configuration/workflows-webhook-handles`
- `create(_:)`: `POST /api/v2/integration/ms-teams/configuration/workflows-webhook-handles`
- `get(handleId:)`: `GET /api/v2/integration/ms-teams/configuration/workflows-webhook-handles/{handleId}`
- `update(handleId:_:)`: `PATCH /api/v2/integration/ms-teams/configuration/workflows-webhook-handles/{handleId}`
- `delete(handleId:)`: `DELETE /api/v2/integration/ms-teams/configuration/workflows-webhook-handles/{handleId}`

### `DatadogContracts12.V2.Integration.Oci.Products`

- `list(_:)`: `GET /api/v2/integration/oci/products`

### `DatadogContracts12.V2.Integration.Oci.Tenancies`

- `list()`: `GET /api/v2/integration/oci/tenancies`
- `create(_:)`: `POST /api/v2/integration/oci/tenancies`
- `get(tenancyOcid:)`: `GET /api/v2/integration/oci/tenancies/{tenancyOcid}`
- `update(tenancyOcid:_:)`: `PATCH /api/v2/integration/oci/tenancies/{tenancyOcid}`
- `delete(tenancyOcid:)`: `DELETE /api/v2/integration/oci/tenancies/{tenancyOcid}`

### `DatadogContracts12.V2.Integration.Opsgenie.Accounts`

- `list()`: `GET /api/v2/integration/opsgenie/accounts`
- `create(_:)`: `POST /api/v2/integration/opsgenie/accounts`
- `update(accountId:_:)`: `PATCH /api/v2/integration/opsgenie/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integration/opsgenie/accounts/{accountId}`

### `DatadogContracts12.V2.Integration.Opsgenie.Services`

- `list()`: `GET /api/v2/integration/opsgenie/services`
- `create(_:)`: `POST /api/v2/integration/opsgenie/services`
- `get(integrationServiceId:)`: `GET /api/v2/integration/opsgenie/services/{integrationServiceId}`
- `update(integrationServiceId:_:)`: `PATCH /api/v2/integration/opsgenie/services/{integrationServiceId}`
- `delete(integrationServiceId:)`: `DELETE /api/v2/integration/opsgenie/services/{integrationServiceId}`

### `DatadogContracts12.V2.Integration.Servicenow.AssignmentGroups`

- `get(instanceId:)`: `GET /api/v2/integration/servicenow/assignment_groups/{instanceId}`

### `DatadogContracts12.V2.Integration.Servicenow.BusinessServices`

- `get(instanceId:)`: `GET /api/v2/integration/servicenow/business_services/{instanceId}`

### `DatadogContracts12.V2.Integration.Servicenow.Handles`

- `list()`: `GET /api/v2/integration/servicenow/handles`
- `create(_:)`: `POST /api/v2/integration/servicenow/handles`
- `get(templateId:)`: `GET /api/v2/integration/servicenow/handles/{templateId}`
- `replace(templateId:_:)`: `PUT /api/v2/integration/servicenow/handles/{templateId}`
- `delete(templateId:)`: `DELETE /api/v2/integration/servicenow/handles/{templateId}`

### `DatadogContracts12.V2.Integration.Servicenow.Instances`

- `list()`: `GET /api/v2/integration/servicenow/instances`

### `DatadogContracts12.V2.Integration.Servicenow.Users`

- `get(instanceId:)`: `GET /api/v2/integration/servicenow/users/{instanceId}`

### `DatadogContracts12.V2.Integration.Slack.UserBindings`

- `list(_:)`: `GET /api/v2/integration/slack/user-bindings`

### `DatadogContracts12.V2.Integration.Statuspage.Account`

- `get()`: `GET /api/v2/integration/statuspage/account`
- `create(_:)`: `POST /api/v2/integration/statuspage/account`
- `update(_:)`: `PATCH /api/v2/integration/statuspage/account`
- `delete()`: `DELETE /api/v2/integration/statuspage/account`

### `DatadogContracts12.V2.Integration.Statuspage.UrlSettings`

- `list()`: `GET /api/v2/integration/statuspage/url_settings`
- `create(_:)`: `POST /api/v2/integration/statuspage/url_settings`
- `update(statuspageUrlSettingId:_:)`: `PATCH /api/v2/integration/statuspage/url_settings/{statuspageUrlSettingId}`
- `delete(statuspageUrlSettingId:)`: `DELETE /api/v2/integration/statuspage/url_settings/{statuspageUrlSettingId}`

### `DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod`

- `list(_:)`: `GET /api/v2/integration/webhooks/configuration/auth-method`

### `DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials`

- `create(_:)`: `POST /api/v2/integration/webhooks/configuration/auth-method/oauth2-client-credentials`
- `get(authMethodId:)`: `GET /api/v2/integration/webhooks/configuration/auth-method/oauth2-client-credentials/{authMethodId}`
- `update(authMethodId:_:)`: `PATCH /api/v2/integration/webhooks/configuration/auth-method/oauth2-client-credentials/{authMethodId}`
- `delete(authMethodId:)`: `DELETE /api/v2/integration/webhooks/configuration/auth-method/oauth2-client-credentials/{authMethodId}`

### `DatadogContracts13.V2.Integrations`

- `list()`: `GET /api/v2/integrations`

### `DatadogContracts13.V2.Integrations.Cloudflare.Accounts`

- `list()`: `GET /api/v2/integrations/cloudflare/accounts`
- `create(_:)`: `POST /api/v2/integrations/cloudflare/accounts`
- `get(accountId:)`: `GET /api/v2/integrations/cloudflare/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integrations/cloudflare/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integrations/cloudflare/accounts/{accountId}`

### `DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts`

- `list()`: `GET /api/v2/integrations/confluent-cloud/accounts`
- `create(_:)`: `POST /api/v2/integrations/confluent-cloud/accounts`
- `get(accountId:)`: `GET /api/v2/integrations/confluent-cloud/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integrations/confluent-cloud/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integrations/confluent-cloud/accounts/{accountId}`

### `DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources`

- `list(accountId:)`: `GET /api/v2/integrations/confluent-cloud/accounts/{accountId}/resources`
- `create(accountId:_:)`: `POST /api/v2/integrations/confluent-cloud/accounts/{accountId}/resources`
- `get(accountId:resourceId:)`: `GET /api/v2/integrations/confluent-cloud/accounts/{accountId}/resources/{resourceId}`
- `update(accountId:resourceId:_:)`: `PATCH /api/v2/integrations/confluent-cloud/accounts/{accountId}/resources/{resourceId}`
- `delete(accountId:resourceId:)`: `DELETE /api/v2/integrations/confluent-cloud/accounts/{accountId}/resources/{resourceId}`

### `DatadogContracts13.V2.Integrations.Fastly.Accounts`

- `list()`: `GET /api/v2/integrations/fastly/accounts`
- `create(_:)`: `POST /api/v2/integrations/fastly/accounts`
- `get(accountId:)`: `GET /api/v2/integrations/fastly/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integrations/fastly/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integrations/fastly/accounts/{accountId}`

### `DatadogContracts13.V2.Integrations.Fastly.Accounts.Services`

- `list(accountId:)`: `GET /api/v2/integrations/fastly/accounts/{accountId}/services`
- `create(accountId:_:)`: `POST /api/v2/integrations/fastly/accounts/{accountId}/services`
- `get(accountId:serviceId:)`: `GET /api/v2/integrations/fastly/accounts/{accountId}/services/{serviceId}`
- `update(accountId:serviceId:_:)`: `PATCH /api/v2/integrations/fastly/accounts/{accountId}/services/{serviceId}`
- `delete(accountId:serviceId:)`: `DELETE /api/v2/integrations/fastly/accounts/{accountId}/services/{serviceId}`

### `DatadogContracts13.V2.Integrations.Okta.Accounts`

- `list()`: `GET /api/v2/integrations/okta/accounts`
- `create(_:)`: `POST /api/v2/integrations/okta/accounts`
- `get(accountId:)`: `GET /api/v2/integrations/okta/accounts/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/integrations/okta/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/integrations/okta/accounts/{accountId}`

### `DatadogContracts13.V2.IpAllowlist`

- `get()`: `GET /api/v2/ip_allowlist`
- `update(_:)`: `PATCH /api/v2/ip_allowlist`

### `DatadogContracts13.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic`

- `list(clusterName:_:)`: `GET /api/v2/kubernetes/autoscaling/clusters/{clusterName}/recommendations/periodic`

### `DatadogContracts13.V2.LlmObs.V1.AnnotatedInteractions`

- `get(_:)`: `GET /api/v2/llm-obs/v1/annotated-interactions`

### `DatadogContracts13.V2.LlmObs.V1.AnnotationQueues`

- `list(_:)`: `GET /api/v2/llm-obs/v1/annotation-queues`
- `create(_:)`: `POST /api/v2/llm-obs/v1/annotation-queues`
- `update(queueId:_:)`: `PATCH /api/v2/llm-obs/v1/annotation-queues/{queueId}`
- `delete(queueId:)`: `DELETE /api/v2/llm-obs/v1/annotation-queues/{queueId}`

### `DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions`

- `get(queueId:)`: `GET /api/v2/llm-obs/v1/annotation-queues/{queueId}/annotated-interactions`
- `get(queueId:interactionId:_:)`: `GET /api/v2/llm-obs/v1/annotation-queues/{queueId}/annotated-interactions/{interactionId}`

### `DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations`

- `callAsFunction(queueId:_:)`: `POST /api/v2/llm-obs/v1/annotation-queues/{queueId}/annotations`

### `DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete`

- `callAsFunction(queueId:_:)`: `POST /api/v2/llm-obs/v1/annotation-queues/{queueId}/annotations/delete`

### `DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions`

- `callAsFunction(queueId:_:)`: `POST /api/v2/llm-obs/v1/annotation-queues/{queueId}/interactions`

### `DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete`

- `callAsFunction(queueId:_:)`: `POST /api/v2/llm-obs/v1/annotation-queues/{queueId}/interactions/delete`

### `DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema`

- `get(queueId:)`: `GET /api/v2/llm-obs/v1/annotation-queues/{queueId}/label-schema`
- `replace(queueId:_:)`: `PUT /api/v2/llm-obs/v1/annotation-queues/{queueId}/label-schema`

### `DatadogContracts13.V2.LlmObs.V1.Datasets`

- `list(projectId:_:)`: `GET /api/v2/llm-obs/v1/{projectId}/datasets`
- `create(projectId:_:)`: `POST /api/v2/llm-obs/v1/{projectId}/datasets`
- `update(projectId:datasetId:_:)`: `PATCH /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}`
- `batchUpdate(projectId:datasetId:_:)`: `POST /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/batch_update`
- `clone(projectId:datasetId:_:)`: `POST /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/clone`
- `restore(projectId:datasetId:_:)`: `POST /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/restore`

### `DatadogContracts13.V2.LlmObs.V1.Datasets.Delete`

- `callAsFunction(projectId:_:)`: `POST /api/v2/llm-obs/v1/{projectId}/datasets/delete`

### `DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState`

- `get(projectId:datasetId:)`: `GET /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/draft_state`

### `DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Lock`

- `update(projectId:datasetId:)`: `PATCH /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/draft_state/lock`

### `DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Unlock`

- `update(projectId:datasetId:)`: `PATCH /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/draft_state/unlock`

### `DatadogContracts13.V2.LlmObs.V1.Datasets.Export`

- `callAsFunction(projectId:datasetId:_:)`: `GET /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/export`

### `DatadogContracts13.V2.LlmObs.V1.Datasets.Records`

- `list(projectId:datasetId:_:)`: `GET /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/records`
- `create(projectId:datasetId:_:)`: `POST /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/records`
- `update(projectId:datasetId:_:)`: `PATCH /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/records`

### `DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Delete`

- `callAsFunction(projectId:datasetId:_:)`: `POST /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/records/delete`

### `DatadogContracts13.V2.LlmObs.V1.Datasets.Versions`

- `list(projectId:datasetId:)`: `GET /api/v2/llm-obs/v1/{projectId}/datasets/{datasetId}/versions`

### `DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom`

- `list()`: `GET /api/v2/llm-obs/v1/evaluators/custom`
- `get(evalName:)`: `GET /api/v2/llm-obs/v1/evaluators/custom/{evalName}`
- `replace(evalName:_:)`: `PUT /api/v2/llm-obs/v1/evaluators/custom/{evalName}`
- `delete(evalName:)`: `DELETE /api/v2/llm-obs/v1/evaluators/custom/{evalName}`

### `DatadogContracts13.V2.LlmObs.V1.Experimentation.Analytics`

- `create(_:)`: `POST /api/v2/llm-obs/v1/experimentation/analytics`

### `DatadogContracts13.V2.LlmObs.V1.Experimentation.Search`

- `callAsFunction(_:)`: `POST /api/v2/llm-obs/v1/experimentation/search`

### `DatadogContracts13.V2.LlmObs.V1.Experimentation.SimpleSearch`

- `callAsFunction(_:)`: `POST /api/v2/llm-obs/v1/experimentation/simple-search`

### `DatadogContracts13.V2.LlmObs.V1.Experiments`

- `list(_:)`: `GET /api/v2/llm-obs/v1/experiments`
- `create(_:)`: `POST /api/v2/llm-obs/v1/experiments`
- `update(experimentId:_:)`: `PATCH /api/v2/llm-obs/v1/experiments/{experimentId}`

### `DatadogContracts13.V2.LlmObs.V1.Experiments.Delete`

- `callAsFunction(_:)`: `POST /api/v2/llm-obs/v1/experiments/delete`

### `DatadogContracts13.V2.LlmObs.V1.Experiments.Events`

- `list(experimentId:)`: `GET /api/v2/llm-obs/v1/experiments/{experimentId}/events`
- `create(experimentId:_:)`: `POST /api/v2/llm-obs/v1/experiments/{experimentId}/events`

### `DatadogContracts13.V2.LlmObs.V1.Integrations`

- `inference(integration:accountId:_:)`: `POST /api/v2/llm-obs/v1/integrations/{integration}/{accountId}/inference`

### `DatadogContracts13.V2.LlmObs.V1.Integrations.Accounts`

- `list(integration:)`: `GET /api/v2/llm-obs/v1/integrations/{integration}/accounts`

### `DatadogContracts13.V2.LlmObs.V1.Integrations.Models`

- `list(integration:accountId:)`: `GET /api/v2/llm-obs/v1/integrations/{integration}/{accountId}/models`

### `DatadogContracts13.V2.LlmObs.V1.Projects`

- `list(_:)`: `GET /api/v2/llm-obs/v1/projects`
- `create(_:)`: `POST /api/v2/llm-obs/v1/projects`
- `update(projectId:_:)`: `PATCH /api/v2/llm-obs/v1/projects/{projectId}`

### `DatadogContracts13.V2.LlmObs.V1.Projects.Delete`

- `callAsFunction(_:)`: `POST /api/v2/llm-obs/v1/projects/delete`

### `DatadogContracts13.V2.LlmObs.V1.Prompts`

- `list(_:)`: `GET /api/v2/llm-obs/v1/prompts`
- `create(_:)`: `POST /api/v2/llm-obs/v1/prompts`
- `get(promptId:_:)`: `GET /api/v2/llm-obs/v1/prompts/{promptId}`
- `update(promptId:_:)`: `PATCH /api/v2/llm-obs/v1/prompts/{promptId}`
- `delete(promptId:)`: `DELETE /api/v2/llm-obs/v1/prompts/{promptId}`

### `DatadogContracts13.V2.LlmObs.V1.Prompts.Versions`

- `list(promptId:)`: `GET /api/v2/llm-obs/v1/prompts/{promptId}/versions`
- `create(promptId:_:)`: `POST /api/v2/llm-obs/v1/prompts/{promptId}/versions`
- `get(promptId:version:)`: `GET /api/v2/llm-obs/v1/prompts/{promptId}/versions/{version}`
- `update(promptId:version:_:)`: `PATCH /api/v2/llm-obs/v1/prompts/{promptId}/versions/{version}`

### `DatadogContracts13.V2.LlmObs.V1.Spans.Events`

- `list(_:)`: `GET /api/v2/llm-obs/v1/spans/events`

### `DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search`

- `callAsFunction(_:)`: `POST /api/v2/llm-obs/v1/spans/events/search`

### `DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryClusteredPoints`

- `list(_:)`: `GET /api/v2/llm-obs/v1/topic-discovery-clustered-points`

### `DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs`

- `list()`: `GET /api/v2/llm-obs/v1/topic-discovery-configs`
- `replace(_:)`: `PUT /api/v2/llm-obs/v1/topic-discovery-configs`
- `delete(configId:)`: `DELETE /api/v2/llm-obs/v1/topic-discovery-configs/{configId}`

### `DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Latest`

- `get()`: `GET /api/v2/llm-obs/v1/topic-discovery-configs/latest`

### `DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns`

- `list(_:)`: `GET /api/v2/llm-obs/v1/topic-discovery-runs`
- `create(_:)`: `POST /api/v2/llm-obs/v1/topic-discovery-runs`

### `DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status`

- `get(_:)`: `GET /api/v2/llm-obs/v1/topic-discovery-runs/status`

### `DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTemplates`

- `list()`: `GET /api/v2/llm-obs/v1/topic-discovery-templates`

### `DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics`

- `list(_:)`: `GET /api/v2/llm-obs/v1/topic-discovery-topics`

### `DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.WithClusterPoints`

- `list(_:)`: `GET /api/v2/llm-obs/v1/topic-discovery-topics/with-cluster-points`

### `DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload`

- `callAsFunction(projectId:datasetId:_:_:)`: `POST /api/v2/llm-obs/v2/{projectId}/datasets/{datasetId}/records/upload`

### `DatadogContracts13.V2.LlmObs.V2.Experiments.Events`

- `list(experimentId:)`: `GET /api/v2/llm-obs/v2/experiments/{experimentId}/events`

### `DatadogContracts13.V2.LlmObs.V3.Experiments.Events`

- `list(experimentId:_:)`: `GET /api/v2/llm-obs/v3/experiments/{experimentId}/events`

### `DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration`

- `replace(_:)`: `PUT /api/v2/login/org_configs/max_session_duration`

### `DatadogContracts14.V2.Logs`

- `create(_:_:_:)`: `POST //http-intake.logs.{site}/api/v2/logs`
- `createLogplex(_:_:_:)`: `POST //http-intake.logs.{site}/api/v2/logs`
- `createText(_:_:_:)`: `POST //http-intake.logs.{site}/api/v2/logs`

### `DatadogContracts14.V2.Logs.Analytics.Aggregate`

- `callAsFunction(_:)`: `POST /api/v2/logs/analytics/aggregate`

### `DatadogContracts14.V2.Logs.ArchiveSearches`

- `list()`: `GET /api/v2/logs/archive_searches`
- `create(_:)`: `POST /api/v2/logs/archive_searches`
- `get(archiveSearchId:)`: `GET /api/v2/logs/archive_searches/{archiveSearchId}`
- `update(archiveSearchId:_:)`: `PATCH /api/v2/logs/archive_searches/{archiveSearchId}`
- `cancel(archiveSearchId:)`: `POST /api/v2/logs/archive_searches/{archiveSearchId}/cancel`

### `DatadogContracts14.V2.Logs.Config.ArchiveOrder`

- `get()`: `GET /api/v2/logs/config/archive-order`
- `replace(_:)`: `PUT /api/v2/logs/config/archive-order`

### `DatadogContracts14.V2.Logs.Config.Archives`

- `list()`: `GET /api/v2/logs/config/archives`
- `create(_:)`: `POST /api/v2/logs/config/archives`
- `get(archiveId:)`: `GET /api/v2/logs/config/archives/{archiveId}`
- `replace(archiveId:_:)`: `PUT /api/v2/logs/config/archives/{archiveId}`
- `delete(archiveId:)`: `DELETE /api/v2/logs/config/archives/{archiveId}`

### `DatadogContracts14.V2.Logs.Config.Archives.Readers`

- `list(archiveId:)`: `GET /api/v2/logs/config/archives/{archiveId}/readers`
- `create(archiveId:_:)`: `POST /api/v2/logs/config/archives/{archiveId}/readers`
- `delete(archiveId:_:)`: `DELETE /api/v2/logs/config/archives/{archiveId}/readers`

### `DatadogContracts14.V2.Logs.Config.CustomDestinations`

- `list()`: `GET /api/v2/logs/config/custom-destinations`
- `create(_:)`: `POST /api/v2/logs/config/custom-destinations`
- `get(customDestinationId:)`: `GET /api/v2/logs/config/custom-destinations/{customDestinationId}`
- `update(customDestinationId:_:)`: `PATCH /api/v2/logs/config/custom-destinations/{customDestinationId}`
- `delete(customDestinationId:)`: `DELETE /api/v2/logs/config/custom-destinations/{customDestinationId}`

### `DatadogContracts14.V2.Logs.Config.Metrics`

- `list()`: `GET /api/v2/logs/config/metrics`
- `create(_:)`: `POST /api/v2/logs/config/metrics`
- `get(metricId:)`: `GET /api/v2/logs/config/metrics/{metricId}`
- `update(metricId:_:)`: `PATCH /api/v2/logs/config/metrics/{metricId}`
- `delete(metricId:)`: `DELETE /api/v2/logs/config/metrics/{metricId}`

### `DatadogContracts14.V2.Logs.Config.RestrictionQueries`

- `list(_:)`: `GET /api/v2/logs/config/restriction_queries`
- `create(_:)`: `POST /api/v2/logs/config/restriction_queries`
- `get(restrictionQueryId:)`: `GET /api/v2/logs/config/restriction_queries/{restrictionQueryId}`
- `replace(restrictionQueryId:_:)`: `PUT /api/v2/logs/config/restriction_queries/{restrictionQueryId}`
- `update(restrictionQueryId:_:)`: `PATCH /api/v2/logs/config/restriction_queries/{restrictionQueryId}`
- `delete(restrictionQueryId:)`: `DELETE /api/v2/logs/config/restriction_queries/{restrictionQueryId}`

### `DatadogContracts14.V2.Logs.Config.RestrictionQueries.Role`

- `get(roleId:)`: `GET /api/v2/logs/config/restriction_queries/role/{roleId}`

### `DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles`

- `list(restrictionQueryId:_:)`: `GET /api/v2/logs/config/restriction_queries/{restrictionQueryId}/roles`
- `create(restrictionQueryId:_:)`: `POST /api/v2/logs/config/restriction_queries/{restrictionQueryId}/roles`
- `delete(restrictionQueryId:_:)`: `DELETE /api/v2/logs/config/restriction_queries/{restrictionQueryId}/roles`

### `DatadogContracts14.V2.Logs.Config.RestrictionQueries.User`

- `get(userId:)`: `GET /api/v2/logs/config/restriction_queries/user/{userId}`

### `DatadogContracts14.V2.Logs.Events`

- `list(_:)`: `GET /api/v2/logs/events`

### `DatadogContracts14.V2.Logs.Events.Search`

- `callAsFunction(_:)`: `POST /api/v2/logs/events/search`

### `DatadogContracts14.V2.MaintenanceWindows`

- `list()`: `GET /api/v2/maintenance_windows`
- `create(_:)`: `POST /api/v2/maintenance_windows`
- `update(maintenanceWindowId:_:)`: `PUT /api/v2/maintenance_windows/{maintenanceWindowId}`
- `delete(maintenanceWindowId:)`: `DELETE /api/v2/maintenance_windows/{maintenanceWindowId}`

### `DatadogContracts14.V2.Metrics`

- `list(_:)`: `GET /api/v2/metrics`

### `DatadogContracts14.V2.Metrics.ActiveConfigurations`

- `list(metricName:_:)`: `GET /api/v2/metrics/{metricName}/active-configurations`

### `DatadogContracts14.V2.Metrics.AgentFilteringEntries`

- `list(_:)`: `GET /api/v2/metrics/agent-filtering-entries`

### `DatadogContracts14.V2.Metrics.AgentFilteringRules`

- `list(_:)`: `GET /api/v2/metrics/agent-filtering-rules`
- `create(_:)`: `POST /api/v2/metrics/agent-filtering-rules`
- `get(id:_:)`: `GET /api/v2/metrics/agent-filtering-rules/{id}`
- `replace(id:_:)`: `PUT /api/v2/metrics/agent-filtering-rules/{id}`
- `update(id:_:)`: `PATCH /api/v2/metrics/agent-filtering-rules/{id}`
- `delete(id:)`: `DELETE /api/v2/metrics/agent-filtering-rules/{id}`

### `DatadogContracts14.V2.Metrics.AllTags`

- `list(metricName:_:)`: `GET /api/v2/metrics/{metricName}/all-tags`

### `DatadogContracts14.V2.Metrics.Assets`

- `list(metricName:)`: `GET /api/v2/metrics/{metricName}/assets`

### `DatadogContracts14.V2.Metrics.DerivedMetrics`

- `create(_:)`: `POST /api/v2/metrics/derived-metrics`
- `get(metricName:)`: `GET /api/v2/metrics/derived-metrics/{metricName}`
- `replace(metricName:_:)`: `PUT /api/v2/metrics/derived-metrics/{metricName}`
- `delete(metricName:)`: `DELETE /api/v2/metrics/derived-metrics/{metricName}`

### `DatadogContracts14.V2.Metrics.Estimate`

- `get(metricName:_:)`: `GET /api/v2/metrics/{metricName}/estimate`

### `DatadogContracts14.V2.Metrics.FilteringRules`

- `list(_:)`: `GET /api/v2/metrics/filtering-rules`

### `DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations`

- `create(_:)`: `POST /api/v2/metrics/historical-metrics-configurations`
- `get(metricName:)`: `GET /api/v2/metrics/historical-metrics-configurations/{metricName}`
- `delete(metricName:)`: `DELETE /api/v2/metrics/historical-metrics-configurations/{metricName}`

### `DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions`

- `list(_:)`: `GET /api/v2/metrics/list-tag-indexing-rule-exemptions`

### `DatadogContracts14.V2.Metrics.Metadata`

- `list(_:)`: `GET /api/v2/metrics/metadata`

### `DatadogContracts14.V2.Metrics.ServerFilteringEntries`

- `list(_:)`: `GET /api/v2/metrics/server-filtering-entries`

### `DatadogContracts14.V2.Metrics.ServerFilteringRules`

- `list(_:)`: `GET /api/v2/metrics/server-filtering-rules`
- `create(_:)`: `POST /api/v2/metrics/server-filtering-rules`
- `get(id:_:)`: `GET /api/v2/metrics/server-filtering-rules/{id}`
- `replace(id:_:)`: `PUT /api/v2/metrics/server-filtering-rules/{id}`
- `update(id:_:)`: `PATCH /api/v2/metrics/server-filtering-rules/{id}`
- `delete(id:)`: `DELETE /api/v2/metrics/server-filtering-rules/{id}`

### `DatadogContracts14.V2.Metrics.TagAggregationEstimates`

- `list(_:)`: `GET /api/v2/metrics/tag-aggregation-estimates`

### `DatadogContracts14.V2.Metrics.TagAggregationRules`

- `list()`: `GET /api/v2/metrics/tag-aggregation-rules`
- `create(_:)`: `POST /api/v2/metrics/tag-aggregation-rules`
- `get(id:_:)`: `GET /api/v2/metrics/tag-aggregation-rules/{id}`
- `update(id:_:)`: `PATCH /api/v2/metrics/tag-aggregation-rules/{id}`
- `delete(id:)`: `DELETE /api/v2/metrics/tag-aggregation-rules/{id}`

### `DatadogContracts14.V2.Metrics.TagCardinalities`

- `list(metricName:)`: `GET /api/v2/metrics/{metricName}/tag-cardinalities`

### `DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions`

- `get(metricName:)`: `GET /api/v2/metrics/{metricName}/tag-indexing-rule-exemptions`
- `create(metricName:_:)`: `POST /api/v2/metrics/{metricName}/tag-indexing-rule-exemptions`
- `replace(metricName:_:)`: `PUT /api/v2/metrics/{metricName}/tag-indexing-rule-exemptions`
- `delete(metricName:)`: `DELETE /api/v2/metrics/{metricName}/tag-indexing-rule-exemptions`

### `DatadogContracts14.V2.Metrics.TagIndexingRules`

- `list(_:)`: `GET /api/v2/metrics/tag-indexing-rules`
- `create(_:)`: `POST /api/v2/metrics/tag-indexing-rules`
- `get(id:)`: `GET /api/v2/metrics/tag-indexing-rules/{id}`
- `update(id:_:)`: `PUT /api/v2/metrics/tag-indexing-rules/{id}`
- `delete(id:)`: `DELETE /api/v2/metrics/tag-indexing-rules/{id}`
- `list(metricName:)`: `GET /api/v2/metrics/{metricName}/tag-indexing-rules`

### `DatadogContracts14.V2.Metrics.TagIndexingRules.Order`

- `create(_:)`: `POST /api/v2/metrics/tag-indexing-rules/order`

### `DatadogContracts14.V2.Metrics.Tags`

- `list(metricName:)`: `GET /api/v2/metrics/{metricName}/tags`
- `create(metricName:_:)`: `POST /api/v2/metrics/{metricName}/tags`
- `update(metricName:_:)`: `PATCH /api/v2/metrics/{metricName}/tags`
- `delete(metricName:)`: `DELETE /api/v2/metrics/{metricName}/tags`

### `DatadogContracts14.V2.Metrics.Volumes`

- `list(metricName:_:)`: `GET /api/v2/metrics/{metricName}/volumes`

### `DatadogContracts15.V2.ModelGroups`

- `list()`: `GET /api/v2/model-groups`
- `create(_:)`: `POST /api/v2/model-groups`
- `get(id:)`: `GET /api/v2/model-groups/{id}`
- `update(id:_:)`: `PATCH /api/v2/model-groups/{id}`
- `delete(id:)`: `DELETE /api/v2/model-groups/{id}`

### `DatadogContracts15.V2.ModelLabApi.Artifacts.Content`

- `get(_:)`: `GET /api/v2/model-lab-api/artifacts/content`

### `DatadogContracts15.V2.ModelLabApi.FacetKeys`

- `list(_:)`: `GET /api/v2/model-lab-api/facet-keys`

### `DatadogContracts15.V2.ModelLabApi.FacetValues`

- `list(_:)`: `GET /api/v2/model-lab-api/facet-values`

### `DatadogContracts15.V2.ModelLabApi.ProjectFacetKeys`

- `list()`: `GET /api/v2/model-lab-api/project-facet-keys`

### `DatadogContracts15.V2.ModelLabApi.ProjectFacetValues`

- `list(_:)`: `GET /api/v2/model-lab-api/project-facet-values`

### `DatadogContracts15.V2.ModelLabApi.Projects`

- `list(_:)`: `GET /api/v2/model-lab-api/projects`
- `get(projectId:)`: `GET /api/v2/model-lab-api/projects/{projectId}`

### `DatadogContracts15.V2.ModelLabApi.Projects.Artifacts`

- `list(projectId:)`: `GET /api/v2/model-lab-api/projects/{projectId}/artifacts`

### `DatadogContracts15.V2.ModelLabApi.Projects.Owners`

- `update(projectId:userId:)`: `POST /api/v2/model-lab-api/projects/{projectId}/owners/{userId}`
- `delete(projectId:userId:)`: `DELETE /api/v2/model-lab-api/projects/{projectId}/owners/{userId}`

### `DatadogContracts15.V2.ModelLabApi.Projects.Star`

- `callAsFunction(projectId:)`: `POST /api/v2/model-lab-api/projects/{projectId}/star`
- `delete(projectId:)`: `DELETE /api/v2/model-lab-api/projects/{projectId}/star`

### `DatadogContracts15.V2.ModelLabApi.Runs`

- `list(_:)`: `GET /api/v2/model-lab-api/runs`
- `get(runId:)`: `GET /api/v2/model-lab-api/runs/{runId}`
- `update(runId:_:)`: `PATCH /api/v2/model-lab-api/runs/{runId}`
- `delete(runId:)`: `DELETE /api/v2/model-lab-api/runs/{runId}`

### `DatadogContracts15.V2.ModelLabApi.Runs.Artifacts`

- `list(runId:_:)`: `GET /api/v2/model-lab-api/runs/{runId}/artifacts`

### `DatadogContracts15.V2.ModelLabApi.Runs.Pin`

- `callAsFunction(runId:)`: `POST /api/v2/model-lab-api/runs/{runId}/pin`
- `delete(runId:)`: `DELETE /api/v2/model-lab-api/runs/{runId}/pin`

### `DatadogContracts15.V2.Models`

- `list()`: `GET /api/v2/models`

### `DatadogContracts15.V2.Monitor.DowntimeMatches`

- `list(monitorId:_:)`: `GET /api/v2/monitor/{monitorId}/downtime_matches`

### `DatadogContracts15.V2.Monitor.NotificationRule`

- `list(_:)`: `GET /api/v2/monitor/notification_rule`
- `create(_:)`: `POST /api/v2/monitor/notification_rule`
- `get(ruleId:_:)`: `GET /api/v2/monitor/notification_rule/{ruleId}`
- `update(ruleId:_:)`: `PATCH /api/v2/monitor/notification_rule/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/monitor/notification_rule/{ruleId}`

### `DatadogContracts15.V2.Monitor.Policy`

- `list()`: `GET /api/v2/monitor/policy`
- `create(_:)`: `POST /api/v2/monitor/policy`
- `get(policyId:)`: `GET /api/v2/monitor/policy/{policyId}`
- `update(policyId:_:)`: `PATCH /api/v2/monitor/policy/{policyId}`
- `delete(policyId:)`: `DELETE /api/v2/monitor/policy/{policyId}`

### `DatadogContracts15.V2.Monitor.Template`

- `list()`: `GET /api/v2/monitor/template`
- `create(_:)`: `POST /api/v2/monitor/template`
- `get(templateId:_:)`: `GET /api/v2/monitor/template/{templateId}`
- `replace(templateId:_:)`: `PUT /api/v2/monitor/template/{templateId}`
- `delete(templateId:)`: `DELETE /api/v2/monitor/template/{templateId}`
- `validateTemplateId(templateId:_:)`: `POST /api/v2/monitor/template/{templateId}/validate`

### `DatadogContracts15.V2.Monitor.Template.Validate`

- `callAsFunction(_:)`: `POST /api/v2/monitor/template/validate`

### `DatadogContracts15.V2.Ndm.Devices`

- `list(_:)`: `GET /api/v2/ndm/devices`
- `get(deviceId:)`: `GET /api/v2/ndm/devices/{deviceId}`

### `DatadogContracts15.V2.Ndm.Interfaces`

- `list(_:)`: `GET /api/v2/ndm/interfaces`

### `DatadogContracts15.V2.Ndm.Tags.Devices`

- `get(deviceId:)`: `GET /api/v2/ndm/tags/devices/{deviceId}`
- `update(deviceId:_:)`: `PATCH /api/v2/ndm/tags/devices/{deviceId}`

### `DatadogContracts15.V2.Ndm.Tags.Interfaces`

- `get(interfaceId:)`: `GET /api/v2/ndm/tags/interfaces/{interfaceId}`
- `update(interfaceId:_:)`: `PATCH /api/v2/ndm/tags/interfaces/{interfaceId}`

### `DatadogContracts15.V2.Network.Connections.Aggregate`

- `list(_:)`: `GET /api/v2/network/connections/aggregate`

### `DatadogContracts15.V2.Network.Dns.Aggregate`

- `list(_:)`: `GET /api/v2/network/dns/aggregate`

### `DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction`

- `get(clientUuid:)`: `GET /api/v2/oauth2/clients/{clientUuid}/scopes_restriction`
- `create(clientUuid:_:)`: `POST /api/v2/oauth2/clients/{clientUuid}/scopes_restriction`
- `delete(clientUuid:)`: `DELETE /api/v2/oauth2/clients/{clientUuid}/scopes_restriction`

### `DatadogContracts15.V2.Oauth2.Register`

- `callAsFunction(_:)`: `POST /api/v2/oauth2/register`

### `DatadogContracts15.V2.Oauth2.WellKnown.OpenidConfiguration`

- `get()`: `GET //app.{site}/api/v2/oauth2/.well-known/openid-configuration`

### `DatadogContracts15.V2.Oauth2.WellKnown.Sites`

- `get()`: `GET /api/v2/oauth2/.well-known/sites`

### `DatadogContracts15.V2.ObsPipelines.Pipelines`

- `list(_:)`: `GET /api/v2/obs-pipelines/pipelines`
- `create(_:)`: `POST /api/v2/obs-pipelines/pipelines`
- `get(pipelineId:)`: `GET /api/v2/obs-pipelines/pipelines/{pipelineId}`
- `replace(pipelineId:_:)`: `PUT /api/v2/obs-pipelines/pipelines/{pipelineId}`
- `delete(pipelineId:)`: `DELETE /api/v2/obs-pipelines/pipelines/{pipelineId}`

### `DatadogContracts15.V2.ObsPipelines.Pipelines.Validate`

- `callAsFunction(_:)`: `POST /api/v2/obs-pipelines/pipelines/validate`

### `DatadogContracts15.V2.OnCall.EscalationPolicies`

- `list(_:)`: `GET /api/v2/on-call/escalation-policies`
- `create(_:_:)`: `POST /api/v2/on-call/escalation-policies`
- `get(policyId:_:)`: `GET /api/v2/on-call/escalation-policies/{policyId}`
- `replace(policyId:_:_:)`: `PUT /api/v2/on-call/escalation-policies/{policyId}`
- `delete(policyId:)`: `DELETE /api/v2/on-call/escalation-policies/{policyId}`

### `DatadogContracts15.V2.OnCall.Pages`

- `list(_:)`: `GET /api/v2/on-call/pages`
- `create(_:)`: `POST /api/v2/on-call/pages`
- `get(pageId:)`: `GET /api/v2/on-call/pages/{pageId}`
- `acknowledge(pageId:)`: `POST /api/v2/on-call/pages/{pageId}/acknowledge`
- `comments(pageId:_:)`: `POST /api/v2/on-call/pages/{pageId}/comments`
- `escalate(pageId:)`: `POST /api/v2/on-call/pages/{pageId}/escalate`
- `reroute(pageId:_:)`: `POST /api/v2/on-call/pages/{pageId}/reroute`
- `resolve(pageId:)`: `POST /api/v2/on-call/pages/{pageId}/resolve`

### `DatadogContracts15.V2.OnCall.Schedules`

- `list(_:)`: `GET /api/v2/on-call/schedules`
- `create(_:_:)`: `POST /api/v2/on-call/schedules`
- `get(scheduleId:_:)`: `GET /api/v2/on-call/schedules/{scheduleId}`
- `replace(scheduleId:_:_:)`: `PUT /api/v2/on-call/schedules/{scheduleId}`
- `delete(scheduleId:)`: `DELETE /api/v2/on-call/schedules/{scheduleId}`

### `DatadogContracts15.V2.OnCall.Schedules.OnCall`

- `get(scheduleId:_:)`: `GET /api/v2/on-call/schedules/{scheduleId}/on-call`

### `DatadogContracts15.V2.OnCall.Schedules.Overrides`

- `list(scheduleId:_:)`: `GET /api/v2/on-call/schedules/{scheduleId}/overrides`
- `create(scheduleId:_:_:)`: `POST /api/v2/on-call/schedules/{scheduleId}/overrides`
- `delete(scheduleId:overrideId:)`: `DELETE /api/v2/on-call/schedules/{scheduleId}/overrides/{overrideId}`

### `DatadogContracts15.V2.OnCall.Schedules.Responders`

- `get(scheduleId:_:)`: `GET /api/v2/on-call/schedules/{scheduleId}/responders`

### `DatadogContracts15.V2.OnCall.Teams`

- `list()`: `GET /api/v2/on-call/teams`
- `get(teamId:)`: `GET /api/v2/on-call/teams/{teamId}`

### `DatadogContracts15.V2.OnCall.Teams.OnCall`

- `get(teamId:_:)`: `GET /api/v2/on-call/teams/{teamId}/on-call`

### `DatadogContracts15.V2.OnCall.Teams.RoutingRules`

- `get(teamId:_:)`: `GET /api/v2/on-call/teams/{teamId}/routing-rules`
- `update(teamId:_:_:)`: `PUT /api/v2/on-call/teams/{teamId}/routing-rules`

### `DatadogContracts15.V2.OnCall.Users.NotificationChannels`

- `list(userId:)`: `GET /api/v2/on-call/users/{userId}/notification-channels`
- `create(userId:_:)`: `POST /api/v2/on-call/users/{userId}/notification-channels`
- `get(userId:channelId:)`: `GET /api/v2/on-call/users/{userId}/notification-channels/{channelId}`
- `delete(userId:channelId:)`: `DELETE /api/v2/on-call/users/{userId}/notification-channels/{channelId}`

### `DatadogContracts15.V2.OnCall.Users.NotificationRules`

- `list(userId:_:)`: `GET /api/v2/on-call/users/{userId}/notification-rules`
- `create(userId:_:)`: `POST /api/v2/on-call/users/{userId}/notification-rules`
- `get(userId:ruleId:_:)`: `GET /api/v2/on-call/users/{userId}/notification-rules/{ruleId}`
- `update(userId:ruleId:_:_:)`: `PUT /api/v2/on-call/users/{userId}/notification-rules/{ruleId}`
- `delete(userId:ruleId:)`: `DELETE /api/v2/on-call/users/{userId}/notification-rules/{ruleId}`

### `DatadogContracts16.V2.Org`

- `list(_:)`: `GET /api/v2/org`

### `DatadogContracts16.V2.Org.Disable`

- `callAsFunction(_:)`: `POST /api/v2/org/disable`

### `DatadogContracts16.V2.Org.SamlConfigurations`

- `update(_:)`: `PATCH /api/v2/org/saml_configurations`

### `DatadogContracts16.V2.OrgAuthorizedClients`

- `list(_:)`: `GET /api/v2/org_authorized_clients`
- `get(orgAuthorizedClientId:_:)`: `GET /api/v2/org_authorized_clients/{orgAuthorizedClientId}`
- `update(orgAuthorizedClientId:_:)`: `PATCH /api/v2/org_authorized_clients/{orgAuthorizedClientId}`
- `delete(orgAuthorizedClientId:)`: `DELETE /api/v2/org_authorized_clients/{orgAuthorizedClientId}`

### `DatadogContracts16.V2.OrgAuthorizedClients.User`

- `delete(orgAuthorizedClientId:userId:)`: `DELETE /api/v2/org_authorized_clients/{orgAuthorizedClientId}/user/{userId}`

### `DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients`

- `list(orgAuthorizedClientId:_:)`: `GET /api/v2/org_authorized_clients/{orgAuthorizedClientId}/user_authorized_clients`
- `delete(orgAuthorizedClientId:userAuthorizedClientId:)`: `DELETE /api/v2/org_authorized_clients/{orgAuthorizedClientId}/user_authorized_clients/{userAuthorizedClientId}`

### `DatadogContracts16.V2.OrgConfigs`

- `list()`: `GET /api/v2/org_configs`
- `get(orgConfigName:)`: `GET /api/v2/org_configs/{orgConfigName}`
- `update(orgConfigName:_:)`: `PATCH /api/v2/org_configs/{orgConfigName}`

### `DatadogContracts16.V2.OrgConnections`

- `list(_:)`: `GET /api/v2/org_connections`
- `create(_:)`: `POST /api/v2/org_connections`
- `update(connectionId:_:)`: `PATCH /api/v2/org_connections/{connectionId}`
- `delete(connectionId:)`: `DELETE /api/v2/org_connections/{connectionId}`

### `DatadogContracts16.V2.OrgGroupMemberships`

- `list(_:)`: `GET /api/v2/org_group_memberships`
- `create(_:)`: `POST /api/v2/org_group_memberships`
- `get(orgGroupMembershipId:)`: `GET /api/v2/org_group_memberships/{orgGroupMembershipId}`
- `update(orgGroupMembershipId:_:)`: `PATCH /api/v2/org_group_memberships/{orgGroupMembershipId}`
- `delete(orgGroupMembershipId:_:)`: `DELETE /api/v2/org_group_memberships/{orgGroupMembershipId}`

### `DatadogContracts16.V2.OrgGroupMemberships.Bulk`

- `update(_:)`: `PATCH /api/v2/org_group_memberships/bulk`

### `DatadogContracts16.V2.OrgGroupMemberships.BulkDelete`

- `callAsFunction(_:_:)`: `POST /api/v2/org_group_memberships/bulk_delete`

### `DatadogContracts16.V2.OrgGroupPolicies`

- `list(_:)`: `GET /api/v2/org_group_policies`
- `create(_:)`: `POST /api/v2/org_group_policies`
- `get(orgGroupPolicyId:)`: `GET /api/v2/org_group_policies/{orgGroupPolicyId}`
- `update(orgGroupPolicyId:_:)`: `PATCH /api/v2/org_group_policies/{orgGroupPolicyId}`
- `delete(orgGroupPolicyId:)`: `DELETE /api/v2/org_group_policies/{orgGroupPolicyId}`

### `DatadogContracts16.V2.OrgGroupPolicyConfigs`

- `list()`: `GET /api/v2/org_group_policy_configs`

### `DatadogContracts16.V2.OrgGroupPolicyOverrides`

- `list(_:)`: `GET /api/v2/org_group_policy_overrides`
- `create(_:)`: `POST /api/v2/org_group_policy_overrides`
- `get(orgGroupPolicyOverrideId:)`: `GET /api/v2/org_group_policy_overrides/{orgGroupPolicyOverrideId}`
- `update(orgGroupPolicyOverrideId:_:)`: `PATCH /api/v2/org_group_policy_overrides/{orgGroupPolicyOverrideId}`
- `delete(orgGroupPolicyOverrideId:)`: `DELETE /api/v2/org_group_policy_overrides/{orgGroupPolicyOverrideId}`

### `DatadogContracts16.V2.OrgGroupPolicySuggestions`

- `list(_:)`: `GET /api/v2/org_group_policy_suggestions`

### `DatadogContracts16.V2.OrgGroups`

- `list(_:)`: `GET /api/v2/org_groups`
- `create(_:)`: `POST /api/v2/org_groups`
- `get(orgGroupId:)`: `GET /api/v2/org_groups/{orgGroupId}`
- `update(orgGroupId:_:)`: `PATCH /api/v2/org_groups/{orgGroupId}`
- `delete(orgGroupId:)`: `DELETE /api/v2/org_groups/{orgGroupId}`

### `DatadogContracts16.V2.Permissions`

- `list(_:)`: `GET /api/v2/permissions`

### `DatadogContracts16.V2.PersonalAccessTokens`

- `list(_:)`: `GET /api/v2/personal_access_tokens`
- `create(_:)`: `POST /api/v2/personal_access_tokens`
- `get(tokenId:_:)`: `GET /api/v2/personal_access_tokens/{tokenId}`
- `update(tokenId:_:)`: `PATCH /api/v2/personal_access_tokens/{tokenId}`
- `delete(tokenId:)`: `DELETE /api/v2/personal_access_tokens/{tokenId}`

### `DatadogContracts16.V2.Policies`

- `list(_:)`: `GET /api/v2/policies`
- `create(_:_:)`: `POST /api/v2/policies`
- `get(inbound:_:)`: `GET /api/v2/policies/{inbound}`
- `delete(inbound:_:)`: `DELETE /api/v2/policies/{inbound}`

### `DatadogContracts16.V2.PostureManagement.Findings`

- `list(_:)`: `GET /api/v2/posture_management/findings`
- `get(findingId:_:)`: `GET /api/v2/posture_management/findings/{findingId}`

### `DatadogContracts16.V2.Powerpacks`

- `list(_:)`: `GET /api/v2/powerpacks`
- `create(_:)`: `POST /api/v2/powerpacks`
- `get(powerpackId:)`: `GET /api/v2/powerpacks/{powerpackId}`
- `update(powerpackId:_:)`: `PATCH /api/v2/powerpacks/{powerpackId}`
- `delete(powerpackId:)`: `DELETE /api/v2/powerpacks/{powerpackId}`

### `DatadogContracts16.V2.Processes`

- `list(_:)`: `GET /api/v2/processes`

### `DatadogContracts16.V2.Prodlytics`

- `create(_:)`: `POST /api/v2/prodlytics`

### `DatadogContracts16.V2.ProductAnalytics.Accounts.FacetInfo`

- `create(_:)`: `POST /api/v2/product-analytics/accounts/facet_info`

### `DatadogContracts16.V2.ProductAnalytics.Accounts.Query`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/accounts/query`

### `DatadogContracts16.V2.ProductAnalytics.Analytics.List`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/analytics/list`

### `DatadogContracts16.V2.ProductAnalytics.Analytics.Scalar`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/analytics/scalar`

### `DatadogContracts16.V2.ProductAnalytics.Analytics.Timeseries`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/analytics/timeseries`

### `DatadogContracts16.V2.ProductAnalytics.Journey.Funnel`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/journey/funnel`

### `DatadogContracts16.V2.ProductAnalytics.Journey.List`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/journey/list`

### `DatadogContracts16.V2.ProductAnalytics.Journey.Scalar`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/journey/scalar`

### `DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/journey/timeseries`

### `DatadogContracts16.V2.ProductAnalytics.Mapping`

- `get(entity:)`: `GET /api/v2/product-analytics/{entity}/mapping`

### `DatadogContracts16.V2.ProductAnalytics.Mapping.Connection`

- `create(entity:_:)`: `POST /api/v2/product-analytics/{entity}/mapping/connection`
- `update(entity:_:)`: `PUT /api/v2/product-analytics/{entity}/mapping/connection`
- `delete(entity:id:)`: `DELETE /api/v2/product-analytics/{entity}/mapping/connection/{id}`

### `DatadogContracts16.V2.ProductAnalytics.Mapping.Connections`

- `list(entity:)`: `GET /api/v2/product-analytics/{entity}/mapping/connections`

### `DatadogContracts16.V2.ProductAnalytics.Retention.Grid`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/retention/grid`

### `DatadogContracts16.V2.ProductAnalytics.Retention.List`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/retention/list`

### `DatadogContracts16.V2.ProductAnalytics.Retention.Scalar`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/retention/scalar`

### `DatadogContracts16.V2.ProductAnalytics.Retention.Timeseries`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/retention/timeseries`

### `DatadogContracts16.V2.ProductAnalytics.Sankey`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/sankey`

### `DatadogContracts16.V2.ProductAnalytics.Users`

- `delete(userId:)`: `DELETE /api/v2/product-analytics/users/{userId}`

### `DatadogContracts16.V2.ProductAnalytics.Users.EventFilteredQuery`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/users/event_filtered_query`

### `DatadogContracts16.V2.ProductAnalytics.Users.FacetInfo`

- `create(_:)`: `POST /api/v2/product-analytics/users/facet_info`

### `DatadogContracts16.V2.ProductAnalytics.Users.Query`

- `callAsFunction(_:)`: `POST /api/v2/product-analytics/users/query`

### `DatadogContracts16.V2.ProductCatalog.Skus`

- `list(_:)`: `GET /api/v2/product-catalog/skus`

### `DatadogContracts16.V2.ProviderModels`

- `list(_:)`: `GET /api/v2/provider-models`

### `DatadogContracts16.V2.Providers`

- `list()`: `GET /api/v2/providers`
- `create(_:)`: `POST /api/v2/providers`
- `get(id:)`: `GET /api/v2/providers/{id}`
- `update(id:_:)`: `PATCH /api/v2/providers/{id}`
- `delete(id:_:)`: `DELETE /api/v2/providers/{id}`

### `DatadogContracts16.V2.Providers.Deletion`

- `get(id:)`: `GET /api/v2/providers/{id}/deletion`
- `delete(id:_:)`: `DELETE /api/v2/providers/{id}/deletion`

### `DatadogContracts16.V2.Providers.ModelPricing`

- `get(id:_:)`: `GET /api/v2/providers/{id}/model-pricing`
- `replace(id:_:_:)`: `PUT /api/v2/providers/{id}/model-pricing`
- `delete(id:_:)`: `DELETE /api/v2/providers/{id}/model-pricing`

### `DatadogContracts16.V2.Providers.ModelValue`

- `update(id:_:_:)`: `PATCH /api/v2/providers/{id}/model`
- `delete(id:_:)`: `DELETE /api/v2/providers/{id}/model`

### `DatadogContracts16.V2.Providers.Models`

- `list(id:)`: `GET /api/v2/providers/{id}/models`
- `create(id:_:)`: `POST /api/v2/providers/{id}/models`
- `update(id:canonical:_:)`: `PATCH /api/v2/providers/{id}/models/{canonical}`
- `delete(id:canonical:)`: `DELETE /api/v2/providers/{id}/models/{canonical}`

### `DatadogContracts16.V2.Providers.Models.Bulk`

- `create(id:_:)`: `POST /api/v2/providers/{id}/models/bulk`

### `DatadogContracts16.V2.Providers.Models.Pricing`

- `get(id:canonical:)`: `GET /api/v2/providers/{id}/models/{canonical}/pricing`
- `replace(id:canonical:_:)`: `PUT /api/v2/providers/{id}/models/{canonical}/pricing`
- `delete(id:canonical:)`: `DELETE /api/v2/providers/{id}/models/{canonical}/pricing`

### `DatadogContracts17.V2.PrunedTrace`

- `get(traceId:_:)`: `GET /api/v2/pruned_trace/{traceId}`

### `DatadogContracts17.V2.Query.Scalar`

- `callAsFunction(_:)`: `POST /api/v2/query/scalar`

### `DatadogContracts17.V2.Query.Timeseries`

- `callAsFunction(_:)`: `POST /api/v2/query/timeseries`

### `DatadogContracts17.V2.RateLimits`

- `list()`: `GET /api/v2/rate-limits`
- `create(_:)`: `POST /api/v2/rate-limits`
- `get(id:)`: `GET /api/v2/rate-limits/{id}`
- `update(id:_:)`: `PATCH /api/v2/rate-limits/{id}`
- `delete(id:)`: `DELETE /api/v2/rate-limits/{id}`

### `DatadogContracts17.V2.RateLimits.Instances`

- `list(id:_:)`: `GET /api/v2/rate-limits/{id}/instances`

### `DatadogContracts17.V2.RateLimits.Instances.Summary`

- `list()`: `GET /api/v2/rate-limits/instances/summary`
- `get(id:_:)`: `GET /api/v2/rate-limits/{id}/instances/summary`

### `DatadogContracts17.V2.RateLimits.Usage`

- `list()`: `GET /api/v2/rate-limits/usage`

### `DatadogContracts17.V2.ReferenceTables.Queries.BatchRows`

- `create(_:)`: `POST /api/v2/reference-tables/queries/batch-rows`

### `DatadogContracts17.V2.ReferenceTables.Tables`

- `list(_:)`: `GET /api/v2/reference-tables/tables`
- `create(_:)`: `POST /api/v2/reference-tables/tables`
- `get(id:)`: `GET /api/v2/reference-tables/tables/{id}`
- `update(id:_:)`: `PATCH /api/v2/reference-tables/tables/{id}`
- `delete(id:)`: `DELETE /api/v2/reference-tables/tables/{id}`

### `DatadogContracts17.V2.ReferenceTables.Tables.Rows`

- `get(id:_:)`: `GET /api/v2/reference-tables/tables/{id}/rows`
- `create(id:_:)`: `POST /api/v2/reference-tables/tables/{id}/rows`
- `delete(id:_:)`: `DELETE /api/v2/reference-tables/tables/{id}/rows`

### `DatadogContracts17.V2.ReferenceTables.Tables.Rows.List`

- `callAsFunction(id:_:)`: `GET /api/v2/reference-tables/tables/{id}/rows/list`

### `DatadogContracts17.V2.ReferenceTables.Uploads`

- `create(_:)`: `POST /api/v2/reference-tables/uploads`

### `DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules`

- `list()`: `GET /api/v2/remote_config/products/asm/waf/custom_rules`
- `create(_:)`: `POST /api/v2/remote_config/products/asm/waf/custom_rules`
- `get(customRuleId:)`: `GET /api/v2/remote_config/products/asm/waf/custom_rules/{customRuleId}`
- `replace(customRuleId:_:)`: `PUT /api/v2/remote_config/products/asm/waf/custom_rules/{customRuleId}`
- `delete(customRuleId:)`: `DELETE /api/v2/remote_config/products/asm/waf/custom_rules/{customRuleId}`

### `DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters`

- `list()`: `GET /api/v2/remote_config/products/asm/waf/exclusion_filters`
- `create(_:)`: `POST /api/v2/remote_config/products/asm/waf/exclusion_filters`
- `get(exclusionFilterId:)`: `GET /api/v2/remote_config/products/asm/waf/exclusion_filters/{exclusionFilterId}`
- `replace(exclusionFilterId:_:)`: `PUT /api/v2/remote_config/products/asm/waf/exclusion_filters/{exclusionFilterId}`
- `delete(exclusionFilterId:)`: `DELETE /api/v2/remote_config/products/asm/waf/exclusion_filters/{exclusionFilterId}`

### `DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies`

- `list(_:)`: `GET /api/v2/remote_config/products/asm/waf/policies`
- `create(_:)`: `POST /api/v2/remote_config/products/asm/waf/policies`
- `get(policyId:)`: `GET /api/v2/remote_config/products/asm/waf/policies/{policyId}`
- `replace(policyId:_:)`: `PUT /api/v2/remote_config/products/asm/waf/policies/{policyId}`
- `delete(policyId:)`: `DELETE /api/v2/remote_config/products/asm/waf/policies/{policyId}`

### `DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules`

- `list(_:)`: `GET /api/v2/remote_config/products/cws/agent_rules`
- `create(_:)`: `POST /api/v2/remote_config/products/cws/agent_rules`
- `get(agentRuleId:_:)`: `GET /api/v2/remote_config/products/cws/agent_rules/{agentRuleId}`
- `update(agentRuleId:_:_:)`: `PATCH /api/v2/remote_config/products/cws/agent_rules/{agentRuleId}`
- `delete(agentRuleId:_:)`: `DELETE /api/v2/remote_config/products/cws/agent_rules/{agentRuleId}`

### `DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy`

- `list()`: `GET /api/v2/remote_config/products/cws/policy`
- `create(_:)`: `POST /api/v2/remote_config/products/cws/policy`
- `get(policyId:)`: `GET /api/v2/remote_config/products/cws/policy/{policyId}`
- `update(policyId:_:)`: `PATCH /api/v2/remote_config/products/cws/policy/{policyId}`
- `delete(policyId:)`: `DELETE /api/v2/remote_config/products/cws/policy/{policyId}`

### `DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Download`

- `callAsFunction()`: `GET /api/v2/remote_config/products/cws/policy/download`

### `DatadogContracts17.V2.RemoteConfig.Products.Rum.Configs`

- `get(configId:)`: `GET /api/v2/remote_config/products/rum/configs/{configId}`
- `replace(configId:_:)`: `PUT /api/v2/remote_config/products/rum/configs/{configId}`

### `DatadogContracts17.V2.Replay.Heatmap.Snapshots`

- `list(_:)`: `GET /api/v2/replay/heatmap/snapshots`
- `create(_:)`: `POST /api/v2/replay/heatmap/snapshots`
- `update(snapshotId:_:)`: `PATCH /api/v2/replay/heatmap/snapshots/{snapshotId}`
- `delete(snapshotId:)`: `DELETE /api/v2/replay/heatmap/snapshots/{snapshotId}`

### `DatadogContracts17.V2.Reporting.Dataset.Schedules`

- `list(datasetId:)`: `GET /api/v2/reporting/dataset/{datasetId}/schedules`

### `DatadogContracts17.V2.Reporting.Print`

- `callAsFunction(_:)`: `POST /api/v2/reporting/print`

### `DatadogContracts17.V2.Reporting.Schedule`

- `create(_:)`: `POST /api/v2/reporting/schedule`
- `get(resourceType:resourceId:)`: `GET /api/v2/reporting/schedule/{resourceType}/{resourceId}`
- `get(scheduleUuid:)`: `GET /api/v2/reporting/schedule/{scheduleUuid}`
- `update(scheduleUuid:_:)`: `PATCH /api/v2/reporting/schedule/{scheduleUuid}`
- `delete(scheduleUuid:)`: `DELETE /api/v2/reporting/schedule/{scheduleUuid}`

### `DatadogContracts17.V2.Reporting.Schedule.List`

- `callAsFunction(_:)`: `GET /api/v2/reporting/schedule/list`

### `DatadogContracts17.V2.Reporting.Schedule.Toggle`

- `update(scheduleUuid:_:)`: `PATCH /api/v2/reporting/schedule/{scheduleUuid}/toggle`

### `DatadogContracts17.V2.RestrictionPolicy`

- `get(resourceId:)`: `GET /api/v2/restriction_policy/{resourceId}`
- `update(resourceId:_:_:)`: `POST /api/v2/restriction_policy/{resourceId}`
- `delete(resourceId:)`: `DELETE /api/v2/restriction_policy/{resourceId}`

### `DatadogContracts17.V2.Roles`

- `list(_:)`: `GET /api/v2/roles`
- `create(_:)`: `POST /api/v2/roles`
- `get(roleId:)`: `GET /api/v2/roles/{roleId}`
- `update(roleId:_:)`: `PATCH /api/v2/roles/{roleId}`
- `delete(roleId:)`: `DELETE /api/v2/roles/{roleId}`
- `clone(roleId:_:)`: `POST /api/v2/roles/{roleId}/clone`

### `DatadogContracts17.V2.Roles.Permissions`

- `list(roleId:)`: `GET /api/v2/roles/{roleId}/permissions`
- `create(roleId:_:)`: `POST /api/v2/roles/{roleId}/permissions`
- `delete(roleId:_:)`: `DELETE /api/v2/roles/{roleId}/permissions`

### `DatadogContracts17.V2.Roles.Templates`

- `list()`: `GET /api/v2/roles/templates`

### `DatadogContracts17.V2.Roles.Users`

- `list(roleId:_:)`: `GET /api/v2/roles/{roleId}/users`
- `create(roleId:_:)`: `POST /api/v2/roles/{roleId}/users`
- `delete(roleId:_:)`: `DELETE /api/v2/roles/{roleId}/users`

### `DatadogContracts17.V2.RoutingRules`

- `list()`: `GET /api/v2/routing-rules`
- `create(_:)`: `POST /api/v2/routing-rules`
- `update(_:_:)`: `PUT /api/v2/routing-rules`
- `delete(_:)`: `DELETE /api/v2/routing-rules`

### `DatadogContracts17.V2.RoutingRules.Deletion`

- `get(_:)`: `GET /api/v2/routing-rules/deletion`
- `delete(_:)`: `DELETE /api/v2/routing-rules/deletion`

### `DatadogContracts17.V2.RoutingRules.Get`

- `callAsFunction(_:)`: `GET /api/v2/routing-rules/get`

### `DatadogContracts18.V2.Rum.Analytics.Aggregate`

- `callAsFunction(_:)`: `POST /api/v2/rum/analytics/aggregate`

### `DatadogContracts18.V2.Rum.Applications`

- `list(_:)`: `GET /api/v2/rum/applications`
- `create(_:)`: `POST /api/v2/rum/applications`
- `get(id:)`: `GET /api/v2/rum/applications/{id}`
- `update(id:_:)`: `PATCH /api/v2/rum/applications/{id}`
- `delete(id:)`: `DELETE /api/v2/rum/applications/{id}`

### `DatadogContracts18.V2.Rum.Applications.GeoipProcessing`

- `get(id:)`: `GET /api/v2/rum/applications/{id}/geoip_processing`
- `update(id:_:)`: `PATCH /api/v2/rum/applications/{id}/geoip_processing`

### `DatadogContracts18.V2.Rum.Applications.Relationships.RetentionFilters`

- `update(id:_:)`: `PATCH /api/v2/rum/applications/{id}/relationships/retention_filters`

### `DatadogContracts18.V2.Rum.Applications.RetentionFilterSuggestions`

- `list(id:)`: `GET /api/v2/rum/applications/{id}/retention_filter_suggestions`

### `DatadogContracts18.V2.Rum.Applications.RetentionFilters`

- `list(id:)`: `GET /api/v2/rum/applications/{id}/retention_filters`
- `create(id:_:)`: `POST /api/v2/rum/applications/{id}/retention_filters`
- `get(id:rfId:)`: `GET /api/v2/rum/applications/{id}/retention_filters/{rfId}`
- `update(id:rfId:_:)`: `PATCH /api/v2/rum/applications/{id}/retention_filters/{rfId}`
- `delete(id:rfId:)`: `DELETE /api/v2/rum/applications/{id}/retention_filters/{rfId}`

### `DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion`

- `list(id:)`: `GET /api/v2/rum/applications/{id}/retention_filters/exclusion`
- `create(id:_:)`: `POST /api/v2/rum/applications/{id}/retention_filters/exclusion`
- `get(id:efId:)`: `GET /api/v2/rum/applications/{id}/retention_filters/exclusion/{efId}`
- `update(id:efId:_:)`: `PATCH /api/v2/rum/applications/{id}/retention_filters/exclusion/{efId}`
- `delete(id:efId:)`: `DELETE /api/v2/rum/applications/{id}/retention_filters/exclusion/{efId}`

### `DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent`

- `list(id:)`: `GET /api/v2/rum/applications/{id}/retention_filters/permanent`
- `get(id:permanentRfId:)`: `GET /api/v2/rum/applications/{id}/retention_filters/permanent/{permanentRfId}`
- `update(id:permanentRfId:_:)`: `PATCH /api/v2/rum/applications/{id}/retention_filters/permanent/{permanentRfId}`

### `DatadogContracts18.V2.Rum.Config`

- `get()`: `GET /api/v2/rum/config`
- `create(_:)`: `POST /api/v2/rum/config`
- `update(_:)`: `PATCH /api/v2/rum/config`

### `DatadogContracts18.V2.Rum.Config.Archive`

- `list(_:)`: `GET /api/v2/rum/config/archive`
- `get(appId:)`: `GET /api/v2/rum/config/archive/{appId}`
- `replace(appId:_:)`: `PUT /api/v2/rum/config/archive/{appId}`
- `delete(appId:)`: `DELETE /api/v2/rum/config/archive/{appId}`

### `DatadogContracts18.V2.Rum.Config.Metrics`

- `list()`: `GET /api/v2/rum/config/metrics`
- `create(_:)`: `POST /api/v2/rum/config/metrics`
- `get(metricId:)`: `GET /api/v2/rum/config/metrics/{metricId}`
- `update(metricId:_:)`: `PATCH /api/v2/rum/config/metrics/{metricId}`
- `delete(metricId:)`: `DELETE /api/v2/rum/config/metrics/{metricId}`

### `DatadogContracts18.V2.Rum.Config.RetentionQuota`

- `get(scopeType:scopeId:)`: `GET /api/v2/rum/config/retention-quota/{scopeType}/{scopeId}`
- `replace(scopeType:scopeId:_:)`: `PUT /api/v2/rum/config/retention-quota/{scopeType}/{scopeId}`
- `delete(scopeType:scopeId:)`: `DELETE /api/v2/rum/config/retention-quota/{scopeType}/{scopeId}`

### `DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings`

- `list(_:)`: `GET /api/v2/rum/config/teams-ownership/mappings`
- `create(_:)`: `POST /api/v2/rum/config/teams-ownership/mappings`
- `get(id:)`: `GET /api/v2/rum/config/teams-ownership/mappings/{id}`
- `delete(id:)`: `DELETE /api/v2/rum/config/teams-ownership/mappings/{id}`

### `DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Operations`

- `create(_:)`: `POST /api/v2/rum/config/teams-ownership/mappings/operations`

### `DatadogContracts18.V2.Rum.Config.TeamsOwnership.Rules`

- `list(_:)`: `GET /api/v2/rum/config/teams-ownership/rules`

### `DatadogContracts18.V2.Rum.Events`

- `list(_:)`: `GET /api/v2/rum/events`

### `DatadogContracts18.V2.Rum.Events.Search`

- `callAsFunction(_:)`: `POST /api/v2/rum/events/search`

### `DatadogContracts18.V2.Rum.Operations`

- `create(_:)`: `POST /api/v2/rum/operations`
- `get(rumOperationId:)`: `GET /api/v2/rum/operations/{rumOperationId}`
- `replace(rumOperationId:_:)`: `PUT /api/v2/rum/operations/{rumOperationId}`
- `delete(rumOperationId:)`: `DELETE /api/v2/rum/operations/{rumOperationId}`

### `DatadogContracts18.V2.Rum.Operations.ByName`

- `get(name:)`: `GET /api/v2/rum/operations/by-name/{name}`

### `DatadogContracts18.V2.Rum.Operations.Search`

- `callAsFunction(_:)`: `GET /api/v2/rum/operations/search`

### `DatadogContracts18.V2.Rum.Operations.StrongLinks`

- `list(_:)`: `GET /api/v2/rum/operations/strong_links`
- `create(_:)`: `POST /api/v2/rum/operations/strong_links`
- `replace(rumOperationId:featureId:_:)`: `PUT /api/v2/rum/operations/strong_links/{rumOperationId}/{featureId}`
- `delete(rumOperationId:featureId:)`: `DELETE /api/v2/rum/operations/strong_links/{rumOperationId}/{featureId}`

### `DatadogContracts18.V2.Rum.Query.Insight.AggregatedLongTasks`

- `create(_:)`: `POST /api/v2/rum/query/insight/aggregated_long_tasks`

### `DatadogContracts18.V2.Rum.Query.Insight.AggregatedWaterfall`

- `create(_:)`: `POST /api/v2/rum/query/insight/aggregated_waterfall`

### `DatadogContracts18.V2.Rum.Query.Timeseries`

- `get(_:)`: `GET /api/v2/rum/query/timeseries`

### `DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate`

- `get(_:)`: `GET /api/v2/rum/query/timeseries/aggregate`

### `DatadogContracts18.V2.Rum.Recover.Count`

- `create(_:)`: `POST /api/v2/rum/recover/count`

### `DatadogContracts18.V2.Rum.Recover.Requests`

- `list(_:)`: `GET /api/v2/rum/recover/requests`
- `create(_:)`: `POST /api/v2/rum/recover/requests`
- `get(requestId:)`: `GET /api/v2/rum/recover/requests/{requestId}`
- `update(requestId:_:)`: `PATCH /api/v2/rum/recover/requests/{requestId}`

### `DatadogContracts18.V2.Rum.Recover.Sessions`

- `create(_:)`: `POST /api/v2/rum/recover/sessions`

### `DatadogContracts18.V2.Rum.Replay.Playlists`

- `list(_:)`: `GET /api/v2/rum/replay/playlists`
- `create(_:)`: `POST /api/v2/rum/replay/playlists`
- `get(playlistId:)`: `GET /api/v2/rum/replay/playlists/{playlistId}`
- `replace(playlistId:_:)`: `PUT /api/v2/rum/replay/playlists/{playlistId}`
- `delete(playlistId:)`: `DELETE /api/v2/rum/replay/playlists/{playlistId}`

### `DatadogContracts18.V2.Rum.Replay.Playlists.Sessions`

- `list(playlistId:_:)`: `GET /api/v2/rum/replay/playlists/{playlistId}/sessions`
- `delete(playlistId:_:)`: `DELETE /api/v2/rum/replay/playlists/{playlistId}/sessions`
- `replace(playlistId:sessionId:_:)`: `PUT /api/v2/rum/replay/playlists/{playlistId}/sessions/{sessionId}`
- `delete(playlistId:sessionId:)`: `DELETE /api/v2/rum/replay/playlists/{playlistId}/sessions/{sessionId}`

### `DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments`

- `get(sessionId:viewId:_:)`: `GET /api/v2/rum/replay/sessions/{sessionId}/views/{viewId}/segments`

### `DatadogContracts18.V2.Rum.Replay.Sessions.Watchers`

- `list(sessionId:_:)`: `GET /api/v2/rum/replay/sessions/{sessionId}/watchers`

### `DatadogContracts18.V2.Rum.Replay.Sessions.Watches`

- `create(sessionId:_:)`: `POST /api/v2/rum/replay/sessions/{sessionId}/watches`
- `delete(sessionId:)`: `DELETE /api/v2/rum/replay/sessions/{sessionId}/watches`

### `DatadogContracts18.V2.Rum.Replay.ViewershipHistory.Sessions`

- `list(_:)`: `GET /api/v2/rum/replay/viewership-history/sessions`

### `DatadogContracts18.V2.SamlConfigurations`

- `list()`: `GET /api/v2/saml_configurations`
- `get(samlConfigUuid:)`: `GET /api/v2/saml_configurations/{samlConfigUuid}`
- `update(samlConfigUuid:_:)`: `PATCH /api/v2/saml_configurations/{samlConfigUuid}`

### `DatadogContracts18.V2.SamlConfigurations.IdpMetadata`

- `create(_:)`: `POST /api/v2/saml_configurations/idp_metadata`

### `DatadogContracts18.V2.Scorecard.Campaigns`

- `list(_:)`: `GET /api/v2/scorecard/campaigns`
- `create(_:)`: `POST /api/v2/scorecard/campaigns`
- `get(campaignId:_:)`: `GET /api/v2/scorecard/campaigns/{campaignId}`
- `replace(campaignId:_:)`: `PUT /api/v2/scorecard/campaigns/{campaignId}`
- `delete(campaignId:)`: `DELETE /api/v2/scorecard/campaigns/{campaignId}`

### `DatadogContracts18.V2.Scorecard.Outcomes`

- `list(_:)`: `GET /api/v2/scorecard/outcomes`
- `create(_:)`: `POST /api/v2/scorecard/outcomes`

### `DatadogContracts18.V2.Scorecard.Outcomes.Batch`

- `create(_:)`: `POST /api/v2/scorecard/outcomes/batch`

### `DatadogContracts18.V2.Scorecard.Rules`

- `list(_:)`: `GET /api/v2/scorecard/rules`
- `create(_:)`: `POST /api/v2/scorecard/rules`
- `update(ruleId:_:)`: `PUT /api/v2/scorecard/rules/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/scorecard/rules/{ruleId}`

### `DatadogContracts18.V2.Scorecard.Scorecards`

- `list(_:)`: `GET /api/v2/scorecard/scorecards`

### `DatadogContracts18.V2.Scorecard.Scores`

- `get(aggregation:_:)`: `GET /api/v2/scorecard/scores/{aggregation}`

### `DatadogContracts19.V2.Seats.Users`

- `list(_:)`: `GET /api/v2/seats/users`
- `create(_:)`: `POST /api/v2/seats/users`
- `delete(_:)`: `DELETE /api/v2/seats/users`

### `DatadogContracts19.V2.SecurityEntities.RiskScores`

- `list(_:)`: `GET /api/v2/security-entities/risk-scores`
- `get(entityId:)`: `GET /api/v2/security-entities/risk-scores/{entityId}`

### `DatadogContracts19.V2.SensitiveDataScanner.Config`

- `list()`: `GET /api/v2/sensitive-data-scanner/config`
- `update(_:)`: `PATCH /api/v2/sensitive-data-scanner/config`

### `DatadogContracts19.V2.SensitiveDataScanner.Config.Groups`

- `create(_:)`: `POST /api/v2/sensitive-data-scanner/config/groups`
- `update(groupId:_:)`: `PATCH /api/v2/sensitive-data-scanner/config/groups/{groupId}`
- `delete(groupId:_:)`: `DELETE /api/v2/sensitive-data-scanner/config/groups/{groupId}`

### `DatadogContracts19.V2.SensitiveDataScanner.Config.Rules`

- `create(_:)`: `POST /api/v2/sensitive-data-scanner/config/rules`
- `update(ruleId:_:)`: `PATCH /api/v2/sensitive-data-scanner/config/rules/{ruleId}`
- `delete(ruleId:_:)`: `DELETE /api/v2/sensitive-data-scanner/config/rules/{ruleId}`

### `DatadogContracts19.V2.SensitiveDataScanner.Config.StandardPatterns`

- `list()`: `GET /api/v2/sensitive-data-scanner/config/standard-patterns`

### `DatadogContracts19.V2.SensitiveDataScanner.Groups`

- `list(_:)`: `GET /api/v2/sensitive-data-scanner/groups`
- `get(groupId:)`: `GET /api/v2/sensitive-data-scanner/groups/{groupId}`

### `DatadogContracts19.V2.Series`

- `create(_:_:)`: `POST /api/v2/series`

### `DatadogContracts19.V2.ServiceAccounts`

- `create(_:)`: `POST /api/v2/service_accounts`

### `DatadogContracts19.V2.ServiceAccounts.AccessTokens`

- `list(serviceAccountId:_:)`: `GET /api/v2/service_accounts/{serviceAccountId}/access_tokens`
- `create(serviceAccountId:_:)`: `POST /api/v2/service_accounts/{serviceAccountId}/access_tokens`
- `get(serviceAccountId:tokenId:_:)`: `GET /api/v2/service_accounts/{serviceAccountId}/access_tokens/{tokenId}`
- `update(serviceAccountId:tokenId:_:)`: `PATCH /api/v2/service_accounts/{serviceAccountId}/access_tokens/{tokenId}`
- `delete(serviceAccountId:tokenId:)`: `DELETE /api/v2/service_accounts/{serviceAccountId}/access_tokens/{tokenId}`

### `DatadogContracts19.V2.ServiceAccounts.ApplicationKeys`

- `list(serviceAccountId:_:)`: `GET /api/v2/service_accounts/{serviceAccountId}/application_keys`
- `create(serviceAccountId:_:)`: `POST /api/v2/service_accounts/{serviceAccountId}/application_keys`
- `get(serviceAccountId:appKeyId:)`: `GET /api/v2/service_accounts/{serviceAccountId}/application_keys/{appKeyId}`
- `update(serviceAccountId:appKeyId:_:)`: `PATCH /api/v2/service_accounts/{serviceAccountId}/application_keys/{appKeyId}`
- `delete(serviceAccountId:appKeyId:)`: `DELETE /api/v2/service_accounts/{serviceAccountId}/application_keys/{appKeyId}`

### `DatadogContracts19.V2.Services.Definitions`

- `list(_:)`: `GET /api/v2/services/definitions`
- `create(_:)`: `POST /api/v2/services/definitions`
- `get(serviceName:_:)`: `GET /api/v2/services/definitions/{serviceName}`
- `delete(serviceName:)`: `DELETE /api/v2/services/definitions/{serviceName}`

### `DatadogContracts19.V2.SiemHistoricalDetections.Histsignals`

- `list(_:)`: `GET /api/v2/siem-historical-detections/histsignals`
- `get(histsignalId:)`: `GET /api/v2/siem-historical-detections/histsignals/{histsignalId}`

### `DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Search`

- `callAsFunction(_:)`: `POST /api/v2/siem-historical-detections/histsignals/search`

### `DatadogContracts19.V2.SiemHistoricalDetections.Jobs`

- `list(_:)`: `GET /api/v2/siem-historical-detections/jobs`
- `create(_:)`: `POST /api/v2/siem-historical-detections/jobs`
- `get(jobId:)`: `GET /api/v2/siem-historical-detections/jobs/{jobId}`
- `delete(jobId:)`: `DELETE /api/v2/siem-historical-detections/jobs/{jobId}`

### `DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Cancel`

- `update(jobId:)`: `PATCH /api/v2/siem-historical-detections/jobs/{jobId}/cancel`

### `DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Histsignals`

- `list(jobId:_:)`: `GET /api/v2/siem-historical-detections/jobs/{jobId}/histsignals`

### `DatadogContracts19.V2.SiemHistoricalDetections.Jobs.SignalConvert`

- `callAsFunction(_:)`: `POST /api/v2/siem-historical-detections/jobs/signal_convert`

### `DatadogContracts19.V2.Slo.Report`

- `create(_:)`: `POST /api/v2/slo/report`

### `DatadogContracts19.V2.Slo.Report.Download`

- `callAsFunction(reportId:)`: `GET /api/v2/slo/report/{reportId}/download`

### `DatadogContracts19.V2.Slo.Report.Status`

- `get(reportId:)`: `GET /api/v2/slo/report/{reportId}/status`

### `DatadogContracts19.V2.Slo.Status`

- `get(sloId:_:)`: `GET /api/v2/slo/{sloId}/status`

### `DatadogContracts19.V2.Snapshot`

- `create(_:)`: `POST /api/v2/snapshot`

### `DatadogContracts19.V2.Sourcemaps`

- `get(_:)`: `GET /api/v2/sourcemaps`
- `delete(_:)`: `DELETE /api/v2/sourcemaps`

### `DatadogContracts19.V2.Sourcemaps.List`

- `callAsFunction(_:)`: `GET /api/v2/sourcemaps/list`

### `DatadogContracts19.V2.Sourcemaps.Restore`

- `update(_:)`: `PATCH /api/v2/sourcemaps/restore`

### `DatadogContracts19.V2.Sourcemaps.ServiceRepositoryInfo`

- `create(_:)`: `POST /api/v2/sourcemaps/service_repository_info`

### `DatadogContracts19.V2.Spans.Analytics.Aggregate`

- `callAsFunction(_:)`: `POST /api/v2/spans/analytics/aggregate`

### `DatadogContracts19.V2.Spans.Events`

- `list(_:)`: `GET /api/v2/spans/events`

### `DatadogContracts19.V2.Spans.Events.Search`

- `callAsFunction(_:)`: `POST /api/v2/spans/events/search`

### `DatadogContracts19.V2.StaticAnalysis.Ai.Memory`

- `list()`: `GET /api/v2/static-analysis/ai/memory`
- `create(_:)`: `POST /api/v2/static-analysis/ai/memory`
- `delete(id:)`: `DELETE /api/v2/static-analysis/ai/memory/{id}`

### `DatadogContracts19.V2.StaticAnalysis.Ai.Prompts`

- `list()`: `GET /api/v2/static-analysis/ai/prompts`

### `DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets`

- `list(_:)`: `GET /api/v2/static-analysis/ai/rulesets`
- `create(_:)`: `POST /api/v2/static-analysis/ai/rulesets`
- `get(rulesetName:)`: `GET /api/v2/static-analysis/ai/rulesets/{rulesetName}`
- `update(rulesetName:_:)`: `PATCH /api/v2/static-analysis/ai/rulesets/{rulesetName}`
- `delete(rulesetName:)`: `DELETE /api/v2/static-analysis/ai/rulesets/{rulesetName}`

### `DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules`

- `create(rulesetName:_:)`: `POST /api/v2/static-analysis/ai/rulesets/{rulesetName}/rules`
- `get(rulesetName:ruleName:)`: `GET /api/v2/static-analysis/ai/rulesets/{rulesetName}/rules/{ruleName}`
- `delete(rulesetName:ruleName:)`: `DELETE /api/v2/static-analysis/ai/rulesets/{rulesetName}/rules/{ruleName}`

### `DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions`

- `list(rulesetName:ruleName:_:)`: `GET /api/v2/static-analysis/ai/rulesets/{rulesetName}/rules/{ruleName}/revisions`
- `create(rulesetName:ruleName:_:)`: `POST /api/v2/static-analysis/ai/rulesets/{rulesetName}/rules/{ruleName}/revisions`
- `get(rulesetName:ruleName:id:)`: `GET /api/v2/static-analysis/ai/rulesets/{rulesetName}/rules/{ruleName}/revisions/{id}`

### `DatadogContracts19.V2.StaticAnalysis.Codegen.Rulesets`

- `list()`: `GET /api/v2/static-analysis/codegen/rulesets`

### `DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets`

- `list()`: `GET /api/v2/static-analysis/custom/rulesets`
- `replace(_:)`: `PUT /api/v2/static-analysis/custom/rulesets`
- `get(rulesetName:)`: `GET /api/v2/static-analysis/custom/rulesets/{rulesetName}`
- `update(rulesetName:_:)`: `PATCH /api/v2/static-analysis/custom/rulesets/{rulesetName}`
- `delete(rulesetName:)`: `DELETE /api/v2/static-analysis/custom/rulesets/{rulesetName}`

### `DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules`

- `update(rulesetName:_:)`: `PUT /api/v2/static-analysis/custom/rulesets/{rulesetName}/rules`
- `get(rulesetName:ruleName:)`: `GET /api/v2/static-analysis/custom/rulesets/{rulesetName}/rules/{ruleName}`
- `delete(rulesetName:ruleName:)`: `DELETE /api/v2/static-analysis/custom/rulesets/{rulesetName}/rules/{ruleName}`

### `DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions`

- `list(rulesetName:ruleName:_:)`: `GET /api/v2/static-analysis/custom/rulesets/{rulesetName}/rules/{ruleName}/revisions`
- `replace(rulesetName:ruleName:_:)`: `PUT /api/v2/static-analysis/custom/rulesets/{rulesetName}/rules/{ruleName}/revisions`
- `get(rulesetName:ruleName:id:)`: `GET /api/v2/static-analysis/custom/rulesets/{rulesetName}/rules/{ruleName}/revisions/{id}`

### `DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert`

- `callAsFunction(rulesetName:ruleName:_:)`: `POST /api/v2/static-analysis/custom/rulesets/{rulesetName}/rules/{ruleName}/revisions/revert`

### `DatadogContracts19.V2.StaticAnalysis.DefaultRulesets`

- `get(language:)`: `GET /api/v2/static-analysis/default-rulesets/{language}`

### `DatadogContracts19.V2.StaticAnalysis.Rulesets`

- `create(_:)`: `POST /api/v2/static-analysis/rulesets`
- `get(rulesetName:_:)`: `GET /api/v2/static-analysis/rulesets/{rulesetName}`

### `DatadogContracts19.V2.StaticAnalysis.Secrets.Rules`

- `list()`: `GET /api/v2/static-analysis/secrets/rules`

### `DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.Analyze`

- `callAsFunction(_:)`: `POST /api/v2/static-analysis/static-analysis-server/analyze`

### `DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.GetAst`

- `callAsFunction(_:)`: `POST /api/v2/static-analysis/static-analysis-server/get-ast`

### `DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.NodeTypes`

- `get(language:)`: `GET /api/v2/static-analysis/static-analysis-server/node-types/{language}`

### `DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.TreeSitterWasm`

- `get(file:)`: `GET /api/v2/static-analysis/static-analysis-server/tree-sitter-wasm/{file}`

### `DatadogContracts19.V2.StaticAnalysisSca.Dependencies`

- `create(_:)`: `POST /api/v2/static-analysis-sca/dependencies`

### `DatadogContracts19.V2.StaticAnalysisSca.Dependencies.Scan`

- `create(_:)`: `POST /api/v2/static-analysis-sca/dependencies/scan`
- `get(jobId:)`: `GET /api/v2/static-analysis-sca/dependencies/scan/{jobId}`

### `DatadogContracts19.V2.StaticAnalysisSca.Licenses.List`

- `callAsFunction()`: `GET /api/v2/static-analysis-sca/licenses/list`

### `DatadogContracts19.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols`

- `callAsFunction(_:)`: `POST /api/v2/static-analysis-sca/vulnerabilities/resolve-vulnerable-symbols`

### `DatadogContracts2.V2.Security.VulnerableAssets`

- `list(_:)`: `GET /api/v2/security/vulnerable-assets`

### `DatadogContracts2.V2.SecurityMonitoring.BatchMigrations`

- `list(_:)`: `GET /api/v2/security_monitoring/batch-migrations`
- `create(_:)`: `POST /api/v2/security_monitoring/batch-migrations`
- `update(batchId:_:)`: `PATCH /api/v2/security_monitoring/batch-migrations/{batchId}`
- `delete(batchId:)`: `DELETE /api/v2/security_monitoring/batch-migrations/{batchId}`
- `cancel(batchId:)`: `POST /api/v2/security_monitoring/batch-migrations/{batchId}/cancel`
- `publish(batchId:_:)`: `POST /api/v2/security_monitoring/batch-migrations/{batchId}/publish`
- `start(batchId:)`: `POST /api/v2/security_monitoring/batch-migrations/{batchId}/start`

### `DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources`

- `list(batchId:_:)`: `GET /api/v2/security_monitoring/batch-migrations/{batchId}/resources`
- `create(batchId:_:)`: `POST /api/v2/security_monitoring/batch-migrations/{batchId}/resources`
- `delete(batchId:_:)`: `DELETE /api/v2/security_monitoring/batch-migrations/{batchId}/resources`
- `update(batchId:resourceId:_:)`: `PATCH /api/v2/security_monitoring/batch-migrations/{batchId}/resources/{resourceId}`

### `DatadogContracts2.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search`

- `callAsFunction(_:)`: `POST /api/v2/security_monitoring/cloud_workload_security/agent_events/search`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets`

- `list()`: `GET /api/v2/security_monitoring/configuration/critical_assets`
- `create(_:)`: `POST /api/v2/security_monitoring/configuration/critical_assets`
- `get(criticalAssetId:)`: `GET /api/v2/security_monitoring/configuration/critical_assets/{criticalAssetId}`
- `update(criticalAssetId:_:)`: `PATCH /api/v2/security_monitoring/configuration/critical_assets/{criticalAssetId}`
- `delete(criticalAssetId:)`: `DELETE /api/v2/security_monitoring/configuration/critical_assets/{criticalAssetId}`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Rules`

- `get(ruleId:)`: `GET /api/v2/security_monitoring/configuration/critical_assets/rules/{ruleId}`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig`

- `list(_:)`: `GET /api/v2/security_monitoring/configuration/integration_config`
- `create(_:)`: `POST /api/v2/security_monitoring/configuration/integration_config`
- `get(integrationConfigId:)`: `GET /api/v2/security_monitoring/configuration/integration_config/{integrationConfigId}`
- `update(integrationConfigId:_:)`: `PATCH /api/v2/security_monitoring/configuration/integration_config/{integrationConfigId}`
- `delete(integrationConfigId:)`: `DELETE /api/v2/security_monitoring/configuration/integration_config/{integrationConfigId}`
- `validateIntegrationConfigId(integrationConfigId:)`: `POST /api/v2/security_monitoring/configuration/integration_config/{integrationConfigId}/validate`
- `activate(integrationType:_:)`: `POST /api/v2/security_monitoring/configuration/integration_config/{integrationType}/activate`
- `deactivate(integrationType:)`: `POST /api/v2/security_monitoring/configuration/integration_config/{integrationType}/deactivate`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter.AwsAccounts`

- `get()`: `GET /api/v2/security_monitoring/configuration/integration_config/aws_identity_center/aws_accounts`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId.AzureAppRegistrations`

- `get()`: `GET /api/v2/security_monitoring/configuration/integration_config/entra_id/azure_app_registrations`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate`

- `callAsFunction(_:)`: `POST /api/v2/security_monitoring/configuration/integration_config/validate`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview`

- `callAsFunction(_:)`: `POST /api/v2/security_monitoring/configuration/notification_rules/send_notification_preview`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters`

- `list()`: `GET /api/v2/security_monitoring/configuration/security_filters`
- `create(_:)`: `POST /api/v2/security_monitoring/configuration/security_filters`
- `get(securityFilterId:)`: `GET /api/v2/security_monitoring/configuration/security_filters/{securityFilterId}`
- `update(securityFilterId:_:)`: `PATCH /api/v2/security_monitoring/configuration/security_filters/{securityFilterId}`
- `delete(securityFilterId:)`: `DELETE /api/v2/security_monitoring/configuration/security_filters/{securityFilterId}`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Versions`

- `list()`: `GET /api/v2/security_monitoring/configuration/security_filters/versions`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions`

- `list(_:)`: `GET /api/v2/security_monitoring/configuration/suppressions`
- `create(_:)`: `POST /api/v2/security_monitoring/configuration/suppressions`
- `get(suppressionId:)`: `GET /api/v2/security_monitoring/configuration/suppressions/{suppressionId}`
- `update(suppressionId:_:)`: `PATCH /api/v2/security_monitoring/configuration/suppressions/{suppressionId}`
- `delete(suppressionId:)`: `DELETE /api/v2/security_monitoring/configuration/suppressions/{suppressionId}`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Rules`

- `create(_:)`: `POST /api/v2/security_monitoring/configuration/suppressions/rules`
- `get(ruleId:)`: `GET /api/v2/security_monitoring/configuration/suppressions/rules/{ruleId}`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Validation`

- `create(_:)`: `POST /api/v2/security_monitoring/configuration/suppressions/validation`

### `DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.VersionHistory`

- `get(suppressionId:_:)`: `GET /api/v2/security_monitoring/configuration/suppressions/{suppressionId}/version_history`

### `DatadogContracts2.V2.SecurityMonitoring.ContentPacks.Activate`

- `replace(contentPackId:)`: `PUT /api/v2/security_monitoring/content_packs/{contentPackId}/activate`

### `DatadogContracts2.V2.SecurityMonitoring.ContentPacks.Deactivate`

- `replace(contentPackId:)`: `PUT /api/v2/security_monitoring/content_packs/{contentPackId}/deactivate`

### `DatadogContracts2.V2.SecurityMonitoring.ContentPacks.States`

- `list()`: `GET /api/v2/security_monitoring/content_packs/states`

### `DatadogContracts2.V2.SecurityMonitoring.Datasets`

- `list(_:)`: `GET /api/v2/security_monitoring/datasets`
- `create(_:)`: `POST /api/v2/security_monitoring/datasets`
- `get(datasetId:)`: `GET /api/v2/security_monitoring/datasets/{datasetId}`
- `update(datasetId:_:)`: `PATCH /api/v2/security_monitoring/datasets/{datasetId}`
- `delete(datasetId:)`: `DELETE /api/v2/security_monitoring/datasets/{datasetId}`

### `DatadogContracts2.V2.SecurityMonitoring.Datasets.Dependencies`

- `create(_:)`: `POST /api/v2/security_monitoring/datasets/dependencies`

### `DatadogContracts2.V2.SecurityMonitoring.Datasets.Version`

- `get(datasetId:version:)`: `GET /api/v2/security_monitoring/datasets/{datasetId}/version/{version}`

### `DatadogContracts2.V2.SecurityMonitoring.Datasets.VersionHistory`

- `get(datasetId:_:)`: `GET /api/v2/security_monitoring/datasets/{datasetId}/version_history`

### `DatadogContracts2.V2.SecurityMonitoring.EntityContext`

- `list(_:)`: `GET /api/v2/security_monitoring/entity_context`
- `get(id:_:)`: `GET /api/v2/security_monitoring/entity_context/{id}`

### `DatadogContracts2.V2.SecurityMonitoring.EntityContext.RecentlyUpdated`

- `list(_:)`: `GET /api/v2/security_monitoring/entity_context/recently_updated`

### `DatadogContracts2.V2.SecurityMonitoring.Events.MatchingSignals`

- `list(eventId:_:)`: `GET /api/v2/security_monitoring/events/{eventId}/matching_signals`

### `DatadogContracts2.V2.SecurityMonitoring.Rules`

- `list(_:)`: `GET /api/v2/security_monitoring/rules`
- `create(_:)`: `POST /api/v2/security_monitoring/rules`
- `get(ruleId:)`: `GET /api/v2/security_monitoring/rules/{ruleId}`
- `update(ruleId:_:)`: `PUT /api/v2/security_monitoring/rules/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/security_monitoring/rules/{ruleId}`
- `testRuleId(ruleId:_:)`: `POST /api/v2/security_monitoring/rules/{ruleId}/test`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.BulkDelete`

- `delete(_:)`: `DELETE /api/v2/security_monitoring/rules/bulk_delete`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.BulkExport`

- `callAsFunction(_:)`: `POST /api/v2/security_monitoring/rules/bulk_export`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.Convert`

- `callAsFunction(_:)`: `POST /api/v2/security_monitoring/rules/convert`
- `get(ruleId:)`: `GET /api/v2/security_monitoring/rules/{ruleId}/convert`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.Convert.Bulk`

- `create(_:)`: `POST /api/v2/security_monitoring/rules/convert/bulk`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.Health`

- `list(_:)`: `GET /api/v2/security_monitoring/rules/health`
- `get(ruleId:_:)`: `GET /api/v2/security_monitoring/rules/{ruleId}/health`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Batch`

- `create(_:)`: `POST /api/v2/security_monitoring/rules/health/batch`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.Hygiene.Actions`

- `get(ruleId:)`: `GET /api/v2/security_monitoring/rules/{ruleId}/hygiene/actions`
- `create(ruleId:_:)`: `POST /api/v2/security_monitoring/rules/{ruleId}/hygiene/actions`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch`

- `create(_:)`: `POST /api/v2/security_monitoring/rules/hygiene/actions/batch`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.Proposals`

- `create(_:)`: `POST /api/v2/security_monitoring/rules/proposals`
- `get(proposalId:)`: `GET /api/v2/security_monitoring/rules/proposals/{proposalId}`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.Restore`

- `update(ruleId:version:)`: `POST /api/v2/security_monitoring/rules/{ruleId}/restore/{version}`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.Test`

- `callAsFunction(_:)`: `POST /api/v2/security_monitoring/rules/test`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.Validation`

- `create(_:)`: `POST /api/v2/security_monitoring/rules/validation`

### `DatadogContracts2.V2.SecurityMonitoring.Rules.VersionHistory`

- `get(ruleId:_:)`: `GET /api/v2/security_monitoring/rules/{ruleId}/version_history`

### `DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions`

- `list(_:)`: `GET /api/v2/security_monitoring/sample_log_generation/subscriptions`
- `create(_:)`: `POST /api/v2/security_monitoring/sample_log_generation/subscriptions`
- `delete(contentPackId:)`: `DELETE /api/v2/security_monitoring/sample_log_generation/subscriptions/{contentPackId}`

### `DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Bulk`

- `create(_:)`: `POST /api/v2/security_monitoring/sample_log_generation/subscriptions/bulk`

### `DatadogContracts20.V2.Statuspages`

- `list(_:)`: `GET /api/v2/statuspages`
- `create(_:_:)`: `POST /api/v2/statuspages`
- `get(pageId:_:)`: `GET /api/v2/statuspages/{pageId}`
- `update(pageId:_:_:)`: `PATCH /api/v2/statuspages/{pageId}`
- `delete(pageId:)`: `DELETE /api/v2/statuspages/{pageId}`
- `publish(pageId:)`: `POST /api/v2/statuspages/{pageId}/publish`
- `unpublish(pageId:)`: `POST /api/v2/statuspages/{pageId}/unpublish`

### `DatadogContracts20.V2.Statuspages.AccessPolicies.Email`

- `list(pageId:_:)`: `GET /api/v2/statuspages/{pageId}/access_policies/email`
- `create(pageId:_:_:)`: `POST /api/v2/statuspages/{pageId}/access_policies/email`
- `delete(pageId:policyId:)`: `DELETE /api/v2/statuspages/{pageId}/access_policies/email/{policyId}`

### `DatadogContracts20.V2.Statuspages.Components`

- `list(pageId:_:)`: `GET /api/v2/statuspages/{pageId}/components`
- `create(pageId:_:_:)`: `POST /api/v2/statuspages/{pageId}/components`
- `get(pageId:componentId:_:)`: `GET /api/v2/statuspages/{pageId}/components/{componentId}`
- `update(pageId:componentId:_:_:)`: `PATCH /api/v2/statuspages/{pageId}/components/{componentId}`
- `delete(pageId:componentId:)`: `DELETE /api/v2/statuspages/{pageId}/components/{componentId}`

### `DatadogContracts20.V2.Statuspages.DegradationTemplates`

- `list(pageId:_:)`: `GET /api/v2/statuspages/{pageId}/degradation_templates`
- `create(pageId:_:_:)`: `POST /api/v2/statuspages/{pageId}/degradation_templates`
- `get(pageId:templateId:_:)`: `GET /api/v2/statuspages/{pageId}/degradation_templates/{templateId}`
- `update(pageId:templateId:_:_:)`: `PATCH /api/v2/statuspages/{pageId}/degradation_templates/{templateId}`
- `delete(pageId:templateId:)`: `DELETE /api/v2/statuspages/{pageId}/degradation_templates/{templateId}`

### `DatadogContracts20.V2.Statuspages.Degradations`

- `list(_:)`: `GET /api/v2/statuspages/degradations`
- `create(pageId:_:_:)`: `POST /api/v2/statuspages/{pageId}/degradations`
- `get(pageId:degradationId:_:)`: `GET /api/v2/statuspages/{pageId}/degradations/{degradationId}`
- `update(pageId:degradationId:_:_:)`: `PATCH /api/v2/statuspages/{pageId}/degradations/{degradationId}`
- `delete(pageId:degradationId:)`: `DELETE /api/v2/statuspages/{pageId}/degradations/{degradationId}`

### `DatadogContracts20.V2.Statuspages.Degradations.Backfill`

- `callAsFunction(pageId:_:_:)`: `POST /api/v2/statuspages/{pageId}/degradations/backfill`

### `DatadogContracts20.V2.Statuspages.Degradations.Updates`

- `update(pageId:degradationId:updateId:_:_:)`: `PATCH /api/v2/statuspages/{pageId}/degradations/{degradationId}/updates/{updateId}`
- `delete(pageId:degradationId:updateId:)`: `DELETE /api/v2/statuspages/{pageId}/degradations/{degradationId}/updates/{updateId}`

### `DatadogContracts20.V2.Statuspages.MaintenanceTemplates`

- `list(pageId:_:)`: `GET /api/v2/statuspages/{pageId}/maintenance_templates`
- `create(pageId:_:_:)`: `POST /api/v2/statuspages/{pageId}/maintenance_templates`
- `get(pageId:templateId:_:)`: `GET /api/v2/statuspages/{pageId}/maintenance_templates/{templateId}`
- `update(pageId:templateId:_:_:)`: `PATCH /api/v2/statuspages/{pageId}/maintenance_templates/{templateId}`
- `delete(pageId:templateId:)`: `DELETE /api/v2/statuspages/{pageId}/maintenance_templates/{templateId}`

### `DatadogContracts20.V2.Statuspages.Maintenances`

- `list(_:)`: `GET /api/v2/statuspages/maintenances`
- `create(pageId:_:_:)`: `POST /api/v2/statuspages/{pageId}/maintenances`
- `get(pageId:maintenanceId:_:)`: `GET /api/v2/statuspages/{pageId}/maintenances/{maintenanceId}`
- `update(pageId:maintenanceId:_:_:)`: `PATCH /api/v2/statuspages/{pageId}/maintenances/{maintenanceId}`

### `DatadogContracts20.V2.Statuspages.Maintenances.Backfill`

- `callAsFunction(pageId:_:_:)`: `POST /api/v2/statuspages/{pageId}/maintenances/backfill`

### `DatadogContracts20.V2.Statuspages.Maintenances.Updates`

- `update(pageId:maintenanceId:updateId:_:)`: `PATCH /api/v2/statuspages/{pageId}/maintenances/{maintenanceId}/updates/{updateId}`

### `DatadogContracts20.V2.Stegadography.GetWidgets`

- `callAsFunction(_:)`: `POST /api/v2/stegadography/get-widgets`

### `DatadogContracts20.V2.Synthetics.ApiMultistep.Subtests`

- `get(publicId:)`: `GET /api/v2/synthetics/api-multistep/subtests/{publicId}`

### `DatadogContracts20.V2.Synthetics.ApiMultistep.Subtests.Parents`

- `list(publicId:)`: `GET /api/v2/synthetics/api-multistep/subtests/{publicId}/parents`

### `DatadogContracts20.V2.Synthetics.Downtimes`

- `list(_:)`: `GET /api/v2/synthetics/downtimes`
- `create(_:)`: `POST /api/v2/synthetics/downtimes`
- `get(downtimeId:)`: `GET /api/v2/synthetics/downtimes/{downtimeId}`
- `replace(downtimeId:_:)`: `PUT /api/v2/synthetics/downtimes/{downtimeId}`
- `delete(downtimeId:)`: `DELETE /api/v2/synthetics/downtimes/{downtimeId}`

### `DatadogContracts20.V2.Synthetics.Downtimes.Tests`

- `replace(downtimeId:testId:)`: `PUT /api/v2/synthetics/downtimes/{downtimeId}/tests/{testId}`
- `delete(downtimeId:testId:)`: `DELETE /api/v2/synthetics/downtimes/{downtimeId}/tests/{testId}`

### `DatadogContracts20.V2.Synthetics.Settings.OnDemandConcurrencyCap`

- `get()`: `GET /api/v2/synthetics/settings/on_demand_concurrency_cap`
- `create(_:)`: `POST /api/v2/synthetics/settings/on_demand_concurrency_cap`

### `DatadogContracts20.V2.Synthetics.Suites`

- `create(_:)`: `POST /api/v2/synthetics/suites`
- `get(publicId:)`: `GET /api/v2/synthetics/suites/{publicId}`
- `replace(publicId:_:)`: `PUT /api/v2/synthetics/suites/{publicId}`

### `DatadogContracts20.V2.Synthetics.Suites.BulkDelete`

- `callAsFunction(_:)`: `POST /api/v2/synthetics/suites/bulk-delete`

### `DatadogContracts20.V2.Synthetics.Suites.Jsonpatch`

- `update(publicId:_:)`: `PATCH /api/v2/synthetics/suites/{publicId}/jsonpatch`

### `DatadogContracts20.V2.Synthetics.Suites.Search`

- `callAsFunction(_:)`: `GET /api/v2/synthetics/suites/search`

### `DatadogContracts20.V2.Synthetics.Tests.Browser.Results`

- `list(publicId:_:)`: `GET /api/v2/synthetics/tests/browser/{publicId}/results`
- `get(publicId:resultId:_:)`: `GET /api/v2/synthetics/tests/browser/{publicId}/results/{resultId}`

### `DatadogContracts20.V2.Synthetics.Tests.BulkDelete`

- `callAsFunction(_:)`: `POST /api/v2/synthetics/tests/bulk-delete`

### `DatadogContracts20.V2.Synthetics.Tests.Fast`

- `get(id:)`: `GET /api/v2/synthetics/tests/fast/{id}`

### `DatadogContracts20.V2.Synthetics.Tests.Files.Download`

- `callAsFunction(publicId:_:)`: `POST /api/v2/synthetics/tests/{publicId}/files/download`

### `DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls`

- `create(publicId:_:)`: `POST /api/v2/synthetics/tests/{publicId}/files/multipart-presigned-urls`

### `DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadAbort`

- `callAsFunction(publicId:_:)`: `POST /api/v2/synthetics/tests/{publicId}/files/multipart-upload-abort`

### `DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadComplete`

- `callAsFunction(publicId:_:)`: `POST /api/v2/synthetics/tests/{publicId}/files/multipart-upload-complete`

### `DatadogContracts20.V2.Synthetics.Tests.Network`

- `create(_:)`: `POST /api/v2/synthetics/tests/network`
- `get(publicId:)`: `GET /api/v2/synthetics/tests/network/{publicId}`
- `replace(publicId:_:)`: `PUT /api/v2/synthetics/tests/network/{publicId}`

### `DatadogContracts20.V2.Synthetics.Tests.ParentSuites`

- `list(publicId:)`: `GET /api/v2/synthetics/tests/{publicId}/parent-suites`

### `DatadogContracts20.V2.Synthetics.Tests.PollResults`

- `list(_:)`: `GET /api/v2/synthetics/tests/poll_results`

### `DatadogContracts20.V2.Synthetics.Tests.Results`

- `list(publicId:_:)`: `GET /api/v2/synthetics/tests/{publicId}/results`
- `get(publicId:resultId:_:)`: `GET /api/v2/synthetics/tests/{publicId}/results/{resultId}`

### `DatadogContracts20.V2.Synthetics.Tests.VersionHistory`

- `list(publicId:_:)`: `GET /api/v2/synthetics/tests/{publicId}/version_history`
- `get(publicId:versionNumber:_:)`: `GET /api/v2/synthetics/tests/{publicId}/version_history/{versionNumber}`

### `DatadogContracts20.V2.Synthetics.Variables.Jsonpatch`

- `update(variableId:_:)`: `PATCH /api/v2/synthetics/variables/{variableId}/jsonpatch`

### `DatadogContracts20.V2.Tags.Enrichment`

- `list()`: `GET /api/v2/tags/enrichment`
- `create(_:)`: `POST /api/v2/tags/enrichment`
- `get(rulesetId:)`: `GET /api/v2/tags/enrichment/{rulesetId}`
- `update(rulesetId:_:)`: `PATCH /api/v2/tags/enrichment/{rulesetId}`
- `delete(rulesetId:)`: `DELETE /api/v2/tags/enrichment/{rulesetId}`

### `DatadogContracts20.V2.Tags.Enrichment.Reorder`

- `callAsFunction(_:)`: `POST /api/v2/tags/enrichment/reorder`

### `DatadogContracts20.V2.Tags.Enrichment.Status`

- `list()`: `GET /api/v2/tags/enrichment/status`

### `DatadogContracts20.V2.Tags.Enrichment.ValidateQuery`

- `callAsFunction(_:)`: `POST /api/v2/tags/enrichment/validate-query`

### `DatadogContracts20.V2.Team`

- `list(_:)`: `GET /api/v2/team`
- `create(_:)`: `POST /api/v2/team`
- `get(teamId:)`: `GET /api/v2/team/{teamId}`
- `update(teamId:_:)`: `PATCH /api/v2/team/{teamId}`
- `delete(teamId:)`: `DELETE /api/v2/team/{teamId}`

### `DatadogContracts20.V2.Team.Connections`

- `list(_:)`: `GET /api/v2/team/connections`
- `create(_:)`: `POST /api/v2/team/connections`
- `delete(_:)`: `DELETE /api/v2/team/connections`

### `DatadogContracts20.V2.Team.Links`

- `list(teamId:)`: `GET /api/v2/team/{teamId}/links`
- `create(teamId:_:)`: `POST /api/v2/team/{teamId}/links`
- `get(teamId:linkId:)`: `GET /api/v2/team/{teamId}/links/{linkId}`
- `update(teamId:linkId:_:)`: `PATCH /api/v2/team/{teamId}/links/{linkId}`
- `delete(teamId:linkId:)`: `DELETE /api/v2/team/{teamId}/links/{linkId}`

### `DatadogContracts20.V2.Team.MemberTeams`

- `list(teamId:_:)`: `GET /api/v2/team/{teamId}/member_teams`
- `create(teamId:_:)`: `POST /api/v2/team/{teamId}/member_teams`
- `delete(teamId:memberTeamId:)`: `DELETE /api/v2/team/{teamId}/member_teams/{memberTeamId}`

### `DatadogContracts20.V2.Team.Members`

- `list(teamId:_:)`: `GET /api/v2/team/{teamId}/members`

### `DatadogContracts20.V2.Team.Memberships`

- `list(teamId:_:)`: `GET /api/v2/team/{teamId}/memberships`
- `create(teamId:_:)`: `POST /api/v2/team/{teamId}/memberships`
- `update(teamId:userId:_:)`: `PATCH /api/v2/team/{teamId}/memberships/{userId}`
- `delete(teamId:userId:)`: `DELETE /api/v2/team/{teamId}/memberships/{userId}`

### `DatadogContracts20.V2.Team.NotificationRules`

- `list(teamId:)`: `GET /api/v2/team/{teamId}/notification-rules`
- `create(teamId:_:)`: `POST /api/v2/team/{teamId}/notification-rules`
- `get(teamId:ruleId:)`: `GET /api/v2/team/{teamId}/notification-rules/{ruleId}`
- `update(teamId:ruleId:_:)`: `PUT /api/v2/team/{teamId}/notification-rules/{ruleId}`
- `delete(teamId:ruleId:)`: `DELETE /api/v2/team/{teamId}/notification-rules/{ruleId}`

### `DatadogContracts20.V2.Team.PermissionSettings`

- `list(teamId:)`: `GET /api/v2/team/{teamId}/permission-settings`
- `update(teamId:action:_:)`: `PUT /api/v2/team/{teamId}/permission-settings/{action}`

### `DatadogContracts20.V2.Team.Sync`

- `list(_:)`: `GET /api/v2/team/sync`
- `callAsFunction(_:)`: `POST /api/v2/team/sync`

### `DatadogContracts21.V2.TeamHierarchyLinks`

- `list(_:)`: `GET /api/v2/team-hierarchy-links`
- `create(_:)`: `POST /api/v2/team-hierarchy-links`
- `get(linkId:)`: `GET /api/v2/team-hierarchy-links/{linkId}`
- `delete(linkId:)`: `DELETE /api/v2/team-hierarchy-links/{linkId}`

### `DatadogContracts21.V2.Test.FlakyTestManagement.Tests`

- `create(_:)`: `POST /api/v2/test/flaky-test-management/tests`
- `update(_:)`: `PATCH /api/v2/test/flaky-test-management/tests`

### `DatadogContracts21.V2.TimeseriesAnomalyInvestigations`

- `create(_:)`: `POST /api/v2/timeseries-anomaly-investigations`

### `DatadogContracts21.V2.Trace`

- `get(traceId:_:)`: `GET /api/v2/trace/{traceId}`

### `DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests`

- `list(_:)`: `GET /api/v2/usage/admin/temporary-grant-requests`
- `get(requestId:)`: `GET /api/v2/usage/admin/temporary-grant-requests/{requestId}`
- `decision(requestId:_:)`: `POST /api/v2/usage/admin/temporary-grant-requests/{requestId}/decision`

### `DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Grant`

- `delete(requestId:)`: `DELETE /api/v2/usage/admin/temporary-grant-requests/{requestId}/grant`

### `DatadogContracts21.V2.Usage.BillingDimensionMapping`

- `list(_:)`: `GET /api/v2/usage/billing_dimension_mapping`

### `DatadogContracts21.V2.Usage.CostByOrg`

- `list(_:)`: `GET /api/v2/usage/cost_by_org`

### `DatadogContracts21.V2.Usage.EstimatedCost`

- `list(_:)`: `GET /api/v2/usage/estimated_cost`

### `DatadogContracts21.V2.Usage.HistoricalCost`

- `list(_:)`: `GET /api/v2/usage/historical_cost`

### `DatadogContracts21.V2.Usage.HourlyUsage`

- `list(_:)`: `GET /api/v2/usage/hourly_usage`

### `DatadogContracts21.V2.Usage.MonthlyResources`

- `list(_:)`: `GET /api/v2/usage/monthly_resources`

### `DatadogContracts21.V2.Usage.ProjectedCost`

- `list(_:)`: `GET /api/v2/usage/projected_cost`

### `DatadogContracts21.V2.Usage.Quotas`

- `get(quotaNamespace:_:)`: `GET /api/v2/usage/quotas/{quotaNamespace}`
- `update(quotaNamespace:_:_:)`: `POST /api/v2/usage/quotas/{quotaNamespace}`
- `get(quotaNamespace:id:_:)`: `GET /api/v2/usage/quotas/{quotaNamespace}/{id}`
- `update(quotaNamespace:id:_:_:)`: `PATCH /api/v2/usage/quotas/{quotaNamespace}/{id}`
- `delete(quotaNamespace:id:_:)`: `DELETE /api/v2/usage/quotas/{quotaNamespace}/{id}`

### `DatadogContracts21.V2.Usage.Quotas.Pending`

- `delete(quotaNamespace:id:_:)`: `DELETE /api/v2/usage/quotas/{quotaNamespace}/{id}/pending`

### `DatadogContracts21.V2.Usage.Summary.AvailableFields`

- `get()`: `GET /api/v2/usage/summary/available_fields`

### `DatadogContracts21.V2.Usage.TemporaryGrantRequests`

- `list(_:)`: `GET /api/v2/usage/temporary-grant-requests`
- `create(_:)`: `POST /api/v2/usage/temporary-grant-requests`
- `get(requestId:)`: `GET /api/v2/usage/temporary-grant-requests/{requestId}`
- `delete(requestId:)`: `DELETE /api/v2/usage/temporary-grant-requests/{requestId}`

### `DatadogContracts21.V2.Usage.UsageAttributionTypes`

- `get()`: `GET /api/v2/usage/usage-attribution-types`

### `DatadogContracts21.V2.UserAuthorizedClients`

- `list(_:)`: `GET /api/v2/user_authorized_clients`
- `get(userAuthorizedClientId:)`: `GET /api/v2/user_authorized_clients/{userAuthorizedClientId}`
- `delete(userAuthorizedClientId:)`: `DELETE /api/v2/user_authorized_clients/{userAuthorizedClientId}`

### `DatadogContracts21.V2.UserAuthorizedClients.Client`

- `delete(clientId:)`: `DELETE /api/v2/user_authorized_clients/client/{clientId}`

### `DatadogContracts21.V2.UserInvitations`

- `create(_:)`: `POST /api/v2/user_invitations`
- `get(userInvitationUuid:)`: `GET /api/v2/user_invitations/{userInvitationUuid}`

### `DatadogContracts21.V2.Users`

- `list(_:)`: `GET /api/v2/users`
- `create(_:)`: `POST /api/v2/users`
- `get(userId:)`: `GET /api/v2/users/{userId}`
- `update(userId:_:)`: `PATCH /api/v2/users/{userId}`
- `delete(userId:)`: `DELETE /api/v2/users/{userId}`

### `DatadogContracts21.V2.Users.IdentityProviders`

- `list(userId:)`: `GET /api/v2/users/{userId}/identity_providers`

### `DatadogContracts21.V2.Users.Invitations`

- `delete(userId:)`: `DELETE /api/v2/users/{userId}/invitations`

### `DatadogContracts21.V2.Users.Memberships`

- `list(userId:)`: `GET /api/v2/users/{userId}/memberships`

### `DatadogContracts21.V2.Users.Orgs`

- `list(userId:)`: `GET /api/v2/users/{userId}/orgs`

### `DatadogContracts21.V2.Users.Permissions`

- `list(userId:)`: `GET /api/v2/users/{userId}/permissions`

### `DatadogContracts21.V2.Users.Relationships.IdentityProviders`

- `update(userId:_:)`: `PATCH /api/v2/users/{userId}/relationships/identity_providers`

### `DatadogContracts21.V2.Validate`

- `callAsFunction()`: `GET /api/v2/validate`

### `DatadogContracts21.V2.ValidateKeys`

- `get()`: `GET /api/v2/validate_keys`

### `DatadogContracts21.V2.WebIntegrations.Accounts`

- `list(integrationName:)`: `GET /api/v2/web-integrations/{integrationName}/accounts`
- `create(integrationName:_:)`: `POST /api/v2/web-integrations/{integrationName}/accounts`
- `get(integrationName:accountId:)`: `GET /api/v2/web-integrations/{integrationName}/accounts/{accountId}`
- `update(integrationName:accountId:_:)`: `PATCH /api/v2/web-integrations/{integrationName}/accounts/{accountId}`
- `delete(integrationName:accountId:)`: `DELETE /api/v2/web-integrations/{integrationName}/accounts/{accountId}`

### `DatadogContracts21.V2.Widgets`

- `get(experienceType:_:)`: `GET /api/v2/widgets/{experienceType}`
- `update(experienceType:_:)`: `POST /api/v2/widgets/{experienceType}`
- `get(experienceType:uuid:)`: `GET /api/v2/widgets/{experienceType}/{uuid}`
- `replace(experienceType:uuid:_:)`: `PUT /api/v2/widgets/{experienceType}/{uuid}`
- `delete(experienceType:uuid:)`: `DELETE /api/v2/widgets/{experienceType}/{uuid}`

### `DatadogContracts21.V2.Wif.Aws.IntakeMapping`

- `list()`: `GET /api/v2/wif/aws/intake_mapping`
- `create(_:)`: `POST /api/v2/wif/aws/intake_mapping`
- `get(intakeMappingId:)`: `GET /api/v2/wif/aws/intake_mapping/{intakeMappingId}`
- `update(intakeMappingId:_:)`: `PATCH /api/v2/wif/aws/intake_mapping/{intakeMappingId}`
- `delete(intakeMappingId:)`: `DELETE /api/v2/wif/aws/intake_mapping/{intakeMappingId}`

### `DatadogContracts21.V2.Wif.Aws.PersonaMapping`

- `list()`: `GET /api/v2/wif/aws/persona_mapping`
- `create(_:)`: `POST /api/v2/wif/aws/persona_mapping`
- `get(personaMappingId:)`: `GET /api/v2/wif/aws/persona_mapping/{personaMappingId}`
- `delete(personaMappingId:)`: `DELETE /api/v2/wif/aws/persona_mapping/{personaMappingId}`

### `DatadogContracts21.V2.Wif.Github.IntakeMapping`

- `list()`: `GET /api/v2/wif/github/intake_mapping`
- `create(_:)`: `POST /api/v2/wif/github/intake_mapping`
- `get(intakeMappingId:)`: `GET /api/v2/wif/github/intake_mapping/{intakeMappingId}`
- `delete(intakeMappingId:)`: `DELETE /api/v2/wif/github/intake_mapping/{intakeMappingId}`

### `DatadogContracts21.V2.Wif.Github.PersonaMapping`

- `list()`: `GET /api/v2/wif/github/persona_mapping`
- `create(_:)`: `POST /api/v2/wif/github/persona_mapping`
- `get(personaMappingId:)`: `GET /api/v2/wif/github/persona_mapping/{personaMappingId}`
- `delete(personaMappingId:)`: `DELETE /api/v2/wif/github/persona_mapping/{personaMappingId}`

### `DatadogContracts21.V2.Wif.Oidc.IntakeMapping`

- `list()`: `GET /api/v2/wif/oidc/intake_mapping`
- `create(_:)`: `POST /api/v2/wif/oidc/intake_mapping`
- `get(intakeMappingId:)`: `GET /api/v2/wif/oidc/intake_mapping/{intakeMappingId}`
- `delete(intakeMappingId:)`: `DELETE /api/v2/wif/oidc/intake_mapping/{intakeMappingId}`

### `DatadogContracts21.V2.Wif.Oidc.PersonaMapping`

- `list()`: `GET /api/v2/wif/oidc/persona_mapping`
- `create(_:)`: `POST /api/v2/wif/oidc/persona_mapping`
- `get(personaMappingId:)`: `GET /api/v2/wif/oidc/persona_mapping/{personaMappingId}`
- `delete(personaMappingId:)`: `DELETE /api/v2/wif/oidc/persona_mapping/{personaMappingId}`

### `DatadogContracts21.V2.Wif.Oidc.Provider`

- `list()`: `GET /api/v2/wif/oidc/provider`
- `create(_:)`: `POST /api/v2/wif/oidc/provider`
- `get(providerId:)`: `GET /api/v2/wif/oidc/provider/{providerId}`
- `delete(providerId:)`: `DELETE /api/v2/wif/oidc/provider/{providerId}`

### `DatadogContracts21.V2.Wif.Terraform.PersonaMapping`

- `list()`: `GET /api/v2/wif/terraform/persona_mapping`
- `create(_:)`: `POST /api/v2/wif/terraform/persona_mapping`
- `get(personaMappingId:)`: `GET /api/v2/wif/terraform/persona_mapping/{personaMappingId}`
- `delete(personaMappingId:)`: `DELETE /api/v2/wif/terraform/persona_mapping/{personaMappingId}`

### `DatadogContracts21.V2.Workflows`

- `list(_:)`: `GET /api/v2/workflows`
- `create(_:)`: `POST /api/v2/workflows`
- `get(workflowId:)`: `GET /api/v2/workflows/{workflowId}`
- `update(workflowId:_:)`: `PATCH /api/v2/workflows/{workflowId}`
- `delete(workflowId:)`: `DELETE /api/v2/workflows/{workflowId}`

### `DatadogContracts21.V2.Workflows.Instances`

- `list(workflowId:_:)`: `GET /api/v2/workflows/{workflowId}/instances`
- `create(workflowId:_:)`: `POST /api/v2/workflows/{workflowId}/instances`
- `get(workflowId:instanceId:)`: `GET /api/v2/workflows/{workflowId}/instances/{instanceId}`

### `DatadogContracts21.V2.Workflows.Instances.Cancel`

- `replace(workflowId:instanceId:)`: `PUT /api/v2/workflows/{workflowId}/instances/{instanceId}/cancel`

### `DatadogContracts22.V1.ApiKey`

- `list()`: `GET /api/v1/api_key`
- `create(_:)`: `POST /api/v1/api_key`
- `get(key:)`: `GET /api/v1/api_key/{key}`
- `update(key:_:)`: `PUT /api/v1/api_key/{key}`
- `delete(key:)`: `DELETE /api/v1/api_key/{key}`

### `DatadogContracts22.V1.ApplicationKey`

- `list()`: `GET /api/v1/application_key`
- `create(_:)`: `POST /api/v1/application_key`
- `get(key:)`: `GET /api/v1/application_key/{key}`
- `update(key:_:)`: `PUT /api/v1/application_key/{key}`
- `delete(key:)`: `DELETE /api/v1/application_key/{key}`

### `DatadogContracts22.V1.CheckRun`

- `create(_:)`: `POST /api/v1/check_run`

### `DatadogContracts22.V1.Dashboard`

- `list(_:)`: `GET /api/v1/dashboard`
- `create(_:)`: `POST /api/v1/dashboard`
- `update(_:)`: `PATCH /api/v1/dashboard`
- `delete(_:)`: `DELETE /api/v1/dashboard`
- `get(dashboardId:)`: `GET /api/v1/dashboard/{dashboardId}`
- `replace(dashboardId:_:)`: `PUT /api/v1/dashboard/{dashboardId}`
- `delete(dashboardId:)`: `DELETE /api/v1/dashboard/{dashboardId}`

### `DatadogContracts22.V1.Dashboard.Lists.Manual`

- `list()`: `GET /api/v1/dashboard/lists/manual`
- `create(_:)`: `POST /api/v1/dashboard/lists/manual`
- `get(listId:)`: `GET /api/v1/dashboard/lists/manual/{listId}`
- `replace(listId:_:)`: `PUT /api/v1/dashboard/lists/manual/{listId}`
- `delete(listId:)`: `DELETE /api/v1/dashboard/lists/manual/{listId}`

### `DatadogContracts22.V1.Dashboard.Public`

- `create(_:)`: `POST /api/v1/dashboard/public`
- `get(token:)`: `GET /api/v1/dashboard/public/{token}`
- `update(token:_:)`: `PUT /api/v1/dashboard/public/{token}`
- `delete(token:)`: `DELETE /api/v1/dashboard/public/{token}`

### `DatadogContracts22.V1.Dashboard.Public.Invitation`

- `get(token:_:)`: `GET /api/v1/dashboard/public/{token}/invitation`
- `create(token:_:)`: `POST /api/v1/dashboard/public/{token}/invitation`
- `delete(token:_:)`: `DELETE /api/v1/dashboard/public/{token}/invitation`

### `DatadogContracts22.V1.DistributionPoints`

- `create(_:_:)`: `POST /api/v1/distribution_points`

### `DatadogContracts22.V1.Downtime`

- `list(_:)`: `GET /api/v1/downtime`
- `create(_:)`: `POST /api/v1/downtime`
- `get(downtimeId:)`: `GET /api/v1/downtime/{downtimeId}`
- `update(downtimeId:_:)`: `PUT /api/v1/downtime/{downtimeId}`
- `delete(downtimeId:)`: `DELETE /api/v1/downtime/{downtimeId}`

### `DatadogContracts22.V1.Downtime.Cancel.ByScope`

- `callAsFunction(_:)`: `POST /api/v1/downtime/cancel/by_scope`

### `DatadogContracts22.V1.Events`

- `list(_:)`: `GET /api/v1/events`
- `create(_:)`: `POST /api/v1/events`
- `get(eventId:)`: `GET /api/v1/events/{eventId}`

### `DatadogContracts22.V1.Graph.Snapshot`

- `get(_:)`: `GET /api/v1/graph/snapshot`

### `DatadogContracts22.V1.Host`

- `mute(hostName:_:)`: `POST /api/v1/host/{hostName}/mute`
- `unmute(hostName:)`: `POST /api/v1/host/{hostName}/unmute`

### `DatadogContracts22.V1.Hosts`

- `list(_:)`: `GET /api/v1/hosts`

### `DatadogContracts22.V1.Hosts.Totals`

- `get(_:)`: `GET /api/v1/hosts/totals`

### `DatadogContracts22.V1.Integration.Aws`

- `list(_:)`: `GET /api/v1/integration/aws`
- `create(_:)`: `POST /api/v1/integration/aws`
- `update(_:_:)`: `PUT /api/v1/integration/aws`
- `delete(_:)`: `DELETE /api/v1/integration/aws`

### `DatadogContracts22.V1.Integration.Aws.AvailableNamespaceRules`

- `list()`: `GET /api/v1/integration/aws/available_namespace_rules`

### `DatadogContracts22.V1.Integration.Aws.EventBridge`

- `list()`: `GET /api/v1/integration/aws/event_bridge`
- `create(_:)`: `POST /api/v1/integration/aws/event_bridge`
- `delete(_:)`: `DELETE /api/v1/integration/aws/event_bridge`

### `DatadogContracts22.V1.Integration.Aws.Filtering`

- `list(_:)`: `GET /api/v1/integration/aws/filtering`
- `create(_:)`: `POST /api/v1/integration/aws/filtering`
- `delete(_:)`: `DELETE /api/v1/integration/aws/filtering`

### `DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId`

- `update(_:)`: `PUT /api/v1/integration/aws/generate_new_external_id`

### `DatadogContracts22.V1.Integration.Aws.Logs`

- `list()`: `GET /api/v1/integration/aws/logs`
- `create(_:)`: `POST /api/v1/integration/aws/logs`
- `delete(_:)`: `DELETE /api/v1/integration/aws/logs`

### `DatadogContracts22.V1.Integration.Aws.Logs.CheckAsync`

- `callAsFunction(_:)`: `POST /api/v1/integration/aws/logs/check_async`

### `DatadogContracts22.V1.Integration.Aws.Logs.Services`

- `list()`: `GET /api/v1/integration/aws/logs/services`
- `create(_:)`: `POST /api/v1/integration/aws/logs/services`

### `DatadogContracts22.V1.Integration.Aws.Logs.ServicesAsync`

- `create(_:)`: `POST /api/v1/integration/aws/logs/services_async`

### `DatadogContracts22.V1.Integration.Azure`

- `list()`: `GET /api/v1/integration/azure`
- `create(_:)`: `POST /api/v1/integration/azure`
- `update(_:)`: `PUT /api/v1/integration/azure`
- `delete(_:)`: `DELETE /api/v1/integration/azure`

### `DatadogContracts22.V1.Integration.Azure.HostFilters`

- `create(_:)`: `POST /api/v1/integration/azure/host_filters`

### `DatadogContracts22.V1.Integration.Gcp`

- `list()`: `GET /api/v1/integration/gcp`
- `create(_:)`: `POST /api/v1/integration/gcp`
- `update(_:)`: `PUT /api/v1/integration/gcp`
- `delete(_:)`: `DELETE /api/v1/integration/gcp`

### `DatadogContracts22.V1.Integration.Pagerduty.Configuration.Services`

- `create(_:)`: `POST /api/v1/integration/pagerduty/configuration/services`
- `get(serviceName:)`: `GET /api/v1/integration/pagerduty/configuration/services/{serviceName}`
- `replace(serviceName:_:)`: `PUT /api/v1/integration/pagerduty/configuration/services/{serviceName}`
- `delete(serviceName:)`: `DELETE /api/v1/integration/pagerduty/configuration/services/{serviceName}`

### `DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels`

- `list(accountName:)`: `GET /api/v1/integration/slack/configuration/accounts/{accountName}/channels`
- `create(accountName:_:)`: `POST /api/v1/integration/slack/configuration/accounts/{accountName}/channels`
- `get(accountName:channelName:)`: `GET /api/v1/integration/slack/configuration/accounts/{accountName}/channels/{channelName}`
- `update(accountName:channelName:_:)`: `PATCH /api/v1/integration/slack/configuration/accounts/{accountName}/channels/{channelName}`
- `delete(accountName:channelName:)`: `DELETE /api/v1/integration/slack/configuration/accounts/{accountName}/channels/{channelName}`

### `DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables`

- `create(_:)`: `POST /api/v1/integration/webhooks/configuration/custom-variables`
- `get(customVariableName:)`: `GET /api/v1/integration/webhooks/configuration/custom-variables/{customVariableName}`
- `update(customVariableName:_:)`: `PUT /api/v1/integration/webhooks/configuration/custom-variables/{customVariableName}`
- `delete(customVariableName:)`: `DELETE /api/v1/integration/webhooks/configuration/custom-variables/{customVariableName}`

### `DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks`

- `create(_:)`: `POST /api/v1/integration/webhooks/configuration/webhooks`
- `get(webhookName:)`: `GET /api/v1/integration/webhooks/configuration/webhooks/{webhookName}`
- `update(webhookName:_:)`: `PUT /api/v1/integration/webhooks/configuration/webhooks/{webhookName}`
- `delete(webhookName:)`: `DELETE /api/v1/integration/webhooks/configuration/webhooks/{webhookName}`

### `DatadogContracts22.V1.LogsQueries.List`

- `callAsFunction(_:)`: `POST /api/v1/logs-queries/list`

### `DatadogContracts23.V1.Logs.Config.IndexOrder`

- `get()`: `GET /api/v1/logs/config/index-order`
- `replace(_:)`: `PUT /api/v1/logs/config/index-order`

### `DatadogContracts23.V1.Logs.Config.Indexes`

- `list()`: `GET /api/v1/logs/config/indexes`
- `create(_:)`: `POST /api/v1/logs/config/indexes`
- `get(name:)`: `GET /api/v1/logs/config/indexes/{name}`
- `replace(name:_:)`: `PUT /api/v1/logs/config/indexes/{name}`
- `delete(name:)`: `DELETE /api/v1/logs/config/indexes/{name}`

### `DatadogContracts23.V1.Logs.Config.PipelineOrder`

- `get()`: `GET /api/v1/logs/config/pipeline-order`
- `replace(_:)`: `PUT /api/v1/logs/config/pipeline-order`

### `DatadogContracts23.V1.Logs.Config.Pipelines`

- `list()`: `GET /api/v1/logs/config/pipelines`
- `create(_:)`: `POST /api/v1/logs/config/pipelines`
- `get(pipelineId:)`: `GET /api/v1/logs/config/pipelines/{pipelineId}`
- `replace(pipelineId:_:)`: `PUT /api/v1/logs/config/pipelines/{pipelineId}`
- `delete(pipelineId:)`: `DELETE /api/v1/logs/config/pipelines/{pipelineId}`

### `DatadogContracts23.V1.Metrics`

- `list(_:)`: `GET /api/v1/metrics`
- `get(metricName:)`: `GET /api/v1/metrics/{metricName}`
- `update(metricName:_:)`: `PUT /api/v1/metrics/{metricName}`

### `DatadogContracts23.V1.Monitor`

- `list(_:)`: `GET /api/v1/monitor`
- `create(_:)`: `POST /api/v1/monitor`
- `get(monitorId:_:)`: `GET /api/v1/monitor/{monitorId}`
- `update(monitorId:_:)`: `PUT /api/v1/monitor/{monitorId}`
- `delete(monitorId:_:)`: `DELETE /api/v1/monitor/{monitorId}`
- `validateMonitorId(monitorId:_:)`: `POST /api/v1/monitor/{monitorId}/validate`

### `DatadogContracts23.V1.Monitor.CanDelete`

- `get(_:)`: `GET /api/v1/monitor/can_delete`

### `DatadogContracts23.V1.Monitor.Downtimes`

- `list(monitorId:)`: `GET /api/v1/monitor/{monitorId}/downtimes`

### `DatadogContracts23.V1.Monitor.Groups.Search`

- `callAsFunction(_:)`: `GET /api/v1/monitor/groups/search`

### `DatadogContracts23.V1.Monitor.Search`

- `callAsFunction(_:)`: `GET /api/v1/monitor/search`

### `DatadogContracts23.V1.Monitor.Validate`

- `callAsFunction(_:)`: `POST /api/v1/monitor/validate`

### `DatadogContracts23.V1.Notebooks`

- `list(_:)`: `GET /api/v1/notebooks`
- `create(_:)`: `POST /api/v1/notebooks`
- `get(notebookId:)`: `GET /api/v1/notebooks/{notebookId}`
- `replace(notebookId:_:)`: `PUT /api/v1/notebooks/{notebookId}`
- `delete(notebookId:)`: `DELETE /api/v1/notebooks/{notebookId}`

### `DatadogContracts23.V1.Org`

- `list()`: `GET /api/v1/org`
- `create(_:)`: `POST /api/v1/org`
- `get(publicId:)`: `GET /api/v1/org/{publicId}`
- `update(publicId:_:)`: `PUT /api/v1/org/{publicId}`
- `downgrade(publicId:)`: `POST /api/v1/org/{publicId}/downgrade`
- `idpMetadata(publicId:_:)`: `POST /api/v1/org/{publicId}/idp_metadata`

### `DatadogContracts23.V1.Query`

- `get(_:)`: `GET /api/v1/query`

### `DatadogContracts23.V1.Search`

- `callAsFunction(_:)`: `GET /api/v1/search`

### `DatadogContracts23.V1.SecurityAnalytics.Signals.AddToIncident`

- `update(signalId:_:)`: `PATCH /api/v1/security_analytics/signals/{signalId}/add_to_incident`

### `DatadogContracts23.V1.SecurityAnalytics.Signals.Assignee`

- `update(signalId:_:)`: `PATCH /api/v1/security_analytics/signals/{signalId}/assignee`

### `DatadogContracts23.V1.SecurityAnalytics.Signals.State`

- `update(signalId:_:)`: `PATCH /api/v1/security_analytics/signals/{signalId}/state`

### `DatadogContracts23.V1.Series`

- `create(_:_:)`: `POST /api/v1/series`

### `DatadogContracts23.V1.Slo`

- `list(_:)`: `GET /api/v1/slo`
- `create(_:)`: `POST /api/v1/slo`
- `get(sloId:_:)`: `GET /api/v1/slo/{sloId}`
- `replace(sloId:_:)`: `PUT /api/v1/slo/{sloId}`
- `delete(sloId:_:)`: `DELETE /api/v1/slo/{sloId}`

### `DatadogContracts23.V1.Slo.BulkDelete`

- `callAsFunction(_:)`: `POST /api/v1/slo/bulk_delete`

### `DatadogContracts23.V1.Slo.CanDelete`

- `get(_:)`: `GET /api/v1/slo/can_delete`

### `DatadogContracts23.V1.Slo.Correction`

- `list(_:)`: `GET /api/v1/slo/correction`
- `create(_:)`: `POST /api/v1/slo/correction`
- `get(sloCorrectionId:)`: `GET /api/v1/slo/correction/{sloCorrectionId}`
- `update(sloCorrectionId:_:)`: `PATCH /api/v1/slo/correction/{sloCorrectionId}`
- `delete(sloCorrectionId:)`: `DELETE /api/v1/slo/correction/{sloCorrectionId}`

### `DatadogContracts23.V1.Slo.Corrections`

- `list(sloId:)`: `GET /api/v1/slo/{sloId}/corrections`

### `DatadogContracts23.V1.Slo.History`

- `get(sloId:_:)`: `GET /api/v1/slo/{sloId}/history`

### `DatadogContracts23.V1.Slo.Search`

- `callAsFunction(_:)`: `GET /api/v1/slo/search`

### `DatadogContracts23.V1.Synthetics.Ci.Batch`

- `get(batchId:)`: `GET /api/v1/synthetics/ci/batch/{batchId}`

### `DatadogContracts23.V1.Synthetics.Locations`

- `list()`: `GET /api/v1/synthetics/locations`

### `DatadogContracts23.V1.Synthetics.PrivateLocations`

- `create(_:)`: `POST /api/v1/synthetics/private-locations`
- `get(locationId:)`: `GET /api/v1/synthetics/private-locations/{locationId}`
- `replace(locationId:_:)`: `PUT /api/v1/synthetics/private-locations/{locationId}`
- `delete(locationId:)`: `DELETE /api/v1/synthetics/private-locations/{locationId}`

### `DatadogContracts23.V1.Synthetics.Settings.DefaultLocations`

- `list()`: `GET /api/v1/synthetics/settings/default_locations`

### `DatadogContracts23.V1.Synthetics.Tests`

- `list(_:)`: `GET /api/v1/synthetics/tests`
- `get(publicId:)`: `GET /api/v1/synthetics/tests/{publicId}`
- `update(publicId:_:)`: `PATCH /api/v1/synthetics/tests/{publicId}`

### `DatadogContracts23.V1.Synthetics.Tests.Api`

- `create(_:)`: `POST /api/v1/synthetics/tests/api`
- `get(publicId:)`: `GET /api/v1/synthetics/tests/api/{publicId}`
- `replace(publicId:_:)`: `PUT /api/v1/synthetics/tests/api/{publicId}`

### `DatadogContracts23.V1.Synthetics.Tests.Browser`

- `create(_:)`: `POST /api/v1/synthetics/tests/browser`
- `get(publicId:)`: `GET /api/v1/synthetics/tests/browser/{publicId}`
- `replace(publicId:_:)`: `PUT /api/v1/synthetics/tests/browser/{publicId}`

### `DatadogContracts23.V1.Synthetics.Tests.Browser.Results`

- `get(publicId:_:)`: `GET /api/v1/synthetics/tests/browser/{publicId}/results`
- `get(publicId:resultId:)`: `GET /api/v1/synthetics/tests/browser/{publicId}/results/{resultId}`

### `DatadogContracts23.V1.Synthetics.Tests.Delete`

- `callAsFunction(_:)`: `POST /api/v1/synthetics/tests/delete`

### `DatadogContracts23.V1.Synthetics.Tests.Mobile`

- `create(_:)`: `POST /api/v1/synthetics/tests/mobile`
- `get(publicId:)`: `GET /api/v1/synthetics/tests/mobile/{publicId}`
- `replace(publicId:_:)`: `PUT /api/v1/synthetics/tests/mobile/{publicId}`

### `DatadogContracts23.V1.Synthetics.Tests.Results`

- `get(publicId:_:)`: `GET /api/v1/synthetics/tests/{publicId}/results`
- `get(publicId:resultId:)`: `GET /api/v1/synthetics/tests/{publicId}/results/{resultId}`

### `DatadogContracts23.V1.Synthetics.Tests.Search`

- `callAsFunction(_:)`: `GET /api/v1/synthetics/tests/search`

### `DatadogContracts23.V1.Synthetics.Tests.Status`

- `update(publicId:_:)`: `PUT /api/v1/synthetics/tests/{publicId}/status`

### `DatadogContracts23.V1.Synthetics.Tests.Trigger`

- `callAsFunction(_:)`: `POST /api/v1/synthetics/tests/trigger`

### `DatadogContracts23.V1.Synthetics.Tests.Trigger.Ci`

- `create(_:)`: `POST /api/v1/synthetics/tests/trigger/ci`

### `DatadogContracts23.V1.Synthetics.Tests.Uptimes`

- `create(_:)`: `POST /api/v1/synthetics/tests/uptimes`

### `DatadogContracts23.V1.Synthetics.Variables`

- `list()`: `GET /api/v1/synthetics/variables`
- `create(_:)`: `POST /api/v1/synthetics/variables`
- `get(variableId:)`: `GET /api/v1/synthetics/variables/{variableId}`
- `update(variableId:_:)`: `PUT /api/v1/synthetics/variables/{variableId}`
- `delete(variableId:)`: `DELETE /api/v1/synthetics/variables/{variableId}`

### `DatadogContracts24.V1.Input`

- `create(_:_:_:)`: `POST //http-intake.logs.{site}/v1/input`
- `createLogplex(_:_:_:)`: `POST //http-intake.logs.{site}/v1/input`
- `createText(_:_:_:)`: `POST //http-intake.logs.{site}/v1/input`

### `DatadogContracts24.V1.Tags.Hosts`

- `list(_:)`: `GET /api/v1/tags/hosts`
- `get(hostName:_:)`: `GET /api/v1/tags/hosts/{hostName}`
- `update(hostName:_:_:)`: `POST /api/v1/tags/hosts/{hostName}`
- `replace(hostName:_:_:)`: `PUT /api/v1/tags/hosts/{hostName}`
- `delete(hostName:_:)`: `DELETE /api/v1/tags/hosts/{hostName}`

### `DatadogContracts24.V1.Usage.BillableSummary`

- `get(_:)`: `GET /api/v1/usage/billable-summary`

### `DatadogContracts24.V1.Usage.HourlyAttribution`

- `get(_:)`: `GET /api/v1/usage/hourly-attribution`

### `DatadogContracts24.V1.Usage.LogsByIndex`

- `get(_:)`: `GET /api/v1/usage/logs_by_index`

### `DatadogContracts24.V1.Usage.MonthlyAttribution`

- `get(_:)`: `GET /api/v1/usage/monthly-attribution`

### `DatadogContracts24.V1.Usage.Summary`

- `get(_:)`: `GET /api/v1/usage/summary`

### `DatadogContracts24.V1.Usage.TopAvgMetrics`

- `get(_:)`: `GET /api/v1/usage/top_avg_metrics`

### `DatadogContracts24.V1.User`

- `list()`: `GET /api/v1/user`
- `create(_:)`: `POST /api/v1/user`
- `get(userHandle:)`: `GET /api/v1/user/{userHandle}`
- `update(userHandle:_:)`: `PUT /api/v1/user/{userHandle}`
- `delete(userHandle:)`: `DELETE /api/v1/user/{userHandle}`

### `DatadogContracts24.V1.Validate`

- `callAsFunction()`: `GET /api/v1/validate`

### `DatadogContracts3.V2.Actions.AppKeyRegistrations`

- `list(_:)`: `GET /api/v2/actions/app_key_registrations`
- `get(appKeyId:)`: `GET /api/v2/actions/app_key_registrations/{appKeyId}`
- `replace(appKeyId:)`: `PUT /api/v2/actions/app_key_registrations/{appKeyId}`
- `delete(appKeyId:)`: `DELETE /api/v2/actions/app_key_registrations/{appKeyId}`

### `DatadogContracts3.V2.Actions.Connections`

- `create(_:)`: `POST /api/v2/actions/connections`
- `get(connectionId:)`: `GET /api/v2/actions/connections/{connectionId}`
- `update(connectionId:_:)`: `PATCH /api/v2/actions/connections/{connectionId}`
- `delete(connectionId:)`: `DELETE /api/v2/actions/connections/{connectionId}`

### `DatadogContracts3.V2.Actions.ExecutionPolicies`

- `list(_:)`: `GET /api/v2/actions/execution-policies`
- `create(_:)`: `POST /api/v2/actions/execution-policies`
- `get(policyId:)`: `GET /api/v2/actions/execution-policies/{policyId}`
- `replace(policyId:_:)`: `PUT /api/v2/actions/execution-policies/{policyId}`
- `delete(policyId:)`: `DELETE /api/v2/actions/execution-policies/{policyId}`

### `DatadogContracts3.V2.ActionsDatastores`

- `list()`: `GET /api/v2/actions-datastores`
- `create(_:)`: `POST /api/v2/actions-datastores`
- `get(datastoreId:)`: `GET /api/v2/actions-datastores/{datastoreId}`
- `update(datastoreId:_:)`: `PATCH /api/v2/actions-datastores/{datastoreId}`
- `delete(datastoreId:)`: `DELETE /api/v2/actions-datastores/{datastoreId}`

### `DatadogContracts3.V2.ActionsDatastores.Items`

- `list(datastoreId:_:)`: `GET /api/v2/actions-datastores/{datastoreId}/items`
- `update(datastoreId:_:)`: `PATCH /api/v2/actions-datastores/{datastoreId}/items`
- `delete(datastoreId:_:)`: `DELETE /api/v2/actions-datastores/{datastoreId}/items`

### `DatadogContracts3.V2.ActionsDatastores.Items.Bulk`

- `create(datastoreId:_:)`: `POST /api/v2/actions-datastores/{datastoreId}/items/bulk`
- `delete(datastoreId:_:)`: `DELETE /api/v2/actions-datastores/{datastoreId}/items/bulk`

### `DatadogContracts3.V2.Agenthealth.Hosts.Issues`

- `list(resourceId:_:)`: `GET /api/v2/agenthealth/hosts/{resourceId}/issues`

### `DatadogContracts3.V2.Agenthealth.Issues`

- `list(_:)`: `GET /api/v2/agenthealth/issues`
- `get(issueId:)`: `GET /api/v2/agenthealth/issues/{issueId}`

### `DatadogContracts3.V2.AgentlessScanning.Accounts.Aws`

- `list()`: `GET /api/v2/agentless_scanning/accounts/aws`
- `create(_:)`: `POST /api/v2/agentless_scanning/accounts/aws`
- `get(accountId:)`: `GET /api/v2/agentless_scanning/accounts/aws/{accountId}`
- `update(accountId:_:)`: `PATCH /api/v2/agentless_scanning/accounts/aws/{accountId}`
- `delete(accountId:)`: `DELETE /api/v2/agentless_scanning/accounts/aws/{accountId}`

### `DatadogContracts3.V2.AgentlessScanning.Accounts.Azure`

- `list()`: `GET /api/v2/agentless_scanning/accounts/azure`
- `create(_:)`: `POST /api/v2/agentless_scanning/accounts/azure`
- `get(subscriptionId:)`: `GET /api/v2/agentless_scanning/accounts/azure/{subscriptionId}`
- `update(subscriptionId:_:)`: `PATCH /api/v2/agentless_scanning/accounts/azure/{subscriptionId}`
- `delete(subscriptionId:)`: `DELETE /api/v2/agentless_scanning/accounts/azure/{subscriptionId}`

### `DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp`

- `list()`: `GET /api/v2/agentless_scanning/accounts/gcp`
- `create(_:)`: `POST /api/v2/agentless_scanning/accounts/gcp`
- `get(projectId:)`: `GET /api/v2/agentless_scanning/accounts/gcp/{projectId}`
- `update(projectId:_:)`: `PATCH /api/v2/agentless_scanning/accounts/gcp/{projectId}`
- `delete(projectId:)`: `DELETE /api/v2/agentless_scanning/accounts/gcp/{projectId}`

### `DatadogContracts3.V2.AgentlessScanning.Ondemand.Aws`

- `list()`: `GET /api/v2/agentless_scanning/ondemand/aws`
- `create(_:)`: `POST /api/v2/agentless_scanning/ondemand/aws`
- `get(taskId:)`: `GET /api/v2/agentless_scanning/ondemand/aws/{taskId}`

### `DatadogContracts3.V2.AiGuard.Evaluate`

- `callAsFunction(_:)`: `POST /api/v2/ai-guard/evaluate`

### `DatadogContracts3.V2.AiImpact.UserActivity`

- `create(_:)`: `POST /api/v2/ai_impact/user_activity`

### `DatadogContracts3.V2.Annotation`

- `list(_:)`: `GET /api/v2/annotation`
- `create(_:)`: `POST /api/v2/annotation`
- `replace(annotationId:_:)`: `PUT /api/v2/annotation/{annotationId}`
- `delete(annotationId:)`: `DELETE /api/v2/annotation/{annotationId}`

### `DatadogContracts3.V2.Annotation.Page`

- `get(pageId:_:)`: `GET /api/v2/annotation/page/{pageId}`

### `DatadogContracts3.V2.AnonymizeUsers`

- `replace(_:)`: `PUT /api/v2/anonymize_users`

### `DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge`

- `get()`: `GET /api/v2/security_monitoring/security_agent/global_knowledge`
- `replace(_:)`: `PUT /api/v2/security_monitoring/security_agent/global_knowledge`

### `DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations`

- `list(_:)`: `GET /api/v2/security_monitoring/security_agent/investigations`
- `create(_:)`: `POST /api/v2/security_monitoring/security_agent/investigations`
- `get(investigationId:_:)`: `GET /api/v2/security_monitoring/security_agent/investigations/{investigationId}`

### `DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Count`

- `get(_:)`: `GET /api/v2/security_monitoring/security_agent/investigations/count`

### `DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy`

- `get()`: `GET /api/v2/security_monitoring/security_agent/outreach_policy`
- `replace(_:)`: `PUT /api/v2/security_monitoring/security_agent/outreach_policy`

### `DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains`

- `create(_:)`: `POST /api/v2/security_monitoring/security_agent/outreach_policy/allowed_domains`
- `delete(domain:)`: `DELETE /api/v2/security_monitoring/security_agent/outreach_policy/allowed_domains/{domain}`

### `DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules`

- `create(_:)`: `POST /api/v2/security_monitoring/security_agent/outreach_policy/rules`

### `DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge`

- `list(_:)`: `GET /api/v2/security_monitoring/security_agent/situational_knowledge`
- `create(_:)`: `POST /api/v2/security_monitoring/security_agent/situational_knowledge`
- `get(knowledgeId:)`: `GET /api/v2/security_monitoring/security_agent/situational_knowledge/{knowledgeId}`
- `replace(knowledgeId:_:)`: `PUT /api/v2/security_monitoring/security_agent/situational_knowledge/{knowledgeId}`
- `delete(knowledgeId:)`: `DELETE /api/v2/security_monitoring/security_agent/situational_knowledge/{knowledgeId}`

### `DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills`

- `list(_:)`: `GET /api/v2/security_monitoring/security_agent/skills`
- `create(_:)`: `POST /api/v2/security_monitoring/security_agent/skills`
- `get(knowledgeId:)`: `GET /api/v2/security_monitoring/security_agent/skills/{knowledgeId}`
- `replace(knowledgeId:_:)`: `PUT /api/v2/security_monitoring/security_agent/skills/{knowledgeId}`
- `delete(knowledgeId:)`: `DELETE /api/v2/security_monitoring/security_agent/skills/{knowledgeId}`

### `DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies`

- `list(_:)`: `GET /api/v2/security_monitoring/signal_grouping/strategies`
- `create(_:)`: `POST /api/v2/security_monitoring/signal_grouping/strategies`
- `get(strategyId:)`: `GET /api/v2/security_monitoring/signal_grouping/strategies/{strategyId}`
- `update(strategyId:_:)`: `PATCH /api/v2/security_monitoring/signal_grouping/strategies/{strategyId}`
- `delete(strategyId:_:)`: `DELETE /api/v2/security_monitoring/signal_grouping/strategies/{strategyId}`

### `DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration`

- `get(strategyId:)`: `GET /api/v2/security_monitoring/signal_grouping/strategies/{strategyId}/configuration`
- `replace(strategyId:_:)`: `PUT /api/v2/security_monitoring/signal_grouping/strategies/{strategyId}/configuration`
- `delete(strategyId:_:)`: `DELETE /api/v2/security_monitoring/signal_grouping/strategies/{strategyId}/configuration`

### `DatadogContracts3.V2.SecurityMonitoring.Signals`

- `list(_:)`: `GET /api/v2/security_monitoring/signals`
- `get(signalId:)`: `GET /api/v2/security_monitoring/signals/{signalId}`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.Assignee`

- `update(signalId:_:)`: `PATCH /api/v2/security_monitoring/signals/{signalId}/assignee`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.Assignee`

- `update(_:)`: `PATCH /api/v2/security_monitoring/signals/bulk/assignee`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.State`

- `update(_:)`: `PATCH /api/v2/security_monitoring/signals/bulk/state`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.Update`

- `update(_:)`: `PATCH /api/v2/security_monitoring/signals/bulk/update`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.Entities`

- `get(signalId:_:)`: `GET /api/v2/security_monitoring/signals/{signalId}/entities`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.Incidents`

- `update(signalId:_:)`: `PATCH /api/v2/security_monitoring/signals/{signalId}/incidents`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.InvestigationQueries`

- `list(signalId:)`: `GET /api/v2/security_monitoring/signals/{signalId}/investigation_queries`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.Search`

- `callAsFunction(_:)`: `POST /api/v2/security_monitoring/signals/search`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.State`

- `update(signalId:_:)`: `PATCH /api/v2/security_monitoring/signals/{signalId}/state`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.SuggestedActions`

- `list(signalId:)`: `GET /api/v2/security_monitoring/signals/{signalId}/suggested_actions`

### `DatadogContracts3.V2.SecurityMonitoring.Signals.Update`

- `update(signalId:_:)`: `PATCH /api/v2/security_monitoring/signals/{signalId}/update`

### `DatadogContracts3.V2.SecurityMonitoring.Terraform`

- `bulk(resourceType:_:)`: `POST /api/v2/security_monitoring/terraform/{resourceType}/bulk`
- `convert(resourceType:_:)`: `POST /api/v2/security_monitoring/terraform/{resourceType}/convert`
- `get(resourceType:resourceId:)`: `GET /api/v2/security_monitoring/terraform/{resourceType}/{resourceId}`

### `DatadogContracts4.V2.ApiKeys`

- `list(_:)`: `GET /api/v2/api_keys`
- `create(_:)`: `POST /api/v2/api_keys`
- `get(apiKeyId:_:)`: `GET /api/v2/api_keys/{apiKeyId}`
- `update(apiKeyId:_:)`: `PATCH /api/v2/api_keys/{apiKeyId}`
- `delete(apiKeyId:)`: `DELETE /api/v2/api_keys/{apiKeyId}`

### `DatadogContracts4.V2.Apicatalog.Api`

- `list(_:)`: `GET /api/v2/apicatalog/api`
- `delete(id:)`: `DELETE /api/v2/apicatalog/api/{id}`

### `DatadogContracts4.V2.Apicatalog.Api.Openapi`

- `get(id:)`: `GET /api/v2/apicatalog/api/{id}/openapi`
- `replace(id:_:)`: `PUT /api/v2/apicatalog/api/{id}/openapi`

### `DatadogContracts4.V2.Apicatalog.Openapi`

- `create(_:)`: `POST /api/v2/apicatalog/openapi`

### `DatadogContracts4.V2.Apm.Config.Metrics`

- `list()`: `GET /api/v2/apm/config/metrics`
- `create(_:)`: `POST /api/v2/apm/config/metrics`
- `get(metricId:)`: `GET /api/v2/apm/config/metrics/{metricId}`
- `update(metricId:_:)`: `PATCH /api/v2/apm/config/metrics/{metricId}`
- `delete(metricId:)`: `DELETE /api/v2/apm/config/metrics/{metricId}`

### `DatadogContracts4.V2.Apm.Config.RetentionFilters`

- `list()`: `GET /api/v2/apm/config/retention-filters`
- `create(_:)`: `POST /api/v2/apm/config/retention-filters`
- `get(filterId:)`: `GET /api/v2/apm/config/retention-filters/{filterId}`
- `replace(filterId:_:)`: `PUT /api/v2/apm/config/retention-filters/{filterId}`
- `delete(filterId:)`: `DELETE /api/v2/apm/config/retention-filters/{filterId}`

### `DatadogContracts4.V2.Apm.Config.RetentionFiltersExecutionOrder`

- `replace(_:)`: `PUT /api/v2/apm/config/retention-filters-execution-order`

### `DatadogContracts4.V2.Apm.Services`

- `get(_:)`: `GET /api/v2/apm/services`

### `DatadogContracts4.V2.AppBuilder.Apps`

- `list(_:)`: `GET /api/v2/app-builder/apps`
- `create(_:)`: `POST /api/v2/app-builder/apps`
- `delete(_:)`: `DELETE /api/v2/app-builder/apps`
- `get(appId:_:)`: `GET /api/v2/app-builder/apps/{appId}`
- `update(appId:_:)`: `PATCH /api/v2/app-builder/apps/{appId}`
- `delete(appId:)`: `DELETE /api/v2/app-builder/apps/{appId}`
- `publishRequest(appId:_:)`: `POST /api/v2/app-builder/apps/{appId}/publish-request`
- `revert(appId:_:)`: `POST /api/v2/app-builder/apps/{appId}/revert`

### `DatadogContracts4.V2.AppBuilder.Apps.Deployment`

- `create(appId:)`: `POST /api/v2/app-builder/apps/{appId}/deployment`
- `delete(appId:)`: `DELETE /api/v2/app-builder/apps/{appId}/deployment`

### `DatadogContracts4.V2.AppBuilder.Apps.Favorite`

- `update(appId:_:)`: `PATCH /api/v2/app-builder/apps/{appId}/favorite`

### `DatadogContracts4.V2.AppBuilder.Apps.ProtectionLevel`

- `update(appId:_:)`: `PATCH /api/v2/app-builder/apps/{appId}/protection-level`

### `DatadogContracts4.V2.AppBuilder.Apps.SelfService`

- `update(appId:_:)`: `PATCH /api/v2/app-builder/apps/{appId}/self-service`

### `DatadogContracts4.V2.AppBuilder.Apps.Tags`

- `update(appId:_:)`: `PATCH /api/v2/app-builder/apps/{appId}/tags`

### `DatadogContracts4.V2.AppBuilder.Apps.VersionName`

- `update(appId:_:_:)`: `PATCH /api/v2/app-builder/apps/{appId}/version-name`

### `DatadogContracts4.V2.AppBuilder.Apps.Versions`

- `list(appId:_:)`: `GET /api/v2/app-builder/apps/{appId}/versions`

### `DatadogContracts4.V2.AppBuilder.Blueprint`

- `get(blueprintId:)`: `GET /api/v2/app-builder/blueprint/{blueprintId}`

### `DatadogContracts4.V2.AppBuilder.Blueprints`

- `list(_:)`: `GET /api/v2/app-builder/blueprints`

### `DatadogContracts4.V2.AppBuilder.Blueprints.IntegrationId`

- `get(integrationId:)`: `GET /api/v2/app-builder/blueprints/integration-id/{integrationId}`

### `DatadogContracts4.V2.AppBuilder.Blueprints.Slugs`

- `get(slugs:)`: `GET /api/v2/app-builder/blueprints/slugs/{slugs}`

### `DatadogContracts4.V2.AppBuilder.Tags`

- `list()`: `GET /api/v2/app-builder/tags`

### `DatadogContracts4.V2.ApplicationKeys`

- `list(_:)`: `GET /api/v2/application_keys`
- `get(appKeyId:_:)`: `GET /api/v2/application_keys/{appKeyId}`
- `update(appKeyId:_:)`: `PATCH /api/v2/application_keys/{appKeyId}`
- `delete(appKeyId:)`: `DELETE /api/v2/application_keys/{appKeyId}`

### `DatadogContracts4.V2.Audit.Events`

- `list(_:)`: `GET /api/v2/audit/events`

### `DatadogContracts4.V2.Audit.Events.Search`

- `callAsFunction(_:)`: `POST /api/v2/audit/events/search`

### `DatadogContracts4.V2.AuthnMappings`

- `list(_:)`: `GET /api/v2/authn_mappings`
- `create(_:)`: `POST /api/v2/authn_mappings`
- `get(authnMappingId:)`: `GET /api/v2/authn_mappings/{authnMappingId}`
- `update(authnMappingId:_:)`: `PATCH /api/v2/authn_mappings/{authnMappingId}`
- `delete(authnMappingId:)`: `DELETE /api/v2/authn_mappings/{authnMappingId}`

### `DatadogContracts4.V2.BitsAi.Investigations`

- `list(_:)`: `GET /api/v2/bits-ai/investigations`
- `create(_:)`: `POST /api/v2/bits-ai/investigations`
- `get(id:)`: `GET /api/v2/bits-ai/investigations/{id}`

### `DatadogContracts4.V2.Budgets`

- `list()`: `GET /api/v2/budgets`
- `create(_:)`: `POST /api/v2/budgets`
- `get(id:)`: `GET /api/v2/budgets/{id}`
- `update(id:_:)`: `PATCH /api/v2/budgets/{id}`
- `delete(id:)`: `DELETE /api/v2/budgets/{id}`

### `DatadogContracts4.V2.Budgets.CurrentPeriod`

- `get(id:)`: `GET /api/v2/budgets/{id}/current-period`

### `DatadogContracts4.V2.Budgets.Instances`

- `list(id:_:)`: `GET /api/v2/budgets/{id}/instances`

### `DatadogContracts4.V2.Budgets.Instances.Capacity`

- `create(id:_:)`: `POST /api/v2/budgets/{id}/instances/capacity`

### `DatadogContracts4.V2.Budgets.Instances.Dimensions`

- `list(id:_:)`: `GET /api/v2/budgets/{id}/instances/dimensions`

### `DatadogContracts4.V2.Budgets.Instances.Reset`

- `callAsFunction(id:_:)`: `POST /api/v2/budgets/{id}/instances/reset`

### `DatadogContracts4.V2.Budgets.Instances.Summary`

- `get(id:_:)`: `GET /api/v2/budgets/{id}/instances/summary`

### `DatadogContracts5.V2.CasesValue`

- `list(_:)`: `GET /api/v2/cases`
- `create(_:)`: `POST /api/v2/cases`
- `get(caseId:)`: `GET /api/v2/cases/{caseId}`
- `archive(caseId:_:)`: `POST /api/v2/cases/{caseId}/archive`
- `assign(caseId:_:)`: `POST /api/v2/cases/{caseId}/assign`
- `attributes(caseId:_:)`: `POST /api/v2/cases/{caseId}/attributes`
- `description(caseId:_:)`: `POST /api/v2/cases/{caseId}/description`
- `dueDate(caseId:_:)`: `POST /api/v2/cases/{caseId}/due_date`
- `priority(caseId:_:)`: `POST /api/v2/cases/{caseId}/priority`
- `resolvedReason(caseId:_:)`: `POST /api/v2/cases/{caseId}/resolved_reason`
- `status(caseId:_:)`: `POST /api/v2/cases/{caseId}/status`
- `title(caseId:_:)`: `POST /api/v2/cases/{caseId}/title`
- `unarchive(caseId:_:)`: `POST /api/v2/cases/{caseId}/unarchive`
- `unassign(caseId:_:)`: `POST /api/v2/cases/{caseId}/unassign`

### `DatadogContracts5.V2.CasesValue.Aggregate`

- `callAsFunction(_:_:)`: `POST /api/v2/cases/aggregate`

### `DatadogContracts5.V2.CasesValue.Bulk`

- `create(_:)`: `POST /api/v2/cases/bulk`

### `DatadogContracts5.V2.CasesValue.Comment`

- `create(caseId:_:)`: `POST /api/v2/cases/{caseId}/comment`
- `replace(caseId:cellId:_:)`: `PUT /api/v2/cases/{caseId}/comment/{cellId}`
- `delete(caseId:cellId:)`: `DELETE /api/v2/cases/{caseId}/comment/{cellId}`

### `DatadogContracts5.V2.CasesValue.Count`

- `get(_:)`: `GET /api/v2/cases/count`

### `DatadogContracts5.V2.CasesValue.CustomAttributes`

- `update(caseId:customAttributeKey:_:)`: `POST /api/v2/cases/{caseId}/custom_attributes/{customAttributeKey}`
- `delete(caseId:customAttributeKey:)`: `DELETE /api/v2/cases/{caseId}/custom_attributes/{customAttributeKey}`

### `DatadogContracts5.V2.CasesValue.Insights`

- `replace(caseId:_:)`: `PUT /api/v2/cases/{caseId}/insights`
- `delete(caseId:_:)`: `DELETE /api/v2/cases/{caseId}/insights`

### `DatadogContracts5.V2.CasesValue.Link`

- `list(_:)`: `GET /api/v2/cases/link`
- `create(_:)`: `POST /api/v2/cases/link`
- `delete(linkId:)`: `DELETE /api/v2/cases/link/{linkId}`

### `DatadogContracts5.V2.CasesValue.Projects`

- `list()`: `GET /api/v2/cases/projects`
- `create(_:)`: `POST /api/v2/cases/projects`
- `get(projectId:)`: `GET /api/v2/cases/projects/{projectId}`
- `update(projectId:_:)`: `PATCH /api/v2/cases/projects/{projectId}`
- `delete(projectId:)`: `DELETE /api/v2/cases/projects/{projectId}`

### `DatadogContracts5.V2.CasesValue.Projects.Favorites`

- `list()`: `GET /api/v2/cases/projects/favorites`
- `create(projectId:)`: `POST /api/v2/cases/projects/{projectId}/favorites`
- `delete(projectId:)`: `DELETE /api/v2/cases/projects/{projectId}/favorites`

### `DatadogContracts5.V2.CasesValue.Projects.NotificationRules`

- `list(projectId:)`: `GET /api/v2/cases/projects/{projectId}/notification_rules`
- `create(projectId:_:)`: `POST /api/v2/cases/projects/{projectId}/notification_rules`
- `update(projectId:notificationRuleId:_:)`: `PUT /api/v2/cases/projects/{projectId}/notification_rules/{notificationRuleId}`
- `delete(projectId:notificationRuleId:)`: `DELETE /api/v2/cases/projects/{projectId}/notification_rules/{notificationRuleId}`

### `DatadogContracts5.V2.CasesValue.Projects.Rules`

- `list(projectId:)`: `GET /api/v2/cases/projects/{projectId}/rules`
- `create(projectId:_:)`: `POST /api/v2/cases/projects/{projectId}/rules`
- `get(projectId:ruleId:)`: `GET /api/v2/cases/projects/{projectId}/rules/{ruleId}`
- `replace(projectId:ruleId:_:)`: `PUT /api/v2/cases/projects/{projectId}/rules/{ruleId}`
- `delete(projectId:ruleId:)`: `DELETE /api/v2/cases/projects/{projectId}/rules/{ruleId}`
- `disable(projectId:ruleId:)`: `POST /api/v2/cases/projects/{projectId}/rules/{ruleId}/disable`
- `enable(projectId:ruleId:)`: `POST /api/v2/cases/projects/{projectId}/rules/{ruleId}/enable`

### `DatadogContracts5.V2.CasesValue.Relationships.Incidents`

- `create(caseId:_:)`: `POST /api/v2/cases/{caseId}/relationships/incidents`

### `DatadogContracts5.V2.CasesValue.Relationships.JiraIssues`

- `create(caseId:_:)`: `POST /api/v2/cases/{caseId}/relationships/jira_issues`
- `update(caseId:_:)`: `PATCH /api/v2/cases/{caseId}/relationships/jira_issues`
- `delete(caseId:)`: `DELETE /api/v2/cases/{caseId}/relationships/jira_issues`

### `DatadogContracts5.V2.CasesValue.Relationships.Notebook`

- `create(caseId:_:)`: `POST /api/v2/cases/{caseId}/relationships/notebook`

### `DatadogContracts5.V2.CasesValue.Relationships.Project`

- `update(caseId:_:)`: `PATCH /api/v2/cases/{caseId}/relationships/project`

### `DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets`

- `create(caseId:_:)`: `POST /api/v2/cases/{caseId}/relationships/servicenow_tickets`

### `DatadogContracts5.V2.CasesValue.Timelines`

- `list(caseId:_:)`: `GET /api/v2/cases/{caseId}/timelines`

### `DatadogContracts5.V2.CasesValue.Types`

- `list()`: `GET /api/v2/cases/types`
- `create(_:)`: `POST /api/v2/cases/types`
- `replace(caseTypeId:_:)`: `PUT /api/v2/cases/types/{caseTypeId}`
- `delete(caseTypeId:)`: `DELETE /api/v2/cases/types/{caseTypeId}`

### `DatadogContracts5.V2.CasesValue.Types.CustomAttributes`

- `list()`: `GET /api/v2/cases/types/custom_attributes`
- `list(caseTypeId:)`: `GET /api/v2/cases/types/{caseTypeId}/custom_attributes`
- `create(caseTypeId:_:)`: `POST /api/v2/cases/types/{caseTypeId}/custom_attributes`
- `update(caseTypeId:customAttributeId:_:)`: `PUT /api/v2/cases/types/{caseTypeId}/custom_attributes/{customAttributeId}`
- `delete(caseTypeId:customAttributeId:)`: `DELETE /api/v2/cases/types/{caseTypeId}/custom_attributes/{customAttributeId}`

### `DatadogContracts5.V2.CasesValue.Views`

- `list(_:)`: `GET /api/v2/cases/views`
- `create(_:)`: `POST /api/v2/cases/views`
- `get(viewId:)`: `GET /api/v2/cases/views/{viewId}`
- `update(viewId:_:)`: `PUT /api/v2/cases/views/{viewId}`
- `delete(viewId:)`: `DELETE /api/v2/cases/views/{viewId}`

### `DatadogContracts5.V2.CasesValue.Watchers`

- `list(caseId:)`: `GET /api/v2/cases/{caseId}/watchers`
- `update(caseId:userUuid:)`: `POST /api/v2/cases/{caseId}/watchers/{userUuid}`
- `delete(caseId:userUuid:)`: `DELETE /api/v2/cases/{caseId}/watchers/{userUuid}`

### `DatadogContracts5.V2.Catalog.Entity`

- `list(_:)`: `GET /api/v2/catalog/entity`
- `create(_:)`: `POST /api/v2/catalog/entity`
- `delete(entityId:)`: `DELETE /api/v2/catalog/entity/{entityId}`

### `DatadogContracts5.V2.Catalog.Entity.Preview`

- `callAsFunction()`: `POST /api/v2/catalog/entity/preview`

### `DatadogContracts5.V2.Catalog.Kind`

- `list(_:)`: `GET /api/v2/catalog/kind`
- `create(_:)`: `POST /api/v2/catalog/kind`
- `delete(kindId:)`: `DELETE /api/v2/catalog/kind/{kindId}`

### `DatadogContracts5.V2.Catalog.Relation`

- `list(_:)`: `GET /api/v2/catalog/relation`

### `DatadogContracts5.V2.Ci.Github.Accounts`

- `list()`: `GET /api/v2/ci/github/accounts`
- `update(_:)`: `PATCH /api/v2/ci/github/accounts`

### `DatadogContracts5.V2.Ci.Pipeline`

- `create(_:)`: `POST /api/v2/ci/pipeline`

### `DatadogContracts5.V2.Ci.Pipelines.Analytics.Aggregate`

- `callAsFunction(_:)`: `POST /api/v2/ci/pipelines/analytics/aggregate`

### `DatadogContracts5.V2.Ci.Pipelines.Events`

- `list(_:)`: `GET /api/v2/ci/pipelines/events`

### `DatadogContracts5.V2.Ci.Pipelines.Events.Search`

- `callAsFunction(_:)`: `POST /api/v2/ci/pipelines/events/search`

### `DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies`

- `create(_:)`: `POST /api/v2/ci/test-optimization/settings/policies`
- `update(_:)`: `PATCH /api/v2/ci/test-optimization/settings/policies`

### `DatadogContracts5.V2.Ci.TestOptimization.Settings.Service`

- `create(_:)`: `POST /api/v2/ci/test-optimization/settings/service`
- `update(_:)`: `PATCH /api/v2/ci/test-optimization/settings/service`
- `delete(_:)`: `DELETE /api/v2/ci/test-optimization/settings/service`

### `DatadogContracts5.V2.Ci.Tests.Analytics.Aggregate`

- `callAsFunction(_:)`: `POST /api/v2/ci/tests/analytics/aggregate`

### `DatadogContracts5.V2.Ci.Tests.Events`

- `list(_:)`: `GET /api/v2/ci/tests/events`

### `DatadogContracts5.V2.Ci.Tests.Events.Search`

- `callAsFunction(_:)`: `POST /api/v2/ci/tests/events/search`

### `DatadogContracts5.V2.Cilogs`

- `create(_:_:)`: `POST //http-intake.logs.{site}/api/v2/cilogs`

### `DatadogContracts5.V2.CloudIntegration.Accounts`

- `list(integration:)`: `GET /api/v2/cloud-integration/{integration}/accounts`
- `create(integration:_:)`: `POST /api/v2/cloud-integration/{integration}/accounts`
- `get(integration:accountId:)`: `GET /api/v2/cloud-integration/{integration}/accounts/{accountId}`
- `update(integration:accountId:_:)`: `PATCH /api/v2/cloud-integration/{integration}/accounts/{accountId}`
- `delete(integration:accountId:)`: `DELETE /api/v2/cloud-integration/{integration}/accounts/{accountId}`

### `DatadogContracts5.V2.CloudIntegration.Schema`

- `get(integration:)`: `GET /api/v2/cloud-integration/{integration}/schema`

### `DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks`

- `create(_:)`: `POST /api/v2/cloud_security_management/custom_frameworks`
- `get(handle:version:)`: `GET /api/v2/cloud_security_management/custom_frameworks/{handle}/{version}`
- `replace(handle:version:_:)`: `PUT /api/v2/cloud_security_management/custom_frameworks/{handle}/{version}`
- `delete(handle:version:)`: `DELETE /api/v2/cloud_security_management/custom_frameworks/{handle}/{version}`

### `DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters`

- `get(_:)`: `GET /api/v2/cloud_security_management/resource_filters`
- `replace(_:)`: `PUT /api/v2/cloud_security_management/resource_filters`

### `DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs`

- `update(_:)`: `PUT /api/v2/cloudinventoryservice/syncconfigs`
- `delete(id:)`: `DELETE /api/v2/cloudinventoryservice/syncconfigs/{id}`

### `DatadogContracts6.V2.CodeCoverage.Branch.Summary`

- `create(_:)`: `POST /api/v2/code-coverage/branch/summary`

### `DatadogContracts6.V2.CodeCoverage.Commit.Summary`

- `create(_:)`: `POST /api/v2/code-coverage/commit/summary`

### `DatadogContracts6.V2.CodeCoverage.Files`

- `create(_:)`: `POST /api/v2/code-coverage/files`

### `DatadogContracts6.V2.CodeCoverage.Pr.Summary`

- `create(_:)`: `POST /api/v2/code-coverage/pr/summary`

### `DatadogContracts6.V2.ComplianceFindings.RuleBasedView`

- `get(_:)`: `GET /api/v2/compliance_findings/rule_based_view`

### `DatadogContracts6.V2.ContainerImages`

- `list(_:)`: `GET /api/v2/container_images`

### `DatadogContracts6.V2.Containers`

- `list(_:)`: `GET /api/v2/containers`

### `DatadogContracts6.V2.Cost.AccountFilters`

- `get(cloudAccountId:)`: `GET /api/v2/cost/account_filters/{cloudAccountId}`
- `update(cloudAccountId:_:)`: `PATCH /api/v2/cost/account_filters/{cloudAccountId}`

### `DatadogContracts6.V2.Cost.Anomalies`

- `list(_:)`: `GET /api/v2/cost/anomalies`
- `get(anomalyId:)`: `GET /api/v2/cost/anomalies/{anomalyId}`

### `DatadogContracts6.V2.Cost.ArbitraryRule`

- `list()`: `GET /api/v2/cost/arbitrary_rule`
- `create(_:)`: `POST /api/v2/cost/arbitrary_rule`
- `get(ruleId:)`: `GET /api/v2/cost/arbitrary_rule/{ruleId}`
- `update(ruleId:_:)`: `PATCH /api/v2/cost/arbitrary_rule/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v2/cost/arbitrary_rule/{ruleId}`

### `DatadogContracts6.V2.Cost.ArbitraryRule.Reorder`

- `callAsFunction(_:)`: `POST /api/v2/cost/arbitrary_rule/reorder`

### `DatadogContracts6.V2.Cost.ArbitraryRule.Status`

- `list()`: `GET /api/v2/cost/arbitrary_rule/status`

### `DatadogContracts6.V2.Cost.AwsCurConfig`

- `list()`: `GET /api/v2/cost/aws_cur_config`
- `create(_:)`: `POST /api/v2/cost/aws_cur_config`
- `get(cloudAccountId:)`: `GET /api/v2/cost/aws_cur_config/{cloudAccountId}`
- `update(cloudAccountId:_:)`: `PATCH /api/v2/cost/aws_cur_config/{cloudAccountId}`
- `delete(cloudAccountId:)`: `DELETE /api/v2/cost/aws_cur_config/{cloudAccountId}`

### `DatadogContracts6.V2.Cost.AzureUcConfig`

- `list()`: `GET /api/v2/cost/azure_uc_config`
- `create(_:)`: `POST /api/v2/cost/azure_uc_config`
- `get(cloudAccountId:)`: `GET /api/v2/cost/azure_uc_config/{cloudAccountId}`
- `update(cloudAccountId:_:)`: `PATCH /api/v2/cost/azure_uc_config/{cloudAccountId}`
- `delete(cloudAccountId:)`: `DELETE /api/v2/cost/azure_uc_config/{cloudAccountId}`

### `DatadogContracts6.V2.Cost.Budget`

- `update(_:)`: `PUT /api/v2/cost/budget`
- `get(budgetId:_:)`: `GET /api/v2/cost/budget/{budgetId}`
- `delete(budgetId:)`: `DELETE /api/v2/cost/budget/{budgetId}`

### `DatadogContracts6.V2.Cost.Budget.Csv.Validate`

- `callAsFunction()`: `POST /api/v2/cost/budget/csv/validate`

### `DatadogContracts6.V2.Cost.Budget.CustomForecast`

- `replace(_:)`: `PUT /api/v2/cost/budget/custom-forecast`
- `get(budgetId:)`: `GET /api/v2/cost/budget/{budgetId}/custom-forecast`
- `delete(budgetId:)`: `DELETE /api/v2/cost/budget/{budgetId}/custom-forecast`

### `DatadogContracts6.V2.Cost.Budget.Validate`

- `callAsFunction(_:)`: `POST /api/v2/cost/budget/validate`

### `DatadogContracts6.V2.Cost.Budgets`

- `list()`: `GET /api/v2/cost/budgets`

### `DatadogContracts6.V2.Cost.CloudAccounts`

- `list(_:)`: `GET /api/v2/cost/cloud_accounts`

### `DatadogContracts6.V2.Cost.Commitments.CommitmentList`

- `get(_:)`: `GET /api/v2/cost/commitments/commitment-list`

### `DatadogContracts6.V2.Cost.Commitments.Coverage.Scalar`

- `get(_:)`: `GET /api/v2/cost/commitments/coverage/scalar`

### `DatadogContracts6.V2.Cost.Commitments.Coverage.Timeseries`

- `get(_:)`: `GET /api/v2/cost/commitments/coverage/timeseries`

### `DatadogContracts6.V2.Cost.Commitments.OnDemandHotSpots.Scalar`

- `get(_:)`: `GET /api/v2/cost/commitments/on-demand-hot-spots/scalar`

### `DatadogContracts6.V2.Cost.Commitments.Savings.Scalar`

- `get(_:)`: `GET /api/v2/cost/commitments/savings/scalar`

### `DatadogContracts6.V2.Cost.Commitments.Savings.Timeseries`

- `get(_:)`: `GET /api/v2/cost/commitments/savings/timeseries`

### `DatadogContracts6.V2.Cost.Commitments.Utilization.Scalar`

- `get(_:)`: `GET /api/v2/cost/commitments/utilization/scalar`

### `DatadogContracts6.V2.Cost.Commitments.Utilization.Timeseries`

- `get(_:)`: `GET /api/v2/cost/commitments/utilization/timeseries`

### `DatadogContracts6.V2.Cost.CustomCosts`

- `list(_:)`: `GET /api/v2/cost/custom_costs`
- `replace(_:_:)`: `PUT /api/v2/cost/custom_costs`
- `get(fileId:)`: `GET /api/v2/cost/custom_costs/{fileId}`
- `update(fileId:_:)`: `PATCH /api/v2/cost/custom_costs/{fileId}`
- `delete(fileId:)`: `DELETE /api/v2/cost/custom_costs/{fileId}`

### `DatadogContracts6.V2.Cost.GcpUcConfig`

- `list()`: `GET /api/v2/cost/gcp_uc_config`
- `create(_:)`: `POST /api/v2/cost/gcp_uc_config`
- `get(cloudAccountId:)`: `GET /api/v2/cost/gcp_uc_config/{cloudAccountId}`
- `update(cloudAccountId:_:)`: `PATCH /api/v2/cost/gcp_uc_config/{cloudAccountId}`
- `delete(cloudAccountId:)`: `DELETE /api/v2/cost/gcp_uc_config/{cloudAccountId}`

### `DatadogContracts6.V2.Cost.OciConfig`

- `list()`: `GET /api/v2/cost/oci_config`

### `DatadogContracts6.V2.Cost.Recommendations`

- `create(_:_:)`: `POST /api/v2/cost/recommendations`

### `DatadogContracts6.V2.Cost.Recommendations.Aggregate`

- `callAsFunction(_:)`: `POST /api/v2/cost/recommendations/aggregate`

### `DatadogContracts6.V2.Cost.TagDescriptions`

- `list(_:)`: `GET /api/v2/cost/tag_descriptions`
- `get(tagKey:_:)`: `GET /api/v2/cost/tag_descriptions/{tagKey}`
- `replace(tagKey:_:)`: `PUT /api/v2/cost/tag_descriptions/{tagKey}`
- `delete(tagKey:_:)`: `DELETE /api/v2/cost/tag_descriptions/{tagKey}`

### `DatadogContracts6.V2.Cost.TagDescriptions.Generate`

- `get(tagKey:)`: `GET /api/v2/cost/tag_descriptions/{tagKey}/generate`

### `DatadogContracts6.V2.Cost.TagKeys`

- `list(_:)`: `GET /api/v2/cost/tag_keys`
- `get(tagKey:_:)`: `GET /api/v2/cost/tag_keys/{tagKey}`

### `DatadogContracts6.V2.Cost.TagMetadata`

- `list(_:)`: `GET /api/v2/cost/tag_metadata`

### `DatadogContracts6.V2.Cost.TagMetadata.Currency`

- `list(_:)`: `GET /api/v2/cost/tag_metadata/currency`

### `DatadogContracts6.V2.Cost.TagMetadata.Metrics`

- `list(_:)`: `GET /api/v2/cost/tag_metadata/metrics`

### `DatadogContracts6.V2.Cost.TagMetadata.Months`

- `list(_:)`: `GET /api/v2/cost/tag_metadata/months`

### `DatadogContracts6.V2.Cost.TagMetadata.Orchestrators`

- `list(_:)`: `GET /api/v2/cost/tag_metadata/orchestrators`

### `DatadogContracts6.V2.Cost.TagMetadata.TagSources`

- `list(_:)`: `GET /api/v2/cost/tag_metadata/tag_sources`

### `DatadogContracts6.V2.Cost.Tags`

- `list(_:)`: `GET /api/v2/cost/tags`

### `DatadogContracts6.V2.Cost.UnitCosts`

- `list()`: `GET /api/v2/cost/unit_costs`
- `create(_:)`: `POST /api/v2/cost/unit_costs`
- `get(unitCostId:)`: `GET /api/v2/cost/unit_costs/{unitCostId}`
- `replace(unitCostId:_:)`: `PUT /api/v2/cost/unit_costs/{unitCostId}`
- `delete(unitCostId:)`: `DELETE /api/v2/cost/unit_costs/{unitCostId}`

### `DatadogContracts6.V2.CostByTag.ActiveBillingDimensions`

- `get()`: `GET /api/v2/cost_by_tag/active_billing_dimensions`

### `DatadogContracts6.V2.CostByTag.MonthlyCostAttribution`

- `list(_:)`: `GET /api/v2/cost_by_tag/monthly_cost_attribution`

### `DatadogContracts6.V2.Csm.Onboarding.Agents`

- `list(_:)`: `GET /api/v2/csm/onboarding/agents`

### `DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.CloudAccounts`

- `get()`: `GET /api/v2/csm/onboarding/coverage_analysis/cloud_accounts`

### `DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.HostsAndContainers`

- `get()`: `GET /api/v2/csm/onboarding/coverage_analysis/hosts_and_containers`

### `DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.Serverless`

- `get()`: `GET /api/v2/csm/onboarding/coverage_analysis/serverless`

### `DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents`

- `list(_:)`: `GET /api/v2/csm/onboarding/serverless/agents`

### `DatadogContracts6.V2.Csm.Ownership.Settings`

- `get()`: `GET /api/v2/csm/ownership/settings`
- `create(_:)`: `POST /api/v2/csm/ownership/settings`

### `DatadogContracts6.V2.Csm.Ownership.Settings.Untagged`

- `get()`: `GET /api/v2/csm/ownership/settings/untagged`

### `DatadogContracts6.V2.Csm.Settings.AgentlessHosts`

- `list(_:)`: `GET /api/v2/csm/settings/agentless_hosts`

### `DatadogContracts6.V2.Csm.Settings.AgentlessHosts.FacetInfo`

- `get(_:)`: `GET /api/v2/csm/settings/agentless_hosts/facet_info`

### `DatadogContracts6.V2.Csm.Settings.AgentlessHosts.Facets`

- `list()`: `GET /api/v2/csm/settings/agentless_hosts/facets`

### `DatadogContracts6.V2.Csm.Settings.Hosts`

- `list(_:)`: `GET /api/v2/csm/settings/hosts`

### `DatadogContracts6.V2.Csm.Settings.Hosts.FacetInfo`

- `get(_:)`: `GET /api/v2/csm/settings/hosts/facet_info`

### `DatadogContracts6.V2.Csm.Settings.Hosts.Facets`

- `list()`: `GET /api/v2/csm/settings/hosts/facets`

### `DatadogContracts7.V2.CurrentUser`

- `get()`: `GET /api/v2/current_user`
- `update(_:)`: `PATCH /api/v2/current_user`

### `DatadogContracts7.V2.CurrentUser.ApplicationKeys`

- `list(_:)`: `GET /api/v2/current_user/application_keys`
- `create(_:)`: `POST /api/v2/current_user/application_keys`
- `get(appKeyId:)`: `GET /api/v2/current_user/application_keys/{appKeyId}`
- `update(appKeyId:_:)`: `PATCH /api/v2/current_user/application_keys/{appKeyId}`
- `delete(appKeyId:)`: `DELETE /api/v2/current_user/application_keys/{appKeyId}`

### `DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards`

- `list(dashboardListId:)`: `GET /api/v2/dashboard/lists/manual/{dashboardListId}/dashboards`
- `create(dashboardListId:_:)`: `POST /api/v2/dashboard/lists/manual/{dashboardListId}/dashboards`
- `update(dashboardListId:_:)`: `PUT /api/v2/dashboard/lists/manual/{dashboardListId}/dashboards`
- `delete(dashboardListId:_:)`: `DELETE /api/v2/dashboard/lists/manual/{dashboardListId}/dashboards`

### `DatadogContracts7.V2.Dashboard.Shared`

- `list(dashboardId:)`: `GET /api/v2/dashboard/{dashboardId}/shared`

### `DatadogContracts7.V2.Dashboard.Shared.SecureEmbed`

- `create(dashboardId:_:)`: `POST /api/v2/dashboard/{dashboardId}/shared/secure-embed`
- `get(dashboardId:token:)`: `GET /api/v2/dashboard/{dashboardId}/shared/secure-embed/{token}`
- `update(dashboardId:token:_:)`: `PATCH /api/v2/dashboard/{dashboardId}/shared/secure-embed/{token}`
- `delete(dashboardId:token:)`: `DELETE /api/v2/dashboard/{dashboardId}/shared/secure-embed/{token}`

### `DatadogContracts7.V2.Dashboards.Usage`

- `list(_:)`: `GET /api/v2/dashboards/usage`
- `get(dashboardId:)`: `GET /api/v2/dashboards/{dashboardId}/usage`

### `DatadogContracts7.V2.DataCapture.Configuration`

- `get()`: `GET /api/v2/data-capture/configuration`

### `DatadogContracts7.V2.DataCapture.Overrides`

- `create(_:)`: `POST /api/v2/data-capture/overrides`
- `replace(id:_:)`: `PUT /api/v2/data-capture/overrides/{id}`
- `delete(id:_:)`: `DELETE /api/v2/data-capture/overrides/{id}`

### `DatadogContracts7.V2.DataObservability.Monitors`

- `run(monitorId:)`: `POST /api/v2/data-observability/monitors/{monitorId}/run`

### `DatadogContracts7.V2.DataObservability.Monitors.Runs.Status`

- `get(runId:)`: `GET /api/v2/data-observability/monitors/runs/{runId}/status`

### `DatadogContracts7.V2.Datasets`

- `list()`: `GET /api/v2/datasets`
- `create(_:)`: `POST /api/v2/datasets`
- `get(datasetId:)`: `GET /api/v2/datasets/{datasetId}`
- `replace(datasetId:_:)`: `PUT /api/v2/datasets/{datasetId}`
- `delete(datasetId:)`: `DELETE /api/v2/datasets/{datasetId}`

### `DatadogContracts7.V2.Ddsql.Query.Tabular`

- `callAsFunction(_:)`: `POST /api/v2/ddsql/query/tabular`

### `DatadogContracts7.V2.Ddsql.Query.Tabular.Fetch`

- `callAsFunction(_:)`: `POST /api/v2/ddsql/query/tabular/fetch`

### `DatadogContracts7.V2.Deletion.Data`

- `update(product:_:)`: `POST /api/v2/deletion/data/{product}`

### `DatadogContracts7.V2.Deletion.Requests`

- `list(_:)`: `GET /api/v2/deletion/requests`

### `DatadogContracts7.V2.Deletion.Requests.Cancel`

- `replace(id:)`: `PUT /api/v2/deletion/requests/{id}/cancel`

### `DatadogContracts7.V2.Dem.Journeys`

- `create(_:)`: `POST /api/v2/dem/journeys`
- `get(journeyId:)`: `GET /api/v2/dem/journeys/{journeyId}`
- `replace(journeyId:_:)`: `PUT /api/v2/dem/journeys/{journeyId}`
- `delete(journeyId:)`: `DELETE /api/v2/dem/journeys/{journeyId}`
- `variantsJourneyId(journeyId:_:)`: `POST /api/v2/dem/journeys/{journeyId}/variants`
- `suite(journeyId:_:)`: `POST /api/v2/dem/journeys/{journeyId}/suite`

### `DatadogContracts7.V2.Dem.Journeys.Inferred`

- `ignore(journeyId:)`: `POST /api/v2/dem/journeys/inferred/{journeyId}/ignore`

### `DatadogContracts7.V2.Dem.Journeys.Inferred.Ignored`

- `delete(journeyId:)`: `DELETE /api/v2/dem/journeys/inferred/ignored/{journeyId}`

### `DatadogContracts7.V2.Dem.Journeys.Inferred.Search`

- `callAsFunction(_:)`: `GET /api/v2/dem/journeys/inferred/search`

### `DatadogContracts7.V2.Dem.Journeys.RecommendedTests`

- `list(journeyId:)`: `GET /api/v2/dem/journeys/{journeyId}/recommended-tests`

### `DatadogContracts7.V2.Dem.Journeys.Search`

- `callAsFunction(_:)`: `GET /api/v2/dem/journeys/search`

### `DatadogContracts7.V2.Dem.Journeys.Suites.Batch`

- `create(_:)`: `POST /api/v2/dem/journeys/suites/batch`

### `DatadogContracts7.V2.Dem.Journeys.Variants`

- `replace(variantId:_:)`: `PUT /api/v2/dem/journeys/variants/{variantId}`
- `delete(variantId:)`: `DELETE /api/v2/dem/journeys/variants/{variantId}`

### `DatadogContracts7.V2.DeploymentGates`

- `list(_:)`: `GET /api/v2/deployment_gates`
- `create(_:)`: `POST /api/v2/deployment_gates`
- `get(gateId:)`: `GET /api/v2/deployment_gates/{gateId}`
- `replace(gateId:_:)`: `PUT /api/v2/deployment_gates/{gateId}`
- `delete(gateId:)`: `DELETE /api/v2/deployment_gates/{gateId}`

### `DatadogContracts7.V2.DeploymentGates.Evaluations`

- `list(_:)`: `GET /api/v2/deployment_gates/evaluations`

### `DatadogContracts7.V2.DeploymentGates.Evaluations.Rules`

- `list(_:)`: `GET /api/v2/deployment_gates/evaluations/rules`

### `DatadogContracts7.V2.DeploymentGates.Rules`

- `get(gateId:)`: `GET /api/v2/deployment_gates/{gateId}/rules`
- `create(gateId:_:)`: `POST /api/v2/deployment_gates/{gateId}/rules`
- `get(gateId:id:)`: `GET /api/v2/deployment_gates/{gateId}/rules/{id}`
- `replace(gateId:id:_:)`: `PUT /api/v2/deployment_gates/{gateId}/rules/{id}`
- `delete(gateId:id:)`: `DELETE /api/v2/deployment_gates/{gateId}/rules/{id}`

### `DatadogContracts7.V2.Deployments.Gates.Evaluation`

- `create(_:)`: `POST /api/v2/deployments/gates/evaluation`
- `get(id:)`: `GET /api/v2/deployments/gates/evaluation/{id}`

### `DatadogContracts7.V2.DomainAllowlist`

- `get()`: `GET /api/v2/domain_allowlist`
- `update(_:)`: `PATCH /api/v2/domain_allowlist`

### `DatadogContracts7.V2.Dora.Deployment`

- `create(_:)`: `POST /api/v2/dora/deployment`
- `delete(deploymentId:)`: `DELETE /api/v2/dora/deployment/{deploymentId}`

### `DatadogContracts7.V2.Dora.Deployments`

- `create(_:)`: `POST /api/v2/dora/deployments`
- `update(_:)`: `PATCH /api/v2/dora/deployments`
- `get(deploymentId:)`: `GET /api/v2/dora/deployments/{deploymentId}`
- `update(deploymentId:_:)`: `PATCH /api/v2/dora/deployments/{deploymentId}`

### `DatadogContracts7.V2.Dora.Failure`

- `create(_:)`: `POST /api/v2/dora/failure`
- `delete(failureId:)`: `DELETE /api/v2/dora/failure/{failureId}`

### `DatadogContracts7.V2.Dora.Failures`

- `create(_:)`: `POST /api/v2/dora/failures`
- `get(failureId:)`: `GET /api/v2/dora/failures/{failureId}`

### `DatadogContracts7.V2.Dora.Incident`

- `create(_:)`: `POST /api/v2/dora/incident`

### `DatadogContracts7.V2.Downtime`

- `list(_:)`: `GET /api/v2/downtime`
- `create(_:)`: `POST /api/v2/downtime`
- `get(downtimeId:_:)`: `GET /api/v2/downtime/{downtimeId}`
- `update(downtimeId:_:)`: `PATCH /api/v2/downtime/{downtimeId}`
- `delete(downtimeId:)`: `DELETE /api/v2/downtime/{downtimeId}`

### `DatadogContracts7.V2.ErrorTracking.Ingestion.SkipReasons`

- `list(_:)`: `GET /api/v2/error-tracking/ingestion/skip_reasons`

### `DatadogContracts7.V2.ErrorTracking.Ingestion.Summary`

- `get(_:)`: `GET /api/v2/error-tracking/ingestion/summary`

### `DatadogContracts7.V2.ErrorTracking.Issues`

- `get(issueId:_:)`: `GET /api/v2/error-tracking/issues/{issueId}`
- `snooze(issueId:_:)`: `POST /api/v2/error-tracking/issues/{issueId}/snooze`

### `DatadogContracts7.V2.ErrorTracking.Issues.Assignee`

- `replace(issueId:_:)`: `PUT /api/v2/error-tracking/issues/{issueId}/assignee`
- `delete(issueId:)`: `DELETE /api/v2/error-tracking/issues/{issueId}/assignee`

### `DatadogContracts7.V2.ErrorTracking.Issues.Impact`

- `get(issueId:_:)`: `GET /api/v2/error-tracking/issues/{issueId}/impact`

### `DatadogContracts7.V2.ErrorTracking.Issues.Impact.Accounts`

- `get(issueId:_:)`: `GET /api/v2/error-tracking/issues/{issueId}/impact/accounts`

### `DatadogContracts7.V2.ErrorTracking.Issues.Impact.Users`

- `get(issueId:_:)`: `GET /api/v2/error-tracking/issues/{issueId}/impact/users`

### `DatadogContracts7.V2.ErrorTracking.Issues.Search`

- `callAsFunction(_:_:)`: `POST /api/v2/error-tracking/issues/search`

### `DatadogContracts7.V2.ErrorTracking.Issues.State`

- `replace(issueId:_:)`: `PUT /api/v2/error-tracking/issues/{issueId}/state`

### `DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners`

- `create(issueId:_:)`: `POST /api/v2/error-tracking/issues/{issueId}/team_owners`
- `delete(issueId:teamId:)`: `DELETE /api/v2/error-tracking/issues/{issueId}/team_owners/{teamId}`

### `DatadogContracts7.V2.Eudm.Devices`

- `list(_:)`: `GET /api/v2/eudm/devices`
- `get(deviceId:)`: `GET /api/v2/eudm/devices/{deviceId}`

### `DatadogContracts8.V2.Events`

- `list(_:)`: `GET /api/v2/events`
- `create(_:)`: `POST //event-management-intake.{site}/api/v2/events`
- `get(eventId:)`: `GET /api/v2/events/{eventId}`

### `DatadogContracts8.V2.Events.Config.PipelineOrder`

- `get()`: `GET /api/v2/events/config/pipeline_order`
- `replace(_:)`: `PUT /api/v2/events/config/pipeline_order`

### `DatadogContracts8.V2.Events.Config.Pipelines`

- `list()`: `GET /api/v2/events/config/pipelines`
- `create(_:)`: `POST /api/v2/events/config/pipelines`
- `get(pipelineId:)`: `GET /api/v2/events/config/pipelines/{pipelineId}`
- `replace(pipelineId:_:)`: `PUT /api/v2/events/config/pipelines/{pipelineId}`
- `delete(pipelineId:)`: `DELETE /api/v2/events/config/pipelines/{pipelineId}`

### `DatadogContracts8.V2.Events.Search`

- `callAsFunction(_:)`: `POST /api/v2/events/search`

### `DatadogContracts8.V2.Experiments`

- `list(_:)`: `GET /api/v2/experiments`
- `create(_:)`: `POST /api/v2/experiments`
- `get(experimentId:)`: `GET /api/v2/experiments/{experimentId}`
- `update(experimentId:_:)`: `PATCH /api/v2/experiments/{experimentId}`
- `delete(experimentId:)`: `DELETE /api/v2/experiments/{experimentId}`
- `cancel(experimentId:_:)`: `POST /api/v2/experiments/{experimentId}/cancel`
- `conclude(experimentId:_:)`: `POST /api/v2/experiments/{experimentId}/conclude`
- `start(experimentId:_:)`: `POST /api/v2/experiments/{experimentId}/start`

### `DatadogContracts8.V2.Experiments.AnalysisPlan`

- `get(experimentId:)`: `GET /api/v2/experiments/{experimentId}/analysis-plan`
- `update(experimentId:_:)`: `PATCH /api/v2/experiments/{experimentId}/analysis-plan`

### `DatadogContracts8.V2.Experiments.Bandits`

- `list(_:)`: `GET /api/v2/experiments/bandits`
- `create(_:)`: `POST /api/v2/experiments/bandits`
- `get(banditId:)`: `GET /api/v2/experiments/bandits/{banditId}`
- `update(banditId:_:)`: `PATCH /api/v2/experiments/bandits/{banditId}`
- `delete(banditId:)`: `DELETE /api/v2/experiments/bandits/{banditId}`
- `pause(banditId:)`: `POST /api/v2/experiments/bandits/{banditId}/pause`
- `refresh(banditId:_:)`: `POST /api/v2/experiments/bandits/{banditId}/refresh`
- `resume(banditId:)`: `POST /api/v2/experiments/bandits/{banditId}/resume`
- `start(banditId:)`: `POST /api/v2/experiments/bandits/{banditId}/start`
- `stop(banditId:_:)`: `POST /api/v2/experiments/bandits/{banditId}/stop`

### `DatadogContracts8.V2.Experiments.Bandits.Policies`

- `list(banditId:_:)`: `GET /api/v2/experiments/bandits/{banditId}/policies`

### `DatadogContracts8.V2.Experiments.Bandits.Results`

- `get(banditId:_:)`: `GET /api/v2/experiments/bandits/{banditId}/results`

### `DatadogContracts8.V2.Experiments.Bandits.TrafficSummary`

- `get(banditId:_:)`: `GET /api/v2/experiments/bandits/{banditId}/traffic-summary`

### `DatadogContracts8.V2.Experiments.Diagnostics`

- `get(experimentId:)`: `GET /api/v2/experiments/{experimentId}/diagnostics`

### `DatadogContracts8.V2.Experiments.ExposureSqlModels`

- `list(_:)`: `GET /api/v2/experiments/exposure-sql-models`
- `create(_:)`: `POST /api/v2/experiments/exposure-sql-models`
- `get(exposureSqlModelId:_:)`: `GET /api/v2/experiments/exposure-sql-models/{exposureSqlModelId}`
- `replace(exposureSqlModelId:_:_:)`: `PUT /api/v2/experiments/exposure-sql-models/{exposureSqlModelId}`
- `archive(exposureSqlModelId:)`: `POST /api/v2/experiments/exposure-sql-models/{exposureSqlModelId}/archive`
- `unarchive(exposureSqlModelId:)`: `POST /api/v2/experiments/exposure-sql-models/{exposureSqlModelId}/unarchive`

### `DatadogContracts8.V2.Experiments.Holdouts`

- `list(_:)`: `GET /api/v2/experiments/holdouts`
- `create(_:)`: `POST /api/v2/experiments/holdouts`
- `get(holdoutId:_:)`: `GET /api/v2/experiments/holdouts/{holdoutId}`
- `update(holdoutId:_:)`: `PATCH /api/v2/experiments/holdouts/{holdoutId}`
- `delete(holdoutId:)`: `DELETE /api/v2/experiments/holdouts/{holdoutId}`
- `list(experimentId:)`: `GET /api/v2/experiments/{experimentId}/holdouts`
- `create(experimentId:_:)`: `POST /api/v2/experiments/{experimentId}/holdouts`
- `replace(experimentId:_:)`: `PUT /api/v2/experiments/{experimentId}/holdouts`
- `delete(experimentId:holdoutId:)`: `DELETE /api/v2/experiments/{experimentId}/holdouts/{holdoutId}`

### `DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan`

- `get(holdoutId:)`: `GET /api/v2/experiments/holdouts/{holdoutId}/analysis-plan`
- `update(holdoutId:_:)`: `PATCH /api/v2/experiments/holdouts/{holdoutId}/analysis-plan`

### `DatadogContracts8.V2.Experiments.Holdouts.Experiments`

- `list(holdoutId:_:)`: `GET /api/v2/experiments/holdouts/{holdoutId}/experiments`

### `DatadogContracts8.V2.Experiments.Holdouts.Results`

- `list(holdoutId:_:)`: `GET /api/v2/experiments/holdouts/{holdoutId}/results`

### `DatadogContracts8.V2.Experiments.Holdouts.Results.Refresh`

- `callAsFunction(holdoutId:_:)`: `POST /api/v2/experiments/holdouts/{holdoutId}/results/refresh`

### `DatadogContracts8.V2.Experiments.Holdouts.Runs.Cancel`

- `callAsFunction(holdoutId:)`: `POST /api/v2/experiments/holdouts/{holdoutId}/runs/cancel`

### `DatadogContracts8.V2.Experiments.MetricCollections`

- `list(_:)`: `GET /api/v2/experiments/metric-collections`
- `create(_:)`: `POST /api/v2/experiments/metric-collections`
- `get(metricCollectionId:)`: `GET /api/v2/experiments/metric-collections/{metricCollectionId}`
- `update(metricCollectionId:_:)`: `PATCH /api/v2/experiments/metric-collections/{metricCollectionId}`
- `delete(metricCollectionId:)`: `DELETE /api/v2/experiments/metric-collections/{metricCollectionId}`

### `DatadogContracts8.V2.Experiments.MetricGroups`

- `list(experimentId:)`: `GET /api/v2/experiments/{experimentId}/metric-groups`
- `create(experimentId:_:)`: `POST /api/v2/experiments/{experimentId}/metric-groups`
- `update(experimentId:metricGroupId:_:)`: `PATCH /api/v2/experiments/{experimentId}/metric-groups/{metricGroupId}`
- `delete(experimentId:metricGroupId:)`: `DELETE /api/v2/experiments/{experimentId}/metric-groups/{metricGroupId}`

### `DatadogContracts8.V2.Experiments.MetricGroups.FromCollection`

- `update(experimentId:metricCollectionId:)`: `POST /api/v2/experiments/{experimentId}/metric-groups/from-collection/{metricCollectionId}`

### `DatadogContracts8.V2.Experiments.MetricSqlModels`

- `list(_:)`: `GET /api/v2/experiments/metric-sql-models`
- `create(_:)`: `POST /api/v2/experiments/metric-sql-models`
- `get(metricSqlModelId:_:)`: `GET /api/v2/experiments/metric-sql-models/{metricSqlModelId}`
- `replace(metricSqlModelId:_:)`: `PUT /api/v2/experiments/metric-sql-models/{metricSqlModelId}`

### `DatadogContracts8.V2.Experiments.Metrics`

- `list(_:)`: `GET /api/v2/experiments/metrics`
- `create(_:)`: `POST /api/v2/experiments/metrics`
- `get(metricId:_:)`: `GET /api/v2/experiments/metrics/{metricId}`
- `update(metricId:_:)`: `PATCH /api/v2/experiments/metrics/{metricId}`
- `delete(metricId:)`: `DELETE /api/v2/experiments/metrics/{metricId}`

### `DatadogContracts8.V2.Experiments.Protocols`

- `list(_:)`: `GET /api/v2/experiments/protocols`
- `create(_:)`: `POST /api/v2/experiments/protocols`
- `get(protocolId:)`: `GET /api/v2/experiments/protocols/{protocolId}`
- `replace(protocolId:_:_:)`: `PUT /api/v2/experiments/protocols/{protocolId}`
- `update(protocolId:_:)`: `PATCH /api/v2/experiments/protocols/{protocolId}`
- `delete(protocolId:_:)`: `DELETE /api/v2/experiments/protocols/{protocolId}`
- `archive(protocolId:_:)`: `POST /api/v2/experiments/protocols/{protocolId}/archive`
- `publish(protocolId:)`: `POST /api/v2/experiments/protocols/{protocolId}/publish`

### `DatadogContracts8.V2.Experiments.Results`

- `list(experimentId:)`: `GET /api/v2/experiments/{experimentId}/results`

### `DatadogContracts8.V2.Experiments.Results.Refresh`

- `callAsFunction(_:)`: `POST /api/v2/experiments/results/refresh`
- `callAsFunction(experimentId:_:)`: `POST /api/v2/experiments/{experimentId}/results/refresh`

### `DatadogContracts8.V2.Experiments.SubjectTypes`

- `list(_:)`: `GET /api/v2/experiments/subject-types`
- `create(_:)`: `POST /api/v2/experiments/subject-types`
- `get(subjectTypeId:_:)`: `GET /api/v2/experiments/subject-types/{subjectTypeId}`
- `update(subjectTypeId:_:)`: `PATCH /api/v2/experiments/subject-types/{subjectTypeId}`
- `delete(subjectTypeId:)`: `DELETE /api/v2/experiments/subject-types/{subjectTypeId}`
- `default(subjectTypeId:)`: `POST /api/v2/experiments/subject-types/{subjectTypeId}/default`

### `DatadogContracts8.V2.Experiments.TrafficSummary`

- `get(experimentId:)`: `GET /api/v2/experiments/{experimentId}/traffic-summary`

### `DatadogContracts9.V2.FeatureFlags`

- `list(_:)`: `GET /api/v2/feature-flags`
- `create(_:_:)`: `POST /api/v2/feature-flags`
- `get(featureFlagId:)`: `GET /api/v2/feature-flags/{featureFlagId}`
- `update(featureFlagId:_:_:)`: `PUT /api/v2/feature-flags/{featureFlagId}`
- `archive(featureFlagId:_:)`: `POST /api/v2/feature-flags/{featureFlagId}/archive`
- `requireApproval(featureFlagId:_:)`: `POST /api/v2/feature-flags/{featureFlagId}/require-approval`
- `suggestionsFeatureFlagId(featureFlagId:_:)`: `POST /api/v2/feature-flags/{featureFlagId}/suggestions`
- `unarchive(featureFlagId:_:)`: `POST /api/v2/feature-flags/{featureFlagId}/unarchive`

### `DatadogContracts9.V2.FeatureFlags.Environments`

- `list(_:)`: `GET /api/v2/feature-flags/environments`
- `create(_:)`: `POST /api/v2/feature-flags/environments`
- `get(environmentId:)`: `GET /api/v2/feature-flags/environments/{environmentId}`
- `update(environmentId:_:)`: `PUT /api/v2/feature-flags/environments/{environmentId}`
- `delete(environmentId:)`: `DELETE /api/v2/feature-flags/environments/{environmentId}`
- `disable(featureFlagId:environmentId:)`: `POST /api/v2/feature-flags/{featureFlagId}/environments/{environmentId}/disable`
- `enable(featureFlagId:environmentId:)`: `POST /api/v2/feature-flags/{featureFlagId}/environments/{environmentId}/enable`

### `DatadogContracts9.V2.FeatureFlags.Environments.Allocations`

- `create(featureFlagId:environmentId:_:)`: `POST /api/v2/feature-flags/{featureFlagId}/environments/{environmentId}/allocations`
- `replace(featureFlagId:environmentId:_:_:)`: `PUT /api/v2/feature-flags/{featureFlagId}/environments/{environmentId}/allocations`

### `DatadogContracts9.V2.FeatureFlags.ExposureSchedules`

- `pause(exposureScheduleId:)`: `POST /api/v2/feature-flags/exposure-schedules/{exposureScheduleId}/pause`
- `resume(exposureScheduleId:)`: `POST /api/v2/feature-flags/exposure-schedules/{exposureScheduleId}/resume`
- `start(exposureScheduleId:)`: `POST /api/v2/feature-flags/exposure-schedules/{exposureScheduleId}/start`
- `stop(exposureScheduleId:)`: `POST /api/v2/feature-flags/exposure-schedules/{exposureScheduleId}/stop`

### `DatadogContracts9.V2.FeatureFlags.History`

- `list(_:)`: `GET /api/v2/feature-flags/history`

### `DatadogContracts9.V2.FeatureFlags.History.Export`

- `callAsFunction(_:)`: `GET /api/v2/feature-flags/history/export`

### `DatadogContracts9.V2.FeatureFlags.SavedFilters`

- `list(_:)`: `GET /api/v2/feature-flags/saved-filters`
- `create(_:)`: `POST /api/v2/feature-flags/saved-filters`
- `get(savedFilterId:)`: `GET /api/v2/feature-flags/saved-filters/{savedFilterId}`
- `update(savedFilterId:_:)`: `PATCH /api/v2/feature-flags/saved-filters/{savedFilterId}`
- `archive(savedFilterId:)`: `POST /api/v2/feature-flags/saved-filters/{savedFilterId}/archive`

### `DatadogContracts9.V2.FeatureFlags.Suggestions`

- `get(suggestionId:)`: `GET /api/v2/feature-flags/suggestions/{suggestionId}`
- `delete(suggestionId:)`: `DELETE /api/v2/feature-flags/suggestions/{suggestionId}`
- `apply(suggestionId:)`: `POST /api/v2/feature-flags/suggestions/{suggestionId}/apply`
- `approve(suggestionId:_:)`: `POST /api/v2/feature-flags/suggestions/{suggestionId}/approve`
- `reject(suggestionId:_:)`: `POST /api/v2/feature-flags/suggestions/{suggestionId}/reject`

### `DatadogContracts9.V2.FeatureFlags.Variants`

- `create(featureFlagId:_:_:)`: `POST /api/v2/feature-flags/{featureFlagId}/variants`
- `update(featureFlagId:variantId:_:_:)`: `PUT /api/v2/feature-flags/{featureFlagId}/variants/{variantId}`
- `delete(featureFlagId:variantId:_:)`: `DELETE /api/v2/feature-flags/{featureFlagId}/variants/{variantId}`

### `DatadogContracts9.V2.Fleet.AccessScopes`

- `list(_:)`: `GET /api/v2/fleet/access_scopes`
- `create(_:)`: `POST /api/v2/fleet/access_scopes`
- `get(id:)`: `GET /api/v2/fleet/access_scopes/{id}`
- `update(id:_:)`: `PATCH /api/v2/fleet/access_scopes/{id}`
- `delete(id:)`: `DELETE /api/v2/fleet/access_scopes/{id}`

### `DatadogContracts9.V2.Fleet.AgentVersions`

- `list()`: `GET /api/v2/fleet/agent_versions`

### `DatadogContracts9.V2.Fleet.Agents`

- `list(_:)`: `GET /api/v2/fleet/agents`
- `get(agentKey:_:)`: `GET /api/v2/fleet/agents/{agentKey}`

### `DatadogContracts9.V2.Fleet.ConfigPolicies`

- `list()`: `GET /api/v2/fleet/config_policies`
- `create(_:)`: `POST /api/v2/fleet/config_policies`
- `get(id:)`: `GET /api/v2/fleet/config_policies/{id}`
- `replace(id:_:)`: `PUT /api/v2/fleet/config_policies/{id}`
- `delete(id:)`: `DELETE /api/v2/fleet/config_policies/{id}`

### `DatadogContracts9.V2.Fleet.Deployments`

- `list(_:)`: `GET /api/v2/fleet/deployments`
- `get(deploymentId:)`: `GET /api/v2/fleet/deployments/{deploymentId}`
- `cancel(deploymentId:)`: `POST /api/v2/fleet/deployments/{deploymentId}/cancel`

### `DatadogContracts9.V2.Fleet.Deployments.Configure`

- `callAsFunction(_:)`: `POST /api/v2/fleet/deployments/configure`

### `DatadogContracts9.V2.Fleet.Deployments.Upgrade`

- `callAsFunction(_:)`: `POST /api/v2/fleet/deployments/upgrade`

### `DatadogContracts9.V2.Fleet.Schedules`

- `list()`: `GET /api/v2/fleet/schedules`
- `get(id:)`: `GET /api/v2/fleet/schedules/{id}`

### `DatadogContracts9.V2.Folders`

- `list(_:)`: `GET /api/v2/folders`
- `create(_:)`: `POST /api/v2/folders`
- `get(folderId:_:)`: `GET /api/v2/folders/{folderId}`
- `update(folderId:_:)`: `PATCH /api/v2/folders/{folderId}`
- `delete(folderId:)`: `DELETE /api/v2/folders/{folderId}`

### `DatadogContracts9.V2.Folders.Items`

- `list(folderId:)`: `GET /api/v2/folders/{folderId}/items`

### `DatadogContracts9.V2.Folders.Items.Relationships.Parent`

- `create(item:_:)`: `POST /api/v2/folders/items/{item}/relationships/parent`
- `update(item:_:)`: `PATCH /api/v2/folders/items/{item}/relationships/parent`
- `delete(item:)`: `DELETE /api/v2/folders/items/{item}/relationships/parent`

### `DatadogContracts9.V2.Folders.Relationships.Items`

- `create(folderId:_:)`: `POST /api/v2/folders/{folderId}/relationships/items`
- `delete(folderId:_:)`: `DELETE /api/v2/folders/{folderId}/relationships/items`

### `DatadogContracts9.V2.Forms`

- `list()`: `GET /api/v2/forms`
- `create(_:)`: `POST /api/v2/forms`
- `get(formId:_:)`: `GET /api/v2/forms/{formId}`
- `update(formId:_:)`: `PATCH /api/v2/forms/{formId}`
- `delete(formId:)`: `DELETE /api/v2/forms/{formId}`
- `clone(formId:_:)`: `POST /api/v2/forms/{formId}/clone`
- `publish(formId:_:)`: `POST /api/v2/forms/{formId}/publish`

### `DatadogContracts9.V2.Forms.CreateAndPublish`

- `callAsFunction(_:)`: `POST /api/v2/forms/create_and_publish`

### `DatadogContracts9.V2.Forms.Versions`

- `callAsFunction(formId:_:)`: `POST /api/v2/forms/{formId}/versions`

### `DatadogContracts9.V2.Forms.Versions.UpsertAndPublish`

- `callAsFunction(formId:_:)`: `POST /api/v2/forms/{formId}/versions/upsert_and_publish`

### `DatadogContracts9.V2.GlobalOrgs`

- `list(_:)`: `GET /api/v2/global_orgs`

### `DatadogContracts9.V2.Governance`

- `get()`: `GET /api/v2/governance`
- `replace(_:)`: `PUT /api/v2/governance`

### `DatadogContracts9.V2.Governance.Config`

- `get()`: `GET /api/v2/governance/config`

### `DatadogContracts9.V2.Governance.Control`

- `list()`: `GET /api/v2/governance/control`
- `get(detectionType:)`: `GET /api/v2/governance/control/{detectionType}`
- `update(detectionType:_:)`: `PATCH /api/v2/governance/control/{detectionType}`

### `DatadogContracts9.V2.Governance.Control.Detections`

- `list(detectionType:_:)`: `GET /api/v2/governance/control/{detectionType}/detections`

### `DatadogContracts9.V2.Governance.Control.NotificationSettings`

- `get(detectionType:)`: `GET /api/v2/governance/control/{detectionType}/notification_settings`
- `update(detectionType:_:)`: `PUT /api/v2/governance/control/{detectionType}/notification_settings`

### `DatadogContracts9.V2.Governance.Detections`

- `get(detectionId:)`: `GET /api/v2/governance/detections/{detectionId}`
- `update(detectionId:_:)`: `PATCH /api/v2/governance/detections/{detectionId}`

### `DatadogContracts9.V2.Governance.Detections.Mitigate`

- `callAsFunction(_:)`: `POST /api/v2/governance/detections/mitigate`

### `DatadogContracts9.V2.Governance.Insights`

- `list(_:)`: `GET /api/v2/governance/insights`

### `DatadogContracts9.V2.Governance.NotificationSettings`

- `get()`: `GET /api/v2/governance/notification_settings`
- `update(_:)`: `PATCH /api/v2/governance/notification_settings`

### `DatadogContracts9.V2.Governance.TagRules`

- `list(_:)`: `GET /api/v2/governance/tag_rules`
- `create(_:)`: `POST /api/v2/governance/tag_rules`
- `get(ruleId:_:)`: `GET /api/v2/governance/tag_rules/{ruleId}`
- `update(ruleId:_:)`: `PATCH /api/v2/governance/tag_rules/{ruleId}`
- `delete(ruleId:_:)`: `DELETE /api/v2/governance/tag_rules/{ruleId}`

### `DatadogContracts9.V2.Governance.TagRules.Score`

- `get(ruleId:_:)`: `GET /api/v2/governance/tag_rules/{ruleId}/score`

### `DatadogContracts9.V2.Governance.TelemetryQuotas`

- `list()`: `GET /api/v2/governance/telemetry_quotas`
- `create(_:)`: `POST /api/v2/governance/telemetry_quotas`
- `get(quotaId:)`: `GET /api/v2/governance/telemetry_quotas/{quotaId}`
- `update(quotaId:_:)`: `PATCH /api/v2/governance/telemetry_quotas/{quotaId}`
- `delete(quotaId:)`: `DELETE /api/v2/governance/telemetry_quotas/{quotaId}`

## Laws

- `Datadog.API.Laws.reads(_:)`

## Left out

- The calls Datadog marks as unstable (`x-unstable`, about 800 of the 2,282) are there as any other, and nothing in Swift marks them: Datadog may change them without a new version. `Tests/Fixtures/v2.yaml` names them.
- The five calls that make a page for someone on call and act on it (`v2.onCall.pages.create`, and `acknowledge`, `escalate`, `reroute` and `resolve` of `v2.onCall.page`), and the one that sends events of Product Analytics (`v2.prodlytics.create`), stand at hosts that do not follow from the site. Make a client for each: `Datadog.onCallOrigin(host: "beige.oncall.datadoghq.eu")` and `Datadog.browserIntakeOrigin(host: "browser-intake-datadoghq.eu")` give the address.
- Logs, events, the address ranges and the OpenID configuration go to hosts of their own at the client's site, by themselves. That works where the client's origin is `api.` and a site.
- `Content-Encoding` is a header the caller states; the body is not compressed for it.
- Datadog's own clients turn pages into one sequence, try a refused call again and get a token from a cloud's identity. This package does none of these.

## Notice

This package is independent of Datadog: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from Datadog's own descriptions of its API, `Tests/Fixtures/v1.yaml` and `Tests/Fixtures/v2.yaml`, which are [those of DataDog/datadog-api-client-python](https://github.com/DataDog/datadog-api-client-python/tree/ecf7493ffb30269cb699f794e539300ae9d4619d/.generator/schemas), unchanged. They keep their own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`, with Datadog's `NOTICE` beside it); the AGPL and the commercial licence cover only what we add. `Tests/Fixtures/NOTICE.md` names what is corrected in them, and from which source.

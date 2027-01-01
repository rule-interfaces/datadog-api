#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_14
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts14.V1.Downtime.Cancel.ByScope.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Downtime.Cancel.ByScope.Run.route) }
            Self.record("DatadogContracts14.V1.Downtime.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Downtime.List.route) }
            Self.record("DatadogContracts14.V1.Downtime.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Downtime.Create.route) }
            Self.record("DatadogContracts14.V1.Downtime.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Downtime.Get.route) }
            Self.record("DatadogContracts14.V1.Downtime.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Downtime.Update.route) }
            Self.record("DatadogContracts14.V1.Downtime.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Downtime.Delete.route) }
            Self.record("DatadogContracts14.V1.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Events.List.route) }
            Self.record("DatadogContracts14.V1.Events.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Events.Create.route) }
            Self.record("DatadogContracts14.V1.Events.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Events.Get.route) }
            Self.record("DatadogContracts14.V1.Graph.Snapshot.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Graph.Snapshot.Get.route) }
            Self.record("DatadogContracts14.V1.Host.Mute.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Host.Mute.route) }
            Self.record("DatadogContracts14.V1.Host.Unmute.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Host.Unmute.route) }
            Self.record("DatadogContracts14.V1.Hosts.Totals.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Hosts.Totals.Get.route) }
            Self.record("DatadogContracts14.V1.Hosts.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Hosts.List.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.AvailableNamespaceRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Aws.AvailableNamespaceRules.List.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Aws.EventBridge.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.EventBridge.List.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.EventBridge.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.EventBridge.Create.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.EventBridge.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.EventBridge.Delete.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Filtering.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Filtering.List.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Filtering.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Filtering.Create.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Filtering.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Filtering.Delete.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.GenerateNewExternalId.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Aws.GenerateNewExternalId.Update.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Aws.Logs.CheckAsync.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Logs.CheckAsync.Run.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Logs.Services.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Logs.Services.List.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Logs.Services.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Logs.Services.Create.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Logs.ServicesAsync.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Logs.ServicesAsync.Create.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Aws.Logs.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Logs.List.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Logs.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Logs.Create.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Logs.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Logs.Delete.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.List.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Create.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Update.route) }
            Self.record("DatadogContracts14.V1.Integration.Aws.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Aws.Delete.route) }
            Self.record("DatadogContracts14.V1.Integration.Azure.HostFilters.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Azure.HostFilters.Create.route) }
            Self.record("DatadogContracts14.V1.Integration.Azure.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Azure.List.route) }
            Self.record("DatadogContracts14.V1.Integration.Azure.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Azure.Create.route) }
            Self.record("DatadogContracts14.V1.Integration.Azure.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Azure.Update.route) }
            Self.record("DatadogContracts14.V1.Integration.Azure.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Azure.Delete.route) }
            Self.record("DatadogContracts14.V1.Integration.Gcp.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Gcp.List.route) }
            Self.record("DatadogContracts14.V1.Integration.Gcp.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Gcp.Create.route) }
            Self.record("DatadogContracts14.V1.Integration.Gcp.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Gcp.Update.route) }
            Self.record("DatadogContracts14.V1.Integration.Gcp.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Integration.Gcp.Delete.route) }
            Self.record("DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Create.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Get.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Replace.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Delete.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.List.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.Create.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.Get.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.Update.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.Delete.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Create.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Get.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Update.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Delete.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Create.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Get.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Update.route", expected: 2) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Update.route)
            }
            Self.record("DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Delete.route)
            }
            Self.record("DatadogContracts14.V1.LogsQueries.List.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.LogsQueries.List.Run.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.IndexOrder.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.IndexOrder.Get.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.IndexOrder.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.IndexOrder.Replace.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.Indexes.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.Indexes.List.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.Indexes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.Indexes.Create.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.Indexes.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.Indexes.Get.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.Indexes.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.Indexes.Replace.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.Indexes.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.Indexes.Delete.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.PipelineOrder.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.PipelineOrder.Get.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.PipelineOrder.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.PipelineOrder.Replace.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.Pipelines.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.Pipelines.List.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.Pipelines.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.Pipelines.Create.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.Pipelines.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.Pipelines.Get.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.Pipelines.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.Pipelines.Replace.route) }
            Self.record("DatadogContracts14.V1.Logs.Config.Pipelines.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Logs.Config.Pipelines.Delete.route) }
            Self.record("DatadogContracts14.V1.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Metrics.List.route) }
            Self.record("DatadogContracts14.V1.Metrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Metrics.Get.route) }
            Self.record("DatadogContracts14.V1.Metrics.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Metrics.Update.route) }
            Self.record("DatadogContracts14.V1.Monitor.CanDelete.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Monitor.CanDelete.Get.route) }
            Self.record("DatadogContracts14.V1.Monitor.Groups.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Monitor.Groups.Search.Run.route) }
            Self.record("DatadogContracts14.V1.Monitor.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Monitor.Search.Run.route) }
            Self.record("DatadogContracts14.V1.Monitor.Validate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Monitor.Validate.Run.route) }
            Self.record("DatadogContracts14.V1.Monitor.Downtimes.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Monitor.Downtimes.List.route) }
            Self.record("DatadogContracts14.V1.Monitor.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Monitor.List.route) }
            Self.record("DatadogContracts14.V1.Monitor.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Monitor.Create.route) }
            Self.record("DatadogContracts14.V1.Monitor.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Monitor.Get.route) }
            Self.record("DatadogContracts14.V1.Monitor.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Monitor.Update.route) }
            Self.record("DatadogContracts14.V1.Monitor.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Monitor.Delete.route) }
            Self.record("DatadogContracts14.V1.Monitor.ValidateMonitorId.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Monitor.ValidateMonitorId.route) }
            Self.record("DatadogContracts14.V1.Notebooks.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Notebooks.List.route) }
            Self.record("DatadogContracts14.V1.Notebooks.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Notebooks.Create.route) }
            Self.record("DatadogContracts14.V1.Notebooks.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Notebooks.Get.route) }
            Self.record("DatadogContracts14.V1.Notebooks.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Notebooks.Replace.route) }
            Self.record("DatadogContracts14.V1.Notebooks.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Notebooks.Delete.route) }
            Self.record("DatadogContracts14.V1.Org.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Org.List.route) }
            Self.record("DatadogContracts14.V1.Org.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Org.Create.route) }
            Self.record("DatadogContracts14.V1.Org.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Org.Get.route) }
            Self.record("DatadogContracts14.V1.Org.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Org.Update.route) }
            Self.record("DatadogContracts14.V1.Org.Downgrade.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Org.Downgrade.route) }
            Self.record("DatadogContracts14.V1.Org.IdpMetadata.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Org.IdpMetadata.route) }
            Self.record("DatadogContracts14.V1.Query.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Query.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts14.V1.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Search.Run.route) }
            Self.record("DatadogContracts14.V1.SecurityAnalytics.Signals.AddToIncident.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts14.V1.SecurityAnalytics.Signals.AddToIncident.Update.route)
            }
            Self.record("DatadogContracts14.V1.SecurityAnalytics.Signals.Assignee.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts14.V1.SecurityAnalytics.Signals.Assignee.Update.route)
            }
            Self.record("DatadogContracts14.V1.SecurityAnalytics.Signals.State.Update.route", expected: 4) { Benchmark.consume(DatadogContracts14.V1.SecurityAnalytics.Signals.State.Update.route) }
            Self.record("DatadogContracts14.V1.Series.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Series.Create.route) }
            Self.record("DatadogContracts14.V1.Slo.BulkDelete.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.BulkDelete.Run.route) }
            Self.record("DatadogContracts14.V1.Slo.CanDelete.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.CanDelete.Get.route) }
            Self.record("DatadogContracts14.V1.Slo.Correction.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.Correction.List.route) }
            Self.record("DatadogContracts14.V1.Slo.Correction.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.Correction.Create.route) }
            Self.record("DatadogContracts14.V1.Slo.Correction.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.Correction.Get.route) }
            Self.record("DatadogContracts14.V1.Slo.Correction.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.Correction.Update.route) }
            Self.record("DatadogContracts14.V1.Slo.Correction.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.Correction.Delete.route) }
            Self.record("DatadogContracts14.V1.Slo.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.Search.Run.route) }
            Self.record("DatadogContracts14.V1.Slo.Corrections.List.route", expected: 4) { Benchmark.consume(DatadogContracts14.V1.Slo.Corrections.List.route) }
            Self.record("DatadogContracts14.V1.Slo.History.Get.route", expected: 4) { Benchmark.consume(DatadogContracts14.V1.Slo.History.Get.route) }
            Self.record("DatadogContracts14.V1.Slo.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.List.route) }
            Self.record("DatadogContracts14.V1.Slo.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.Create.route) }
            Self.record("DatadogContracts14.V1.Slo.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Slo.Get.route) }
            Self.record("DatadogContracts14.V1.Slo.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.Replace.route) }
            Self.record("DatadogContracts14.V1.Slo.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Slo.Delete.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Ci.Batch.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Ci.Batch.Get.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Locations.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Locations.List.route) }
            Self.record("DatadogContracts14.V1.Synthetics.PrivateLocations.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Synthetics.PrivateLocations.Create.route) }
            Self.record("DatadogContracts14.V1.Synthetics.PrivateLocations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Synthetics.PrivateLocations.Get.route) }
            Self.record("DatadogContracts14.V1.Synthetics.PrivateLocations.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Synthetics.PrivateLocations.Replace.route) }
            Self.record("DatadogContracts14.V1.Synthetics.PrivateLocations.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Synthetics.PrivateLocations.Delete.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Settings.DefaultLocations.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Synthetics.Settings.DefaultLocations.List.route)
            }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Api.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Api.Create.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Api.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Api.Get.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Api.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Api.Replace.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Browser.Results.GetPublicIdQuery.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Browser.Results.GetPublicIdQuery.route)
            }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Browser.Results.GetPublicIdResultId.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Browser.Results.GetPublicIdResultId.route)
            }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Browser.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Browser.Create.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Browser.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Browser.Get.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Browser.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Browser.Replace.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Delete.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Delete.Run.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Mobile.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Mobile.Create.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Mobile.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Mobile.Get.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Mobile.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Mobile.Replace.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Search.Run.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Trigger.Ci.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Trigger.Ci.Create.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Trigger.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Trigger.Run.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Uptimes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Uptimes.Create.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Results.GetPublicIdQuery.route", expected: 4) {
                Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Results.GetPublicIdQuery.route)
            }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Results.GetPublicIdResultId.route", expected: 4) {
                Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Results.GetPublicIdResultId.route)
            }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Status.Update.route", expected: 4) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Status.Update.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.List.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Get.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Tests.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Tests.Update.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Variables.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Variables.List.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("DatadogContracts14.V1.Synthetics.Variables.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Variables.Create.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Variables.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Variables.Get.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Variables.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Variables.Update.route) }
            Self.record("DatadogContracts14.V1.Synthetics.Variables.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V1.Synthetics.Variables.Delete.route) }
        }
    }
#endif

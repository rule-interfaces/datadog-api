#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_22
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts22.V1.ApiKey.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.ApiKey.List.route) }
            Self.record("DatadogContracts22.V1.ApiKey.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.ApiKey.Create.route) }
            Self.record("DatadogContracts22.V1.ApiKey.Get.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.ApiKey.Get.route) }
            Self.record("DatadogContracts22.V1.ApiKey.Update.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.ApiKey.Update.route) }
            Self.record("DatadogContracts22.V1.ApiKey.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.ApiKey.Delete.route) }
            Self.record("DatadogContracts22.V1.ApplicationKey.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.ApplicationKey.List.route) }
            Self.record("DatadogContracts22.V1.ApplicationKey.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.ApplicationKey.Create.route) }
            Self.record("DatadogContracts22.V1.ApplicationKey.Get.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.ApplicationKey.Get.route) }
            Self.record("DatadogContracts22.V1.ApplicationKey.Update.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.ApplicationKey.Update.route) }
            Self.record("DatadogContracts22.V1.ApplicationKey.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.ApplicationKey.Delete.route) }
            Self.record("DatadogContracts22.V1.CheckRun.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.CheckRun.Create.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Lists.Manual.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Lists.Manual.List.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Lists.Manual.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Lists.Manual.Create.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Lists.Manual.Get.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Lists.Manual.Get.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Lists.Manual.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Lists.Manual.Replace.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Lists.Manual.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Lists.Manual.Delete.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Public.Invitation.Get.route", expected: 3) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Public.Invitation.Get.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Public.Invitation.Create.route", expected: 3) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Public.Invitation.Create.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Public.Invitation.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Public.Invitation.Delete.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Public.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Public.Create.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Public.Get.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Public.Get.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Public.Update.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Public.Update.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Public.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Public.Delete.route) }
            Self.record("DatadogContracts22.V1.Dashboard.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.List.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Create.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Update.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Update.route) }
            Self.record("DatadogContracts22.V1.Dashboard.DeleteRequest.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.DeleteRequest.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Get.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Get.route) }
            Self.record("DatadogContracts22.V1.Dashboard.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.Replace.route) }
            Self.record("DatadogContracts22.V1.Dashboard.DeleteDashboardId.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Dashboard.DeleteDashboardId.route) }
            Self.record("DatadogContracts22.V1.DistributionPoints.Create.route", expected: 3) { Benchmark.consume(DatadogContracts22.V1.DistributionPoints.Create.route) }
            Self.record("DatadogContracts22.V1.Downtime.Cancel.ByScope.Run.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Downtime.Cancel.ByScope.Run.route) }
            Self.record("DatadogContracts22.V1.Downtime.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Downtime.List.route) }
            Self.record("DatadogContracts22.V1.Downtime.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Downtime.Create.route) }
            Self.record("DatadogContracts22.V1.Downtime.Get.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Downtime.Get.route) }
            Self.record("DatadogContracts22.V1.Downtime.Update.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Downtime.Update.route) }
            Self.record("DatadogContracts22.V1.Downtime.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Downtime.Delete.route) }
            Self.record("DatadogContracts22.V1.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Events.List.route) }
            Self.record("DatadogContracts22.V1.Events.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Events.Create.route) }
            Self.record("DatadogContracts22.V1.Events.Get.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Events.Get.route) }
            Self.record("DatadogContracts22.V1.Graph.Snapshot.Get.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Graph.Snapshot.Get.route) }
            Self.record("DatadogContracts22.V1.Host.Mute.route", expected: 3) { Benchmark.consume(DatadogContracts22.V1.Host.Mute.route) }
            Self.record("DatadogContracts22.V1.Host.Unmute.route", expected: 3) { Benchmark.consume(DatadogContracts22.V1.Host.Unmute.route) }
            Self.record("DatadogContracts22.V1.Hosts.Totals.Get.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Hosts.Totals.Get.route) }
            Self.record("DatadogContracts22.V1.Hosts.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Hosts.List.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.AvailableNamespaceRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Aws.AvailableNamespaceRules.List.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Aws.EventBridge.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.EventBridge.List.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.EventBridge.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.EventBridge.Create.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.EventBridge.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.EventBridge.Delete.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.Filtering.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Filtering.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts22.V1.Integration.Aws.Filtering.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Filtering.Create.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.Filtering.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Filtering.Delete.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId.Update.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Aws.Logs.CheckAsync.Run.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Logs.CheckAsync.Run.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.Logs.Services.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Logs.Services.List.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.Logs.Services.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Logs.Services.Create.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.Logs.ServicesAsync.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Logs.ServicesAsync.Create.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Aws.Logs.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Logs.List.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.Logs.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Logs.Create.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.Logs.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Logs.Delete.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.List.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Create.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.Update.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Update.route) }
            Self.record("DatadogContracts22.V1.Integration.Aws.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Aws.Delete.route) }
            Self.record("DatadogContracts22.V1.Integration.Azure.HostFilters.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Azure.HostFilters.Create.route) }
            Self.record("DatadogContracts22.V1.Integration.Azure.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Azure.List.route) }
            Self.record("DatadogContracts22.V1.Integration.Azure.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Azure.Create.route) }
            Self.record("DatadogContracts22.V1.Integration.Azure.Update.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Azure.Update.route) }
            Self.record("DatadogContracts22.V1.Integration.Azure.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Azure.Delete.route) }
            Self.record("DatadogContracts22.V1.Integration.Gcp.List.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Gcp.List.route) }
            Self.record("DatadogContracts22.V1.Integration.Gcp.Create.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Gcp.Create.route) }
            Self.record("DatadogContracts22.V1.Integration.Gcp.Update.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Gcp.Update.route) }
            Self.record("DatadogContracts22.V1.Integration.Gcp.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.Integration.Gcp.Delete.route) }
            Self.record("DatadogContracts22.V1.Integration.Pagerduty.Configuration.Services.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Pagerduty.Configuration.Services.Create.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Pagerduty.Configuration.Services.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Pagerduty.Configuration.Services.Get.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Pagerduty.Configuration.Services.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Pagerduty.Configuration.Services.Replace.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Pagerduty.Configuration.Services.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Pagerduty.Configuration.Services.Delete.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.List.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Create.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Get.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Update.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Delete.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables.Create.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables.Get.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables.Update.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables.Delete.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Create.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Get.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Update.route", expected: 2) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Update.route)
            }
            Self.record("DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Delete.route)
            }
            Self.record("DatadogContracts22.V1.LogsQueries.List.Run.route", expected: 2) { Benchmark.consume(DatadogContracts22.V1.LogsQueries.List.Run.route) }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_23
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts23.V1.Logs.Config.IndexOrder.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.IndexOrder.Get.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.IndexOrder.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.IndexOrder.Replace.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.Indexes.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.Indexes.List.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.Indexes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.Indexes.Create.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.Indexes.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.Indexes.Get.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.Indexes.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.Indexes.Replace.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.Indexes.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.Indexes.Delete.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.PipelineOrder.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.PipelineOrder.Get.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.PipelineOrder.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.PipelineOrder.Replace.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.Pipelines.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.Pipelines.List.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.Pipelines.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.Pipelines.Create.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.Pipelines.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.Pipelines.Get.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.Pipelines.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.Pipelines.Replace.route) }
            Self.record("DatadogContracts23.V1.Logs.Config.Pipelines.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Logs.Config.Pipelines.Delete.route) }
            Self.record("DatadogContracts23.V1.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Metrics.List.route) }
            Self.record("DatadogContracts23.V1.Metrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Metrics.Get.route) }
            Self.record("DatadogContracts23.V1.Metrics.Update.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Metrics.Update.route) }
            Self.record("DatadogContracts23.V1.Monitor.CanDelete.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Monitor.CanDelete.Get.route) }
            Self.record("DatadogContracts23.V1.Monitor.Groups.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Monitor.Groups.Search.Run.route) }
            Self.record("DatadogContracts23.V1.Monitor.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Monitor.Search.Run.route) }
            Self.record("DatadogContracts23.V1.Monitor.Validate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Monitor.Validate.Run.route) }
            Self.record("DatadogContracts23.V1.Monitor.Downtimes.List.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Monitor.Downtimes.List.route) }
            Self.record("DatadogContracts23.V1.Monitor.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Monitor.List.route) }
            Self.record("DatadogContracts23.V1.Monitor.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Monitor.Create.route) }
            Self.record("DatadogContracts23.V1.Monitor.Get.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Monitor.Get.route) }
            Self.record("DatadogContracts23.V1.Monitor.Update.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Monitor.Update.route) }
            Self.record("DatadogContracts23.V1.Monitor.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Monitor.Delete.route) }
            Self.record("DatadogContracts23.V1.Monitor.ValidateMonitorId.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Monitor.ValidateMonitorId.route) }
            Self.record("DatadogContracts23.V1.Notebooks.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Notebooks.List.route) }
            Self.record("DatadogContracts23.V1.Notebooks.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Notebooks.Create.route) }
            Self.record("DatadogContracts23.V1.Notebooks.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Notebooks.Get.route) }
            Self.record("DatadogContracts23.V1.Notebooks.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Notebooks.Replace.route) }
            Self.record("DatadogContracts23.V1.Notebooks.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Notebooks.Delete.route) }
            Self.record("DatadogContracts23.V1.Org.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Org.List.route) }
            Self.record("DatadogContracts23.V1.Org.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Org.Create.route) }
            Self.record("DatadogContracts23.V1.Org.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Org.Get.route) }
            Self.record("DatadogContracts23.V1.Org.Update.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Org.Update.route) }
            Self.record("DatadogContracts23.V1.Org.Downgrade.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Org.Downgrade.route) }
            Self.record("DatadogContracts23.V1.Org.IdpMetadata.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Org.IdpMetadata.route) }
            Self.record("DatadogContracts23.V1.Query.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Query.Get.route) }
            Self.record("DatadogContracts23.V1.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Search.Run.route) }
            Self.record("DatadogContracts23.V1.SecurityAnalytics.Signals.AddToIncident.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts23.V1.SecurityAnalytics.Signals.AddToIncident.Update.route)
            }
            Self.record("DatadogContracts23.V1.SecurityAnalytics.Signals.Assignee.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts23.V1.SecurityAnalytics.Signals.Assignee.Update.route)
            }
            Self.record("DatadogContracts23.V1.SecurityAnalytics.Signals.State.Update.route", expected: 4) { Benchmark.consume(DatadogContracts23.V1.SecurityAnalytics.Signals.State.Update.route) }
            Self.record("DatadogContracts23.V1.Series.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Series.Create.route) }
            Self.record("DatadogContracts23.V1.Slo.BulkDelete.Run.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.BulkDelete.Run.route) }
            Self.record("DatadogContracts23.V1.Slo.CanDelete.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.CanDelete.Get.route) }
            Self.record("DatadogContracts23.V1.Slo.Correction.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.Correction.List.route) }
            Self.record("DatadogContracts23.V1.Slo.Correction.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.Correction.Create.route) }
            Self.record("DatadogContracts23.V1.Slo.Correction.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.Correction.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts23.V1.Slo.Correction.Update.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.Correction.Update.route) }
            Self.record("DatadogContracts23.V1.Slo.Correction.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.Correction.Delete.route) }
            Self.record("DatadogContracts23.V1.Slo.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.Search.Run.route) }
            Self.record("DatadogContracts23.V1.Slo.Corrections.List.route", expected: 4) { Benchmark.consume(DatadogContracts23.V1.Slo.Corrections.List.route) }
            Self.record("DatadogContracts23.V1.Slo.History.Get.route", expected: 4) { Benchmark.consume(DatadogContracts23.V1.Slo.History.Get.route) }
            Self.record("DatadogContracts23.V1.Slo.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.List.route) }
            Self.record("DatadogContracts23.V1.Slo.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.Create.route) }
            Self.record("DatadogContracts23.V1.Slo.Get.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Slo.Get.route) }
            Self.record("DatadogContracts23.V1.Slo.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.Replace.route) }
            Self.record("DatadogContracts23.V1.Slo.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Slo.Delete.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Ci.Batch.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Ci.Batch.Get.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Locations.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Locations.List.route) }
            Self.record("DatadogContracts23.V1.Synthetics.PrivateLocations.Create.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Synthetics.PrivateLocations.Create.route) }
            Self.record("DatadogContracts23.V1.Synthetics.PrivateLocations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Synthetics.PrivateLocations.Get.route) }
            Self.record("DatadogContracts23.V1.Synthetics.PrivateLocations.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Synthetics.PrivateLocations.Replace.route) }
            Self.record("DatadogContracts23.V1.Synthetics.PrivateLocations.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Synthetics.PrivateLocations.Delete.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Settings.DefaultLocations.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts23.V1.Synthetics.Settings.DefaultLocations.List.route)
            }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Api.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Api.Create.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Api.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Api.Get.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Api.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Api.Replace.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Browser.Results.GetPublicIdQuery.route", expected: 3) {
                Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Browser.Results.GetPublicIdQuery.route)
            }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Browser.Results.GetPublicIdResultId.route", expected: 3) {
                Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Browser.Results.GetPublicIdResultId.route)
            }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Browser.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Browser.Create.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Browser.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Browser.Get.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Browser.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Browser.Replace.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Delete.Run.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Delete.Run.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Mobile.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Mobile.Create.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Mobile.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Mobile.Get.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Mobile.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Mobile.Replace.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Search.Run.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Trigger.Ci.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Trigger.Ci.Create.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Trigger.Run.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Trigger.Run.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Uptimes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Uptimes.Create.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Results.GetPublicIdQuery.route", expected: 4) {
                Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Results.GetPublicIdQuery.route)
            }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Results.GetPublicIdResultId.route", expected: 4) {
                Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Results.GetPublicIdResultId.route)
            }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Status.Update.route", expected: 4) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Status.Update.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.List.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Get.route", expected: 3) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Get.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Tests.Update.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Tests.Update.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Variables.List.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Variables.List.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Variables.Create.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Variables.Create.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Variables.Get.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Variables.Get.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Variables.Update.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Variables.Update.route) }
            Self.record("DatadogContracts23.V1.Synthetics.Variables.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts23.V1.Synthetics.Variables.Delete.route) }
        }
    }
#endif

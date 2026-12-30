#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_7
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts7.V2.CurrentUser.ApplicationKeys.List.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.CurrentUser.ApplicationKeys.List.route) }
            Self.record("DatadogContracts7.V2.CurrentUser.ApplicationKeys.Create.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.CurrentUser.ApplicationKeys.Create.route) }
            Self.record("DatadogContracts7.V2.CurrentUser.ApplicationKeys.Get.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.CurrentUser.ApplicationKeys.Get.route) }
            Self.record("DatadogContracts7.V2.CurrentUser.ApplicationKeys.Update.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.CurrentUser.ApplicationKeys.Update.route) }
            Self.record("DatadogContracts7.V2.CurrentUser.ApplicationKeys.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.CurrentUser.ApplicationKeys.Delete.route) }
            Self.record("DatadogContracts7.V2.CurrentUser.Get.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.CurrentUser.Get.route) }
            Self.record("DatadogContracts7.V2.CurrentUser.Update.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.CurrentUser.Update.route) }
            Self.record("DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.List.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.List.route) }
            Self.record("DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Create.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Create.route) }
            Self.record("DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Update.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Update.route) }
            Self.record("DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Delete.route) }
            Self.record("DatadogContracts7.V2.Dashboard.Shared.SecureEmbed.Create.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dashboard.Shared.SecureEmbed.Create.route) }
            Self.record("DatadogContracts7.V2.Dashboard.Shared.SecureEmbed.Get.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dashboard.Shared.SecureEmbed.Get.route) }
            Self.record("DatadogContracts7.V2.Dashboard.Shared.SecureEmbed.Update.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dashboard.Shared.SecureEmbed.Update.route) }
            Self.record("DatadogContracts7.V2.Dashboard.Shared.SecureEmbed.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dashboard.Shared.SecureEmbed.Delete.route) }
            Self.record("DatadogContracts7.V2.Dashboard.Shared.List.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dashboard.Shared.List.route) }
            Self.record("DatadogContracts7.V2.Dashboards.Usage.List.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dashboards.Usage.List.route) }
            Self.record("DatadogContracts7.V2.Dashboards.Usage.Get.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dashboards.Usage.Get.route) }
            Self.record("DatadogContracts7.V2.DataCapture.Configuration.Get.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.DataCapture.Configuration.Get.route) }
            Self.record("DatadogContracts7.V2.DataCapture.Overrides.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.DataCapture.Overrides.Create.route) }
            Self.record("DatadogContracts7.V2.DataCapture.Overrides.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.DataCapture.Overrides.Replace.route) }
            Self.record("DatadogContracts7.V2.DataCapture.Overrides.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.DataCapture.Overrides.Delete.route) }
            Self.record("DatadogContracts7.V2.DataObservability.Monitors.Runs.Status.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts7.V2.DataObservability.Monitors.Runs.Status.Get.route)
            }
            Self.record("DatadogContracts7.V2.DataObservability.Monitors.Run.route", expected: 4) { Benchmark.consume(DatadogContracts7.V2.DataObservability.Monitors.Run.route) }
            Self.record("DatadogContracts7.V2.Datasets.List.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Datasets.List.route) }
            Self.record("DatadogContracts7.V2.Datasets.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Datasets.Create.route) }
            Self.record("DatadogContracts7.V2.Datasets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Datasets.Get.route) }
            Self.record("DatadogContracts7.V2.Datasets.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Datasets.Replace.route) }
            Self.record("DatadogContracts7.V2.Datasets.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Datasets.Delete.route) }
            Self.record("DatadogContracts7.V2.Ddsql.Query.Tabular.Fetch.Run.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Ddsql.Query.Tabular.Fetch.Run.route) }
            Self.record("DatadogContracts7.V2.Ddsql.Query.Tabular.Run.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Ddsql.Query.Tabular.Run.route) }
            Self.record("DatadogContracts7.V2.Deletion.Data.Update.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Deletion.Data.Update.route) }
            Self.record("DatadogContracts7.V2.Deletion.Requests.Cancel.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Deletion.Requests.Cancel.Replace.route) }
            Self.record("DatadogContracts7.V2.Deletion.Requests.List.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Deletion.Requests.List.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Inferred.Ignored.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Inferred.Ignored.Delete.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Inferred.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Inferred.Search.Run.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Inferred.Ignore.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Inferred.Ignore.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Search.Run.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Suites.Batch.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Suites.Batch.Create.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Variants.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Variants.Replace.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Variants.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Variants.Delete.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.RecommendedTests.List.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.RecommendedTests.List.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Create.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Get.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Get.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Replace.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Delete.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.VariantsJourneyId.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.VariantsJourneyId.route) }
            Self.record("DatadogContracts7.V2.Dem.Journeys.Suite.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.Dem.Journeys.Suite.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.List.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.List.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.Evaluations.List.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Evaluations.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts7.V2.DeploymentGates.Rules.GetGateId.route", expected: 5) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Rules.GetGateId.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.Rules.Create.route", expected: 4) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Rules.Create.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.Rules.GetGateIdId.route", expected: 4) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Rules.GetGateIdId.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.Rules.Replace.route", expected: 4) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Rules.Replace.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.Rules.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Rules.Delete.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.List.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.List.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.Create.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Create.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.Get.route", expected: 4) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Get.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Replace.route) }
            Self.record("DatadogContracts7.V2.DeploymentGates.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.DeploymentGates.Delete.route) }
            Self.record("DatadogContracts7.V2.Deployments.Gates.Evaluation.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Deployments.Gates.Evaluation.Create.route) }
            Self.record("DatadogContracts7.V2.Deployments.Gates.Evaluation.Get.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Deployments.Gates.Evaluation.Get.route) }
            Self.record("DatadogContracts7.V2.DomainAllowlist.Get.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.DomainAllowlist.Get.route) }
            Self.record("DatadogContracts7.V2.DomainAllowlist.Update.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.DomainAllowlist.Update.route) }
            Self.record("DatadogContracts7.V2.Dora.Deployment.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Deployment.Create.route) }
            Self.record("DatadogContracts7.V2.Dora.Deployment.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Deployment.Delete.route) }
            Self.record("DatadogContracts7.V2.Dora.Deployments.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Deployments.Create.route) }
            Self.record("DatadogContracts7.V2.Dora.Deployments.UpdateRequest.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Deployments.UpdateRequest.route) }
            Self.record("DatadogContracts7.V2.Dora.Deployments.Get.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Deployments.Get.route) }
            Self.record("DatadogContracts7.V2.Dora.Deployments.UpdateDeploymentId.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Deployments.UpdateDeploymentId.route) }
            Self.record("DatadogContracts7.V2.Dora.Failure.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Failure.Create.route) }
            Self.record("DatadogContracts7.V2.Dora.Failure.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Failure.Delete.route) }
            Self.record("DatadogContracts7.V2.Dora.Failures.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Failures.Create.route) }
            Self.record("DatadogContracts7.V2.Dora.Failures.Get.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Failures.Get.route) }
            Self.record("DatadogContracts7.V2.Dora.Incident.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Dora.Incident.Create.route) }
            Self.record("DatadogContracts7.V2.Downtime.List.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Downtime.List.route) }
            Self.record("DatadogContracts7.V2.Downtime.Create.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Downtime.Create.route) }
            Self.record("DatadogContracts7.V2.Downtime.Get.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Downtime.Get.route) }
            Self.record("DatadogContracts7.V2.Downtime.Update.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Downtime.Update.route) }
            Self.record("DatadogContracts7.V2.Downtime.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Downtime.Delete.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Ingestion.SkipReasons.List.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Ingestion.SkipReasons.List.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Get.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Get.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.Search.Run.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.Assignee.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.Assignee.Replace.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.Assignee.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.Assignee.Delete.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.Impact.Accounts.Get.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.Impact.Accounts.Get.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.Impact.Users.Get.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.Impact.Users.Get.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.Impact.Get.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.Impact.Get.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.State.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.State.Replace.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners.Create.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners.Create.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners.Delete.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.Get.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.Get.route) }
            Self.record("DatadogContracts7.V2.ErrorTracking.Issues.Snooze.route", expected: 3) { Benchmark.consume(DatadogContracts7.V2.ErrorTracking.Issues.Snooze.route) }
            Self.record("DatadogContracts7.V2.Eudm.Devices.List.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Eudm.Devices.List.route) }
            Self.record("DatadogContracts7.V2.Eudm.Devices.Get.route", expected: 2) { Benchmark.consume(DatadogContracts7.V2.Eudm.Devices.Get.route) }
        }
    }
#endif

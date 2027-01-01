#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts3.V2.Ddsql.Query.Tabular.Fetch.Run.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Ddsql.Query.Tabular.Fetch.Run.route) }
            Self.record("DatadogContracts3.V2.Ddsql.Query.Tabular.Run.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Ddsql.Query.Tabular.Run.route) }
            Self.record("DatadogContracts3.V2.Deletion.Data.Update.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Deletion.Data.Update.route) }
            Self.record("DatadogContracts3.V2.Deletion.Requests.Cancel.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Deletion.Requests.Cancel.Replace.route) }
            Self.record("DatadogContracts3.V2.Deletion.Requests.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Deletion.Requests.List.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Inferred.Ignored.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Inferred.Ignored.Delete.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Inferred.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Inferred.Search.Run.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Inferred.Ignore.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Inferred.Ignore.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Search.Run.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Suites.Batch.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Suites.Batch.Create.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Variants.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Variants.Replace.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Variants.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Variants.Delete.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.RecommendedTests.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.RecommendedTests.List.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Create.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Get.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Replace.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Delete.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.VariantsJourneyId.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.VariantsJourneyId.route) }
            Self.record("DatadogContracts3.V2.Dem.Journeys.Suite.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Dem.Journeys.Suite.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Evaluations.Rules.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Evaluations.Rules.List.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Evaluations.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Evaluations.List.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Rules.GetGateId.route", expected: 5) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Rules.GetGateId.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Rules.Create.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Rules.Create.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Rules.GetGateIdId.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Rules.GetGateIdId.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Rules.Replace.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Rules.Replace.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Rules.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Rules.Delete.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.List.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Create.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Get.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Get.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Replace.route) }
            Self.record("DatadogContracts3.V2.DeploymentGates.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.DeploymentGates.Delete.route) }
            Self.record("DatadogContracts3.V2.Deployments.Gates.Evaluation.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Deployments.Gates.Evaluation.Create.route) }
            Self.record("DatadogContracts3.V2.Deployments.Gates.Evaluation.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Deployments.Gates.Evaluation.Get.route) }
            Self.record("DatadogContracts3.V2.DomainAllowlist.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.DomainAllowlist.Get.route) }
            Self.record("DatadogContracts3.V2.DomainAllowlist.Update.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.DomainAllowlist.Update.route) }
            Self.record("DatadogContracts3.V2.Dora.Deployment.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Deployment.Create.route) }
            Self.record("DatadogContracts3.V2.Dora.Deployment.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Deployment.Delete.route) }
            Self.record("DatadogContracts3.V2.Dora.Deployments.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Deployments.Create.route) }
            Self.record("DatadogContracts3.V2.Dora.Deployments.UpdateRequest.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Deployments.UpdateRequest.route) }
            Self.record("DatadogContracts3.V2.Dora.Deployments.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Deployments.Get.route) }
            Self.record("DatadogContracts3.V2.Dora.Deployments.UpdateDeploymentId.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Deployments.UpdateDeploymentId.route) }
            Self.record("DatadogContracts3.V2.Dora.Failure.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Failure.Create.route) }
            Self.record("DatadogContracts3.V2.Dora.Failure.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Failure.Delete.route) }
            Self.record("DatadogContracts3.V2.Dora.Failures.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Failures.Create.route) }
            Self.record("DatadogContracts3.V2.Dora.Failures.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Failures.Get.route) }
            Self.record("DatadogContracts3.V2.Dora.Incident.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Dora.Incident.Create.route) }
            Self.record("DatadogContracts3.V2.Downtime.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Downtime.List.route) }
            Self.record("DatadogContracts3.V2.Downtime.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Downtime.Create.route) }
            Self.record("DatadogContracts3.V2.Downtime.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Downtime.Get.route) }
            Self.record("DatadogContracts3.V2.Downtime.Update.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Downtime.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts3.V2.Downtime.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Downtime.Delete.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.List.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Ingestion.Summary.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Ingestion.Summary.Get.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.Search.Run.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.Assignee.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.Assignee.Replace.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.Assignee.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.Assignee.Delete.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.Impact.Accounts.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.Impact.Accounts.Get.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.Impact.Users.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.Impact.Users.Get.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.Impact.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.Impact.Get.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.State.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.State.Replace.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.TeamOwners.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.TeamOwners.Create.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.TeamOwners.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.TeamOwners.Delete.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.Get.route) }
            Self.record("DatadogContracts3.V2.ErrorTracking.Issues.Snooze.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ErrorTracking.Issues.Snooze.route) }
            Self.record("DatadogContracts3.V2.Eudm.Devices.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Eudm.Devices.List.route) }
            Self.record("DatadogContracts3.V2.Eudm.Devices.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Eudm.Devices.Get.route) }
            Self.record("DatadogContracts3.V2.Events.Config.PipelineOrder.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.Config.PipelineOrder.Get.route) }
            Self.record("DatadogContracts3.V2.Events.Config.PipelineOrder.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.Config.PipelineOrder.Replace.route) }
            Self.record("DatadogContracts3.V2.Events.Config.Pipelines.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.Config.Pipelines.List.route) }
            Self.record("DatadogContracts3.V2.Events.Config.Pipelines.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.Config.Pipelines.Create.route) }
            Self.record("DatadogContracts3.V2.Events.Config.Pipelines.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.Config.Pipelines.Get.route) }
            Self.record("DatadogContracts3.V2.Events.Config.Pipelines.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.Config.Pipelines.Replace.route) }
            Self.record("DatadogContracts3.V2.Events.Config.Pipelines.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.Config.Pipelines.Delete.route) }
            Self.record("DatadogContracts3.V2.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.Search.Run.route) }
            Self.record("DatadogContracts3.V2.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.List.route) }
            Self.record("DatadogContracts3.V2.Events.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.Create.route) }
            Self.record("DatadogContracts3.V2.Events.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Events.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Policies.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Policies.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Results.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Results.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.TrafficSummary.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.TrafficSummary.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Create.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Update.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Update.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Delete.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Pause.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Pause.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Refresh.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Refresh.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Resume.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Resume.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Start.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Start.route) }
            Self.record("DatadogContracts3.V2.Experiments.Bandits.Stop.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Bandits.Stop.route) }
            Self.record("DatadogContracts3.V2.Experiments.ExposureSqlModels.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.ExposureSqlModels.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.ExposureSqlModels.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.ExposureSqlModels.Create.route) }
            Self.record("DatadogContracts3.V2.Experiments.ExposureSqlModels.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.ExposureSqlModels.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.ExposureSqlModels.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.ExposureSqlModels.Replace.route) }
            Self.record("DatadogContracts3.V2.Experiments.ExposureSqlModels.Archive.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.ExposureSqlModels.Archive.route) }
            Self.record("DatadogContracts3.V2.Experiments.ExposureSqlModels.Unarchive.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.ExposureSqlModels.Unarchive.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.AnalysisPlan.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.AnalysisPlan.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.AnalysisPlan.Update.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.AnalysisPlan.Update.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.Experiments.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.Experiments.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.Results.Refresh.Run.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.Results.Refresh.Run.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.Results.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.Results.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.Runs.Cancel.Run.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.Runs.Cancel.Run.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.ListQuery.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.ListQuery.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.CreateRequest.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.CreateRequest.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.Update.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.DeleteHoldoutId.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.DeleteHoldoutId.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.ListExperimentId.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.ListExperimentId.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.CreateExperimentId.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.CreateExperimentId.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.Replace.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.Replace.route) }
            Self.record("DatadogContracts3.V2.Experiments.Holdouts.DeleteExperimentId.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Holdouts.DeleteExperimentId.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricCollections.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricCollections.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricCollections.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricCollections.Create.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricCollections.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricCollections.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricCollections.Update.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricCollections.Update.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricCollections.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricCollections.Delete.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricSqlModels.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricSqlModels.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricSqlModels.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricSqlModels.Create.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricSqlModels.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricSqlModels.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricSqlModels.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricSqlModels.Replace.route) }
            Self.record("DatadogContracts3.V2.Experiments.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Metrics.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.Metrics.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Metrics.Create.route) }
            Self.record("DatadogContracts3.V2.Experiments.Metrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Metrics.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.Metrics.Update.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Metrics.Update.route) }
            Self.record("DatadogContracts3.V2.Experiments.Metrics.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Metrics.Delete.route) }
            Self.record("DatadogContracts3.V2.Experiments.Protocols.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Protocols.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.Protocols.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Protocols.Create.route) }
            Self.record("DatadogContracts3.V2.Experiments.Protocols.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Protocols.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.Protocols.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Protocols.Replace.route) }
            Self.record("DatadogContracts3.V2.Experiments.Protocols.Update.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Protocols.Update.route) }
            Self.record("DatadogContracts3.V2.Experiments.Protocols.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Protocols.Delete.route) }
            Self.record("DatadogContracts3.V2.Experiments.Protocols.Archive.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Protocols.Archive.route) }
            Self.record("DatadogContracts3.V2.Experiments.Protocols.Publish.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Protocols.Publish.route) }
            Self.record("DatadogContracts3.V2.Experiments.Results.Refresh.Query.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Results.Refresh.Query.route) }
            Self.record("DatadogContracts3.V2.Experiments.Results.Refresh.ExperimentId.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.Results.Refresh.ExperimentId.route) }
            Self.record("DatadogContracts3.V2.Experiments.Results.List.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.Results.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.SubjectTypes.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.SubjectTypes.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.SubjectTypes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.SubjectTypes.Create.route) }
            Self.record("DatadogContracts3.V2.Experiments.SubjectTypes.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.SubjectTypes.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.SubjectTypes.Update.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.SubjectTypes.Update.route) }
            Self.record("DatadogContracts3.V2.Experiments.SubjectTypes.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.SubjectTypes.Delete.route) }
            Self.record("DatadogContracts3.V2.Experiments.SubjectTypes.Default.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.SubjectTypes.Default.route) }
            Self.record("DatadogContracts3.V2.Experiments.AnalysisPlan.Get.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.AnalysisPlan.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.AnalysisPlan.Update.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.AnalysisPlan.Update.route) }
            Self.record("DatadogContracts3.V2.Experiments.Diagnostics.Get.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.Diagnostics.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricGroups.FromCollection.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.Experiments.MetricGroups.FromCollection.Update.route)
            }
            Self.record("DatadogContracts3.V2.Experiments.MetricGroups.List.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricGroups.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricGroups.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricGroups.Create.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricGroups.Update.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricGroups.Update.route) }
            Self.record("DatadogContracts3.V2.Experiments.MetricGroups.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.MetricGroups.Delete.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("DatadogContracts3.V2.Experiments.TrafficSummary.Get.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.Experiments.TrafficSummary.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.List.route) }
            Self.record("DatadogContracts3.V2.Experiments.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Create.route) }
            Self.record("DatadogContracts3.V2.Experiments.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Get.route) }
            Self.record("DatadogContracts3.V2.Experiments.Update.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Update.route) }
            Self.record("DatadogContracts3.V2.Experiments.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Experiments.Delete.route) }
            Self.record("DatadogContracts3.V2.Experiments.Cancel.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Cancel.route) }
            Self.record("DatadogContracts3.V2.Experiments.Conclude.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Conclude.route) }
            Self.record("DatadogContracts3.V2.Experiments.Start.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Experiments.Start.route) }
        }
    }
#endif

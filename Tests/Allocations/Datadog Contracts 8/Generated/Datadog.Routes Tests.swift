#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_8
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts8.V2.Events.Config.PipelineOrder.Get.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.Config.PipelineOrder.Get.route) }
            Self.record("DatadogContracts8.V2.Events.Config.PipelineOrder.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.Config.PipelineOrder.Replace.route) }
            Self.record("DatadogContracts8.V2.Events.Config.Pipelines.List.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.Config.Pipelines.List.route) }
            Self.record("DatadogContracts8.V2.Events.Config.Pipelines.Create.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.Config.Pipelines.Create.route) }
            Self.record("DatadogContracts8.V2.Events.Config.Pipelines.Get.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.Config.Pipelines.Get.route) }
            Self.record("DatadogContracts8.V2.Events.Config.Pipelines.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.Config.Pipelines.Replace.route) }
            Self.record("DatadogContracts8.V2.Events.Config.Pipelines.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.Config.Pipelines.Delete.route) }
            Self.record("DatadogContracts8.V2.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.Search.Run.route) }
            Self.record("DatadogContracts8.V2.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.List.route) }
            Self.record("DatadogContracts8.V2.Events.Create.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.Create.route) }
            Self.record("DatadogContracts8.V2.Events.Get.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Events.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Policies.List.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Policies.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Results.Get.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Results.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.TrafficSummary.Get.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.TrafficSummary.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.List.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Create.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Create.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Get.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Update.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Update.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Delete.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Pause.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Pause.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Refresh.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Refresh.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Resume.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Resume.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Start.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Start.route) }
            Self.record("DatadogContracts8.V2.Experiments.Bandits.Stop.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Bandits.Stop.route) }
            Self.record("DatadogContracts8.V2.Experiments.ExposureSqlModels.List.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.ExposureSqlModels.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.ExposureSqlModels.Create.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.ExposureSqlModels.Create.route) }
            Self.record("DatadogContracts8.V2.Experiments.ExposureSqlModels.Get.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.ExposureSqlModels.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.ExposureSqlModels.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.ExposureSqlModels.Replace.route) }
            Self.record("DatadogContracts8.V2.Experiments.ExposureSqlModels.Archive.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.ExposureSqlModels.Archive.route) }
            Self.record("DatadogContracts8.V2.Experiments.ExposureSqlModels.Unarchive.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.ExposureSqlModels.Unarchive.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan.Get.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan.Update.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan.Update.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.Experiments.List.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.Experiments.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.Results.Refresh.Run.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.Results.Refresh.Run.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.Results.List.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.Results.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.Runs.Cancel.Run.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.Runs.Cancel.Run.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.ListQuery.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.ListQuery.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.CreateRequest.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.CreateRequest.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.Update.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.DeleteHoldoutId.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.DeleteHoldoutId.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.ListExperimentId.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.ListExperimentId.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.CreateExperimentId.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.CreateExperimentId.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.Replace.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.Replace.route) }
            Self.record("DatadogContracts8.V2.Experiments.Holdouts.DeleteExperimentId.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Holdouts.DeleteExperimentId.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricCollections.List.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricCollections.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricCollections.Create.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricCollections.Create.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricCollections.Get.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricCollections.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricCollections.Update.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricCollections.Update.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricCollections.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricCollections.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts8.V2.Experiments.MetricSqlModels.List.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricSqlModels.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricSqlModels.Create.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricSqlModels.Create.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricSqlModels.Get.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricSqlModels.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricSqlModels.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricSqlModels.Replace.route) }
            Self.record("DatadogContracts8.V2.Experiments.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Metrics.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.Metrics.Create.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Metrics.Create.route) }
            Self.record("DatadogContracts8.V2.Experiments.Metrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Metrics.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.Metrics.Update.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Metrics.Update.route) }
            Self.record("DatadogContracts8.V2.Experiments.Metrics.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Metrics.Delete.route) }
            Self.record("DatadogContracts8.V2.Experiments.Protocols.List.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Protocols.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.Protocols.Create.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Protocols.Create.route) }
            Self.record("DatadogContracts8.V2.Experiments.Protocols.Get.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Protocols.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.Protocols.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Protocols.Replace.route) }
            Self.record("DatadogContracts8.V2.Experiments.Protocols.Update.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Protocols.Update.route) }
            Self.record("DatadogContracts8.V2.Experiments.Protocols.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Protocols.Delete.route) }
            Self.record("DatadogContracts8.V2.Experiments.Protocols.Archive.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Protocols.Archive.route) }
            Self.record("DatadogContracts8.V2.Experiments.Protocols.Publish.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Protocols.Publish.route) }
            Self.record("DatadogContracts8.V2.Experiments.Results.Refresh.Query.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Results.Refresh.Query.route) }
            Self.record("DatadogContracts8.V2.Experiments.Results.Refresh.ExperimentId.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.Results.Refresh.ExperimentId.route) }
            Self.record("DatadogContracts8.V2.Experiments.Results.List.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.Results.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.SubjectTypes.List.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.SubjectTypes.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.SubjectTypes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.SubjectTypes.Create.route) }
            Self.record("DatadogContracts8.V2.Experiments.SubjectTypes.Get.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.SubjectTypes.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.SubjectTypes.Update.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.SubjectTypes.Update.route) }
            Self.record("DatadogContracts8.V2.Experiments.SubjectTypes.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.SubjectTypes.Delete.route) }
            Self.record("DatadogContracts8.V2.Experiments.SubjectTypes.Default.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.SubjectTypes.Default.route) }
            Self.record("DatadogContracts8.V2.Experiments.AnalysisPlan.Get.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.AnalysisPlan.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.AnalysisPlan.Update.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.AnalysisPlan.Update.route) }
            Self.record("DatadogContracts8.V2.Experiments.Diagnostics.Get.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.Diagnostics.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricGroups.FromCollection.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts8.V2.Experiments.MetricGroups.FromCollection.Update.route)
            }
            Self.record("DatadogContracts8.V2.Experiments.MetricGroups.List.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricGroups.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricGroups.Create.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricGroups.Create.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricGroups.Update.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricGroups.Update.route) }
            Self.record("DatadogContracts8.V2.Experiments.MetricGroups.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.MetricGroups.Delete.route) }
            Self.record("DatadogContracts8.V2.Experiments.TrafficSummary.Get.route", expected: 4) { Benchmark.consume(DatadogContracts8.V2.Experiments.TrafficSummary.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.List.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.List.route) }
            Self.record("DatadogContracts8.V2.Experiments.Create.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Create.route) }
            Self.record("DatadogContracts8.V2.Experiments.Get.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Get.route) }
            Self.record("DatadogContracts8.V2.Experiments.Update.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Update.route) }
            Self.record("DatadogContracts8.V2.Experiments.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts8.V2.Experiments.Delete.route) }
            Self.record("DatadogContracts8.V2.Experiments.Cancel.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Cancel.route) }
            Self.record("DatadogContracts8.V2.Experiments.Conclude.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Conclude.route) }
            Self.record("DatadogContracts8.V2.Experiments.Start.route", expected: 3) { Benchmark.consume(DatadogContracts8.V2.Experiments.Start.route) }
        }
    }
#endif

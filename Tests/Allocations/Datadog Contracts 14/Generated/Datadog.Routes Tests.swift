#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_14
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration.Replace.route)
            }
            Self.record("DatadogContracts14.V2.Logs.Analytics.Aggregate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Analytics.Aggregate.Run.route) }
            Self.record("DatadogContracts14.V2.Logs.ArchiveSearches.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.ArchiveSearches.List.route) }
            Self.record("DatadogContracts14.V2.Logs.ArchiveSearches.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.ArchiveSearches.Create.route) }
            Self.record("DatadogContracts14.V2.Logs.ArchiveSearches.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.ArchiveSearches.Get.route) }
            Self.record("DatadogContracts14.V2.Logs.ArchiveSearches.Update.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.ArchiveSearches.Update.route) }
            Self.record("DatadogContracts14.V2.Logs.ArchiveSearches.Cancel.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Logs.ArchiveSearches.Cancel.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.ArchiveOrder.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.ArchiveOrder.Get.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.ArchiveOrder.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.ArchiveOrder.Replace.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Archives.Readers.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Archives.Readers.List.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Archives.Readers.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Archives.Readers.Create.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Archives.Readers.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Archives.Readers.Delete.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Archives.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Archives.List.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Archives.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Archives.Create.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Archives.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Archives.Get.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Archives.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Archives.Replace.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Archives.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Archives.Delete.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.CustomDestinations.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.CustomDestinations.List.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.CustomDestinations.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.CustomDestinations.Create.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.CustomDestinations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.CustomDestinations.Get.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.CustomDestinations.Update.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.CustomDestinations.Update.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.CustomDestinations.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.CustomDestinations.Delete.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Metrics.List.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Metrics.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Metrics.Create.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Metrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Metrics.Get.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Metrics.Update.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Metrics.Update.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.Metrics.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.Metrics.Delete.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.Role.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Role.Get.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.User.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.User.Get.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.List.route", expected: 5) {
                Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.List.route)
            }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Create.route)
            }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Delete.route)
            }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.List.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Create.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Get.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Replace.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.Update.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Update.route) }
            Self.record("DatadogContracts14.V2.Logs.Config.RestrictionQueries.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Delete.route) }
            Self.record("DatadogContracts14.V2.Logs.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Events.Search.Run.route) }
            Self.record("DatadogContracts14.V2.Logs.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Events.List.route) }
            Self.record("DatadogContracts14.V2.Logs.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.Create.route) }
            Self.record("DatadogContracts14.V2.Logs.CreateLogplex.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.CreateLogplex.route) }
            Self.record("DatadogContracts14.V2.Logs.CreateText.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Logs.CreateText.route) }
            Self.record("DatadogContracts14.V2.MaintenanceWindows.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.MaintenanceWindows.List.route) }
            Self.record("DatadogContracts14.V2.MaintenanceWindows.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.MaintenanceWindows.Create.route) }
            Self.record("DatadogContracts14.V2.MaintenanceWindows.Update.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.MaintenanceWindows.Update.route) }
            Self.record("DatadogContracts14.V2.MaintenanceWindows.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.MaintenanceWindows.Delete.route) }
            Self.record("DatadogContracts14.V2.Metrics.AgentFilteringEntries.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.AgentFilteringEntries.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.AgentFilteringRules.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.AgentFilteringRules.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.AgentFilteringRules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.AgentFilteringRules.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts14.V2.Metrics.AgentFilteringRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.AgentFilteringRules.Get.route) }
            Self.record("DatadogContracts14.V2.Metrics.AgentFilteringRules.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.AgentFilteringRules.Replace.route) }
            Self.record("DatadogContracts14.V2.Metrics.AgentFilteringRules.Update.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.AgentFilteringRules.Update.route) }
            Self.record("DatadogContracts14.V2.Metrics.AgentFilteringRules.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.AgentFilteringRules.Delete.route) }
            Self.record("DatadogContracts14.V2.Metrics.DerivedMetrics.Create.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Metrics.DerivedMetrics.Create.route) }
            Self.record("DatadogContracts14.V2.Metrics.DerivedMetrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Metrics.DerivedMetrics.Get.route) }
            Self.record("DatadogContracts14.V2.Metrics.DerivedMetrics.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Metrics.DerivedMetrics.Replace.route) }
            Self.record("DatadogContracts14.V2.Metrics.DerivedMetrics.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Metrics.DerivedMetrics.Delete.route) }
            Self.record("DatadogContracts14.V2.Metrics.FilteringRules.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Metrics.FilteringRules.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Create.route)
            }
            Self.record("DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Get.route)
            }
            Self.record("DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Delete.route)
            }
            Self.record("DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions.List.route)
            }
            Self.record("DatadogContracts14.V2.Metrics.Metadata.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Metrics.Metadata.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.ServerFilteringEntries.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.ServerFilteringEntries.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.ServerFilteringRules.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.ServerFilteringRules.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.ServerFilteringRules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.ServerFilteringRules.Create.route) }
            Self.record("DatadogContracts14.V2.Metrics.ServerFilteringRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.ServerFilteringRules.Get.route) }
            Self.record("DatadogContracts14.V2.Metrics.ServerFilteringRules.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.ServerFilteringRules.Replace.route) }
            Self.record("DatadogContracts14.V2.Metrics.ServerFilteringRules.Update.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.ServerFilteringRules.Update.route) }
            Self.record("DatadogContracts14.V2.Metrics.ServerFilteringRules.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.ServerFilteringRules.Delete.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagAggregationEstimates.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagAggregationEstimates.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagAggregationRules.List.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagAggregationRules.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagAggregationRules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagAggregationRules.Create.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagAggregationRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagAggregationRules.Get.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagAggregationRules.Update.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagAggregationRules.Update.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagAggregationRules.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagAggregationRules.Delete.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRules.Order.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRules.Order.Create.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRules.ListQuery.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRules.ListQuery.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRules.Create.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRules.Get.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRules.Update.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRules.Update.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRules.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRules.Delete.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRules.ListMetricName.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRules.ListMetricName.route) }
            Self.record("DatadogContracts14.V2.Metrics.ActiveConfigurations.List.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.ActiveConfigurations.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.AllTags.List.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.AllTags.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.Assets.List.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.Assets.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.Estimate.Get.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.Estimate.Get.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagCardinalities.List.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagCardinalities.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Get.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Get.route) }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Create.route)
            }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Replace.route)
            }
            Self.record("DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Delete.route)
            }
            Self.record("DatadogContracts14.V2.Metrics.Tags.List.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.Tags.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.Tags.Create.route", expected: 3) { Benchmark.consume(DatadogContracts14.V2.Metrics.Tags.Create.route) }
            Self.record("DatadogContracts14.V2.Metrics.Tags.Update.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.Tags.Update.route) }
            Self.record("DatadogContracts14.V2.Metrics.Tags.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.Tags.Delete.route) }
            Self.record("DatadogContracts14.V2.Metrics.Volumes.List.route", expected: 4) { Benchmark.consume(DatadogContracts14.V2.Metrics.Volumes.List.route) }
            Self.record("DatadogContracts14.V2.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts14.V2.Metrics.List.route) }
        }
    }
#endif

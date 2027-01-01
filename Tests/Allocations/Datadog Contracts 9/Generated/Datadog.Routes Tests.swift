#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_9
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts9.V2.ProductAnalytics.Accounts.FacetInfo.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Accounts.FacetInfo.Create.route)
            }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Accounts.Query.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Accounts.Query.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Analytics.List.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Analytics.List.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Analytics.Scalar.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Analytics.Scalar.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Analytics.Timeseries.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Analytics.Timeseries.Run.route)
            }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Journey.Funnel.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Journey.Funnel.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Journey.List.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Journey.List.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Journey.Scalar.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Journey.Scalar.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Journey.Timeseries.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Journey.Timeseries.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Retention.Grid.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Retention.Grid.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Retention.List.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Retention.List.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Retention.Scalar.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Retention.Scalar.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Retention.Timeseries.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Retention.Timeseries.Run.route)
            }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Sankey.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Sankey.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Users.EventFilteredQuery.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Users.EventFilteredQuery.Run.route)
            }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Users.FacetInfo.Create.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Users.FacetInfo.Create.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Users.Query.Run.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Users.Query.Run.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Users.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Users.Delete.route) }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Mapping.Connection.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Mapping.Connection.Create.route)
            }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Mapping.Connection.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Mapping.Connection.Update.route)
            }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Mapping.Connection.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Mapping.Connection.Delete.route)
            }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Mapping.Connections.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Mapping.Connections.List.route)
            }
            Self.record("DatadogContracts9.V2.ProductAnalytics.Mapping.Get.route", expected: 4) { Benchmark.consume(DatadogContracts9.V2.ProductAnalytics.Mapping.Get.route) }
            Self.record("DatadogContracts9.V2.ProductCatalog.Skus.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.ProductCatalog.Skus.List.route) }
            Self.record("DatadogContracts9.V2.ProviderModels.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.ProviderModels.List.route) }
            Self.record("DatadogContracts9.V2.Providers.Deletion.Get.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.Deletion.Get.route) }
            Self.record("DatadogContracts9.V2.Providers.Deletion.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.Deletion.Delete.route) }
            Self.record("DatadogContracts9.V2.Providers.ModelValue.Update.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.ModelValue.Update.route) }
            Self.record("DatadogContracts9.V2.Providers.ModelValue.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.ModelValue.Delete.route) }
            Self.record("DatadogContracts9.V2.Providers.ModelPricing.Get.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.ModelPricing.Get.route) }
            Self.record("DatadogContracts9.V2.Providers.ModelPricing.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.ModelPricing.Replace.route) }
            Self.record("DatadogContracts9.V2.Providers.ModelPricing.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.ModelPricing.Delete.route) }
            Self.record("DatadogContracts9.V2.Providers.Models.Bulk.Create.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.Models.Bulk.Create.route) }
            Self.record("DatadogContracts9.V2.Providers.Models.Pricing.Get.route", expected: 4) { Benchmark.consume(DatadogContracts9.V2.Providers.Models.Pricing.Get.route) }
            Self.record("DatadogContracts9.V2.Providers.Models.Pricing.Replace.route", expected: 4) { Benchmark.consume(DatadogContracts9.V2.Providers.Models.Pricing.Replace.route) }
            Self.record("DatadogContracts9.V2.Providers.Models.Pricing.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts9.V2.Providers.Models.Pricing.Delete.route) }
            Self.record("DatadogContracts9.V2.Providers.Models.List.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.Models.List.route) }
            Self.record("DatadogContracts9.V2.Providers.Models.Create.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.Models.Create.route) }
            Self.record("DatadogContracts9.V2.Providers.Models.Update.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.Models.Update.route) }
            Self.record("DatadogContracts9.V2.Providers.Models.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Providers.Models.Delete.route) }
            Self.record("DatadogContracts9.V2.Providers.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Providers.List.route) }
            Self.record("DatadogContracts9.V2.Providers.Create.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Providers.Create.route) }
            Self.record("DatadogContracts9.V2.Providers.Get.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Providers.Get.route) }
            Self.record("DatadogContracts9.V2.Providers.Update.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Providers.Update.route) }
            Self.record("DatadogContracts9.V2.Providers.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Providers.Delete.route) }
            Self.record("DatadogContracts9.V2.PrunedTrace.Get.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.PrunedTrace.Get.route) }
            Self.record("DatadogContracts9.V2.Query.Scalar.Run.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Query.Scalar.Run.route) }
            Self.record("DatadogContracts9.V2.Query.Timeseries.Run.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Query.Timeseries.Run.route) }
            Self.record("DatadogContracts9.V2.RateLimits.Instances.Summary.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RateLimits.Instances.Summary.List.route) }
            Self.record("DatadogContracts9.V2.RateLimits.Instances.Summary.Get.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.RateLimits.Instances.Summary.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts9.V2.RateLimits.Instances.List.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.RateLimits.Instances.List.route) }
            Self.record("DatadogContracts9.V2.RateLimits.Usage.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RateLimits.Usage.List.route) }
            Self.record("DatadogContracts9.V2.RateLimits.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RateLimits.List.route) }
            Self.record("DatadogContracts9.V2.RateLimits.Create.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RateLimits.Create.route) }
            Self.record("DatadogContracts9.V2.RateLimits.Get.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.RateLimits.Get.route) }
            Self.record("DatadogContracts9.V2.RateLimits.Update.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RateLimits.Update.route) }
            Self.record("DatadogContracts9.V2.RateLimits.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RateLimits.Delete.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Queries.BatchRows.Create.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Queries.BatchRows.Create.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Tables.Rows.List.Run.route", expected: 4) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Tables.Rows.List.Run.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Tables.Rows.Get.route", expected: 4) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Tables.Rows.Get.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Tables.Rows.Create.route", expected: 4) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Tables.Rows.Create.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Tables.Rows.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Tables.Rows.Delete.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Tables.List.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Tables.List.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Tables.Create.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Tables.Create.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Tables.Get.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Tables.Get.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Tables.Update.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Tables.Update.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Tables.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Tables.Delete.route) }
            Self.record("DatadogContracts9.V2.ReferenceTables.Uploads.Create.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.ReferenceTables.Uploads.Create.route) }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.CustomRules.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.CustomRules.List.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Create.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Get.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Replace.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Delete.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.List.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Create.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Get.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Replace.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Delete.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.Policies.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.Policies.List.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.Policies.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.Policies.Create.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.Policies.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.Policies.Get.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.Policies.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.Policies.Replace.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.Policies.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf.Policies.Delete.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.AgentRules.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.AgentRules.List.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.AgentRules.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.AgentRules.Create.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.AgentRules.Get.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.AgentRules.Get.route) }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.AgentRules.Update.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.AgentRules.Update.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.AgentRules.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.AgentRules.Delete.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.Download.Run.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.Download.Run.route)
            }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.List.route) }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.Create.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.Create.route) }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.Get.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.Get.route) }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.Update.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.Update.route) }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Cws.Policy.Delete.route) }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Rum.Configs.Get.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Rum.Configs.Get.route) }
            Self.record("DatadogContracts9.V2.RemoteConfig.Products.Rum.Configs.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts9.V2.RemoteConfig.Products.Rum.Configs.Replace.route)
            }
            Self.record("DatadogContracts9.V2.Replay.Heatmap.Snapshots.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Replay.Heatmap.Snapshots.List.route) }
            Self.record("DatadogContracts9.V2.Replay.Heatmap.Snapshots.Create.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Replay.Heatmap.Snapshots.Create.route) }
            Self.record("DatadogContracts9.V2.Replay.Heatmap.Snapshots.Update.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Replay.Heatmap.Snapshots.Update.route) }
            Self.record("DatadogContracts9.V2.Replay.Heatmap.Snapshots.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Replay.Heatmap.Snapshots.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts9.V2.Reporting.Dataset.Schedules.List.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Reporting.Dataset.Schedules.List.route) }
            Self.record("DatadogContracts9.V2.Reporting.Print.Run.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Reporting.Print.Run.route) }
            Self.record("DatadogContracts9.V2.Reporting.Schedule.List.Run.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Reporting.Schedule.List.Run.route) }
            Self.record("DatadogContracts9.V2.Reporting.Schedule.Toggle.Update.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Reporting.Schedule.Toggle.Update.route) }
            Self.record("DatadogContracts9.V2.Reporting.Schedule.Create.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Reporting.Schedule.Create.route) }
            Self.record("DatadogContracts9.V2.Reporting.Schedule.GetResourceType.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Reporting.Schedule.GetResourceType.route) }
            Self.record("DatadogContracts9.V2.Reporting.Schedule.GetScheduleUuid.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Reporting.Schedule.GetScheduleUuid.route) }
            Self.record("DatadogContracts9.V2.Reporting.Schedule.Update.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Reporting.Schedule.Update.route) }
            Self.record("DatadogContracts9.V2.Reporting.Schedule.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Reporting.Schedule.Delete.route) }
            Self.record("DatadogContracts9.V2.RestrictionPolicy.Get.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.RestrictionPolicy.Get.route) }
            Self.record("DatadogContracts9.V2.RestrictionPolicy.Update.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.RestrictionPolicy.Update.route) }
            Self.record("DatadogContracts9.V2.RestrictionPolicy.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.RestrictionPolicy.Delete.route) }
            Self.record("DatadogContracts9.V2.Roles.Templates.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Roles.Templates.List.route) }
            Self.record("DatadogContracts9.V2.Roles.Permissions.List.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Roles.Permissions.List.route) }
            Self.record("DatadogContracts9.V2.Roles.Permissions.Create.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Roles.Permissions.Create.route) }
            Self.record("DatadogContracts9.V2.Roles.Permissions.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Roles.Permissions.Delete.route) }
            Self.record("DatadogContracts9.V2.Roles.Users.List.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Roles.Users.List.route) }
            Self.record("DatadogContracts9.V2.Roles.Users.Create.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Roles.Users.Create.route) }
            Self.record("DatadogContracts9.V2.Roles.Users.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Roles.Users.Delete.route) }
            Self.record("DatadogContracts9.V2.Roles.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Roles.List.route) }
            Self.record("DatadogContracts9.V2.Roles.Create.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Roles.Create.route) }
            Self.record("DatadogContracts9.V2.Roles.Get.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Roles.Get.route) }
            Self.record("DatadogContracts9.V2.Roles.Update.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Roles.Update.route) }
            Self.record("DatadogContracts9.V2.Roles.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.Roles.Delete.route) }
            Self.record("DatadogContracts9.V2.Roles.Clone.route", expected: 3) { Benchmark.consume(DatadogContracts9.V2.Roles.Clone.route) }
            Self.record("DatadogContracts9.V2.RoutingRules.Deletion.Get.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RoutingRules.Deletion.Get.route) }
            Self.record("DatadogContracts9.V2.RoutingRules.Deletion.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RoutingRules.Deletion.Delete.route) }
            Self.record("DatadogContracts9.V2.RoutingRules.Get.Run.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RoutingRules.Get.Run.route) }
            Self.record("DatadogContracts9.V2.RoutingRules.List.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RoutingRules.List.route) }
            Self.record("DatadogContracts9.V2.RoutingRules.Create.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RoutingRules.Create.route) }
            Self.record("DatadogContracts9.V2.RoutingRules.Update.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RoutingRules.Update.route) }
            Self.record("DatadogContracts9.V2.RoutingRules.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts9.V2.RoutingRules.Delete.route) }
        }
    }
#endif

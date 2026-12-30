#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts4.V2.ApiKeys.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.ApiKeys.List.route) }
            Self.record("DatadogContracts4.V2.ApiKeys.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.ApiKeys.Create.route) }
            Self.record("DatadogContracts4.V2.ApiKeys.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.ApiKeys.Get.route) }
            Self.record("DatadogContracts4.V2.ApiKeys.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.ApiKeys.Update.route) }
            Self.record("DatadogContracts4.V2.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.ApiKeys.Delete.route) }
            Self.record("DatadogContracts4.V2.Apicatalog.Api.Openapi.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Apicatalog.Api.Openapi.Get.route) }
            Self.record("DatadogContracts4.V2.Apicatalog.Api.Openapi.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Apicatalog.Api.Openapi.Replace.route) }
            Self.record("DatadogContracts4.V2.Apicatalog.Api.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Apicatalog.Api.List.route) }
            Self.record("DatadogContracts4.V2.Apicatalog.Api.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Apicatalog.Api.Delete.route) }
            Self.record("DatadogContracts4.V2.Apicatalog.Openapi.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Apicatalog.Openapi.Create.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Apm.Config.Metrics.List.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.Metrics.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Apm.Config.Metrics.Create.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.Metrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Apm.Config.Metrics.Get.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.Metrics.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Apm.Config.Metrics.Update.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.Metrics.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Apm.Config.Metrics.Delete.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.RetentionFilters.List.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Apm.Config.RetentionFilters.List.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.RetentionFilters.Create.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Apm.Config.RetentionFilters.Create.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.RetentionFilters.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Apm.Config.RetentionFilters.Get.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.RetentionFilters.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Apm.Config.RetentionFilters.Replace.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.RetentionFilters.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Apm.Config.RetentionFilters.Delete.route) }
            Self.record("DatadogContracts4.V2.Apm.Config.RetentionFiltersExecutionOrder.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts4.V2.Apm.Config.RetentionFiltersExecutionOrder.Replace.route)
            }
            Self.record("DatadogContracts4.V2.Apm.Services.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Apm.Services.Get.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.Deployment.Create.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.Deployment.Create.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.Deployment.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.Deployment.Delete.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.Favorite.Update.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.Favorite.Update.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.ProtectionLevel.Update.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.ProtectionLevel.Update.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.SelfService.Update.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.SelfService.Update.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.Tags.Update.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.Tags.Update.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.VersionName.Update.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.VersionName.Update.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.Versions.List.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.Versions.List.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.List.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.Create.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.DeleteRequest.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.DeleteRequest.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.Get.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.Update.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.DeleteAppId.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.DeleteAppId.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.PublishRequest.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.PublishRequest.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Apps.Revert.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Apps.Revert.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Blueprint.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Blueprint.Get.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Blueprints.IntegrationId.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Blueprints.IntegrationId.Get.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Blueprints.Slugs.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Blueprints.Slugs.Get.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Blueprints.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Blueprints.List.route) }
            Self.record("DatadogContracts4.V2.AppBuilder.Tags.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AppBuilder.Tags.List.route) }
            Self.record("DatadogContracts4.V2.ApplicationKeys.List.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.ApplicationKeys.List.route) }
            Self.record("DatadogContracts4.V2.ApplicationKeys.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.ApplicationKeys.Get.route) }
            Self.record("DatadogContracts4.V2.ApplicationKeys.Update.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.ApplicationKeys.Update.route) }
            Self.record("DatadogContracts4.V2.ApplicationKeys.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.ApplicationKeys.Delete.route) }
            Self.record("DatadogContracts4.V2.Audit.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Audit.Events.Search.Run.route) }
            Self.record("DatadogContracts4.V2.Audit.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Audit.Events.List.route) }
            Self.record("DatadogContracts4.V2.AuthnMappings.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AuthnMappings.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts4.V2.AuthnMappings.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AuthnMappings.Create.route) }
            Self.record("DatadogContracts4.V2.AuthnMappings.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AuthnMappings.Get.route) }
            Self.record("DatadogContracts4.V2.AuthnMappings.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AuthnMappings.Update.route) }
            Self.record("DatadogContracts4.V2.AuthnMappings.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.AuthnMappings.Delete.route) }
            Self.record("DatadogContracts4.V2.BitsAi.Investigations.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.BitsAi.Investigations.List.route) }
            Self.record("DatadogContracts4.V2.BitsAi.Investigations.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.BitsAi.Investigations.Create.route) }
            Self.record("DatadogContracts4.V2.BitsAi.Investigations.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.BitsAi.Investigations.Get.route) }
            Self.record("DatadogContracts4.V2.Budgets.CurrentPeriod.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Budgets.CurrentPeriod.Get.route) }
            Self.record("DatadogContracts4.V2.Budgets.Instances.Capacity.Create.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Budgets.Instances.Capacity.Create.route) }
            Self.record("DatadogContracts4.V2.Budgets.Instances.Dimensions.List.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Budgets.Instances.Dimensions.List.route) }
            Self.record("DatadogContracts4.V2.Budgets.Instances.Reset.Run.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Budgets.Instances.Reset.Run.route) }
            Self.record("DatadogContracts4.V2.Budgets.Instances.Summary.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Budgets.Instances.Summary.Get.route) }
            Self.record("DatadogContracts4.V2.Budgets.Instances.List.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Budgets.Instances.List.route) }
            Self.record("DatadogContracts4.V2.Budgets.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Budgets.List.route) }
            Self.record("DatadogContracts4.V2.Budgets.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Budgets.Create.route) }
            Self.record("DatadogContracts4.V2.Budgets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Budgets.Get.route) }
            Self.record("DatadogContracts4.V2.Budgets.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Budgets.Update.route) }
            Self.record("DatadogContracts4.V2.Budgets.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Budgets.Delete.route) }
        }
    }
#endif

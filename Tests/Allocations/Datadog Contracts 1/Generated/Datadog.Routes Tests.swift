#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts1.V2.ActionsDatastores.Items.Bulk.Create.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.ActionsDatastores.Items.Bulk.Create.route) }
            Self.record("DatadogContracts1.V2.ActionsDatastores.Items.Bulk.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.ActionsDatastores.Items.Bulk.Delete.route) }
            Self.record("DatadogContracts1.V2.ActionsDatastores.Items.List.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.ActionsDatastores.Items.List.route) }
            Self.record("DatadogContracts1.V2.ActionsDatastores.Items.Update.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.ActionsDatastores.Items.Update.route) }
            Self.record("DatadogContracts1.V2.ActionsDatastores.Items.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.ActionsDatastores.Items.Delete.route) }
            Self.record("DatadogContracts1.V2.ActionsDatastores.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.ActionsDatastores.List.route) }
            Self.record("DatadogContracts1.V2.ActionsDatastores.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.ActionsDatastores.Create.route) }
            Self.record("DatadogContracts1.V2.ActionsDatastores.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.ActionsDatastores.Get.route) }
            Self.record("DatadogContracts1.V2.ActionsDatastores.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.ActionsDatastores.Update.route) }
            Self.record("DatadogContracts1.V2.ActionsDatastores.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.ActionsDatastores.Delete.route) }
            Self.record("DatadogContracts1.V2.Actions.AppKeyRegistrations.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Actions.AppKeyRegistrations.List.route) }
            Self.record("DatadogContracts1.V2.Actions.AppKeyRegistrations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Actions.AppKeyRegistrations.Get.route) }
            Self.record("DatadogContracts1.V2.Actions.AppKeyRegistrations.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Actions.AppKeyRegistrations.Replace.route) }
            Self.record("DatadogContracts1.V2.Actions.AppKeyRegistrations.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Actions.AppKeyRegistrations.Delete.route) }
            Self.record("DatadogContracts1.V2.Actions.Connections.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Actions.Connections.Create.route) }
            Self.record("DatadogContracts1.V2.Actions.Connections.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Actions.Connections.Get.route) }
            Self.record("DatadogContracts1.V2.Actions.Connections.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Actions.Connections.Update.route) }
            Self.record("DatadogContracts1.V2.Actions.Connections.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Actions.Connections.Delete.route) }
            Self.record("DatadogContracts1.V2.Actions.ExecutionPolicies.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Actions.ExecutionPolicies.List.route) }
            Self.record("DatadogContracts1.V2.Actions.ExecutionPolicies.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Actions.ExecutionPolicies.Create.route) }
            Self.record("DatadogContracts1.V2.Actions.ExecutionPolicies.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Actions.ExecutionPolicies.Get.route) }
            Self.record("DatadogContracts1.V2.Actions.ExecutionPolicies.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Actions.ExecutionPolicies.Replace.route) }
            Self.record("DatadogContracts1.V2.Actions.ExecutionPolicies.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Actions.ExecutionPolicies.Delete.route) }
            Self.record("DatadogContracts1.V2.Agenthealth.Hosts.Issues.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Agenthealth.Hosts.Issues.List.route) }
            Self.record("DatadogContracts1.V2.Agenthealth.Issues.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Agenthealth.Issues.List.route) }
            Self.record("DatadogContracts1.V2.Agenthealth.Issues.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Agenthealth.Issues.Get.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.List.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Create.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Get.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Update.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Delete.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.List.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.Create.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.Get.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.Update.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.Delete.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.List.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.Create.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.Get.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.Update.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.Delete.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.List.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.Create.route) }
            Self.record("DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.Get.route) }
            Self.record("DatadogContracts1.V2.AiGuard.Evaluate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AiGuard.Evaluate.Run.route) }
            Self.record("DatadogContracts1.V2.AiImpact.UserActivity.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AiImpact.UserActivity.Create.route) }
            Self.record("DatadogContracts1.V2.Annotation.Page.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Annotation.Page.Get.route) }
            Self.record("DatadogContracts1.V2.Annotation.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Annotation.List.route) }
            Self.record("DatadogContracts1.V2.Annotation.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Annotation.Create.route) }
            Self.record("DatadogContracts1.V2.Annotation.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Annotation.Replace.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts1.V2.Annotation.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Annotation.Delete.route) }
            Self.record("DatadogContracts1.V2.AnonymizeUsers.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AnonymizeUsers.Replace.route) }
            Self.record("DatadogContracts1.V2.ApiKeys.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.ApiKeys.List.route) }
            Self.record("DatadogContracts1.V2.ApiKeys.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.ApiKeys.Create.route) }
            Self.record("DatadogContracts1.V2.ApiKeys.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.ApiKeys.Get.route) }
            Self.record("DatadogContracts1.V2.ApiKeys.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.ApiKeys.Update.route) }
            Self.record("DatadogContracts1.V2.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.ApiKeys.Delete.route) }
            Self.record("DatadogContracts1.V2.Apicatalog.Api.Openapi.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Apicatalog.Api.Openapi.Get.route) }
            Self.record("DatadogContracts1.V2.Apicatalog.Api.Openapi.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Apicatalog.Api.Openapi.Replace.route) }
            Self.record("DatadogContracts1.V2.Apicatalog.Api.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Apicatalog.Api.List.route) }
            Self.record("DatadogContracts1.V2.Apicatalog.Api.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Apicatalog.Api.Delete.route) }
            Self.record("DatadogContracts1.V2.Apicatalog.Openapi.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Apicatalog.Openapi.Create.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Apm.Config.Metrics.List.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.Metrics.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Apm.Config.Metrics.Create.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.Metrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Apm.Config.Metrics.Get.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.Metrics.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Apm.Config.Metrics.Update.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.Metrics.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Apm.Config.Metrics.Delete.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.RetentionFilters.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Apm.Config.RetentionFilters.List.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.RetentionFilters.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Apm.Config.RetentionFilters.Create.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.RetentionFilters.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Apm.Config.RetentionFilters.Get.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.RetentionFilters.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Apm.Config.RetentionFilters.Replace.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.RetentionFilters.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Apm.Config.RetentionFilters.Delete.route) }
            Self.record("DatadogContracts1.V2.Apm.Config.RetentionFiltersExecutionOrder.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Apm.Config.RetentionFiltersExecutionOrder.Replace.route)
            }
            Self.record("DatadogContracts1.V2.Apm.Services.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Apm.Services.Get.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.Deployment.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.Deployment.Create.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.Deployment.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.Deployment.Delete.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.Favorite.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.Favorite.Update.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.ProtectionLevel.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.ProtectionLevel.Update.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.SelfService.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.SelfService.Update.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.Tags.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.Tags.Update.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.VersionName.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.VersionName.Update.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.Versions.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.Versions.List.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.List.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.Create.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.DeleteRequest.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.DeleteRequest.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.Get.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.Update.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.DeleteAppId.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.DeleteAppId.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.PublishRequest.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.PublishRequest.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Apps.Revert.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Apps.Revert.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Blueprint.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Blueprint.Get.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Blueprints.IntegrationId.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Blueprints.IntegrationId.Get.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Blueprints.Slugs.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Blueprints.Slugs.Get.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Blueprints.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Blueprints.List.route) }
            Self.record("DatadogContracts1.V2.AppBuilder.Tags.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AppBuilder.Tags.List.route) }
            Self.record("DatadogContracts1.V2.ApplicationKeys.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.ApplicationKeys.List.route) }
            Self.record("DatadogContracts1.V2.ApplicationKeys.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.ApplicationKeys.Get.route) }
            Self.record("DatadogContracts1.V2.ApplicationKeys.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.ApplicationKeys.Update.route) }
            Self.record("DatadogContracts1.V2.ApplicationKeys.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.ApplicationKeys.Delete.route) }
            Self.record("DatadogContracts1.V2.Audit.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Audit.Events.Search.Run.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts1.V2.Audit.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Audit.Events.List.route) }
            Self.record("DatadogContracts1.V2.AuthnMappings.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AuthnMappings.List.route) }
            Self.record("DatadogContracts1.V2.AuthnMappings.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AuthnMappings.Create.route) }
            Self.record("DatadogContracts1.V2.AuthnMappings.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AuthnMappings.Get.route) }
            Self.record("DatadogContracts1.V2.AuthnMappings.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AuthnMappings.Update.route) }
            Self.record("DatadogContracts1.V2.AuthnMappings.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.AuthnMappings.Delete.route) }
            Self.record("DatadogContracts1.V2.BitsAi.Investigations.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.BitsAi.Investigations.List.route) }
            Self.record("DatadogContracts1.V2.BitsAi.Investigations.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.BitsAi.Investigations.Create.route) }
            Self.record("DatadogContracts1.V2.BitsAi.Investigations.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.BitsAi.Investigations.Get.route) }
            Self.record("DatadogContracts1.V2.Budgets.CurrentPeriod.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Budgets.CurrentPeriod.Get.route) }
            Self.record("DatadogContracts1.V2.Budgets.Instances.Capacity.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Budgets.Instances.Capacity.Create.route) }
            Self.record("DatadogContracts1.V2.Budgets.Instances.Dimensions.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Budgets.Instances.Dimensions.List.route) }
            Self.record("DatadogContracts1.V2.Budgets.Instances.Reset.Run.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Budgets.Instances.Reset.Run.route) }
            Self.record("DatadogContracts1.V2.Budgets.Instances.Summary.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Budgets.Instances.Summary.Get.route) }
            Self.record("DatadogContracts1.V2.Budgets.Instances.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Budgets.Instances.List.route) }
            Self.record("DatadogContracts1.V2.Budgets.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Budgets.List.route) }
            Self.record("DatadogContracts1.V2.Budgets.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Budgets.Create.route) }
            Self.record("DatadogContracts1.V2.Budgets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Budgets.Get.route) }
            Self.record("DatadogContracts1.V2.Budgets.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Budgets.Update.route) }
            Self.record("DatadogContracts1.V2.Budgets.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Budgets.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Aggregate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Aggregate.Run.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Bulk.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Bulk.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Count.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Count.Get.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Link.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Link.List.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Link.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Link.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Link.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Link.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Favorites.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Favorites.List.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Favorites.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Favorites.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Favorites.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Favorites.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.NotificationRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.NotificationRules.List.route)
            }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Create.route)
            }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Update.route)
            }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Delete.route)
            }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Rules.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Rules.List.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Rules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Rules.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Rules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Rules.Get.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Rules.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Rules.Replace.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Rules.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Rules.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Rules.Disable.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Rules.Disable.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Rules.Enable.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Rules.Enable.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.List.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Get.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Update.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Projects.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Projects.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Types.CustomAttributes.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Types.CustomAttributes.List.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Types.CustomAttributes.ListCaseTypeId.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.CasesValue.Types.CustomAttributes.ListCaseTypeId.route)
            }
            Self.record("DatadogContracts1.V2.CasesValue.Types.CustomAttributes.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Types.CustomAttributes.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Types.CustomAttributes.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Types.CustomAttributes.Update.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Types.CustomAttributes.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Types.CustomAttributes.Delete.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("DatadogContracts1.V2.CasesValue.Types.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Types.List.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Types.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Types.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Types.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Types.Replace.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Types.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Types.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Views.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Views.List.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Views.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Views.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Views.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Views.Get.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Views.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Views.Update.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Views.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Views.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Comment.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Comment.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Comment.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Comment.Replace.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Comment.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Comment.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.CustomAttributes.Update.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.CustomAttributes.Update.route) }
            Self.record("DatadogContracts1.V2.CasesValue.CustomAttributes.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.CustomAttributes.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Insights.Replace.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Insights.Replace.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Insights.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Insights.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Relationships.Incidents.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.CasesValue.Relationships.Incidents.Create.route)
            }
            Self.record("DatadogContracts1.V2.CasesValue.Relationships.JiraIssues.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.CasesValue.Relationships.JiraIssues.Create.route)
            }
            Self.record("DatadogContracts1.V2.CasesValue.Relationships.JiraIssues.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.CasesValue.Relationships.JiraIssues.Update.route)
            }
            Self.record("DatadogContracts1.V2.CasesValue.Relationships.JiraIssues.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.CasesValue.Relationships.JiraIssues.Delete.route)
            }
            Self.record("DatadogContracts1.V2.CasesValue.Relationships.Notebook.Create.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Relationships.Notebook.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Relationships.Project.Update.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Relationships.Project.Update.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Relationships.ServicenowTickets.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts1.V2.CasesValue.Relationships.ServicenowTickets.Create.route)
            }
            Self.record("DatadogContracts1.V2.CasesValue.Timelines.List.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Timelines.List.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Watchers.List.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Watchers.List.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Watchers.Update.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Watchers.Update.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Watchers.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Watchers.Delete.route) }
            Self.record("DatadogContracts1.V2.CasesValue.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.List.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Create.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Get.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Archive.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Archive.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Assign.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Assign.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Attributes.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Attributes.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Description.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Description.route) }
            Self.record("DatadogContracts1.V2.CasesValue.DueDate.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.DueDate.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Priority.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Priority.route) }
            Self.record("DatadogContracts1.V2.CasesValue.ResolvedReason.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.ResolvedReason.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Status.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Status.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Title.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Title.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Unarchive.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Unarchive.route) }
            Self.record("DatadogContracts1.V2.CasesValue.Unassign.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.CasesValue.Unassign.route) }
        }
    }
#endif

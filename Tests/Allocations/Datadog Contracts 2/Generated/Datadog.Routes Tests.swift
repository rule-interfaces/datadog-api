#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts2.V2.Security.VulnerableAssets.List.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.Security.VulnerableAssets.List.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.List.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.List.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.Create.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.Delete.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.Delete.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.Update.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.Update.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.List.route", expected: 4) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.List.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Update.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Delete.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Cancel.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Cancel.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Publish.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Publish.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Start.route", expected: 5) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Start.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search.Run.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Rules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Rules.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.List.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Update.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Delete.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter.AwsAccounts.Get.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter.AwsAccounts.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId.AzureAppRegistrations.Get.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId.AzureAppRegistrations.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate.Run.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.List.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Update.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Delete.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.ValidateIntegrationConfigId.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.ValidateIntegrationConfigId.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Activate.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Activate.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Deactivate.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig.Deactivate.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview.Run.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview.Run.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Versions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Versions.List.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.List.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Get.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Update.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Delete.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Rules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Rules.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Rules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Rules.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Validation.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Validation.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.VersionHistory.Get.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.VersionHistory.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.List.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Update.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Delete.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.ContentPacks.States.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.ContentPacks.States.List.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.ContentPacks.Activate.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.ContentPacks.Activate.Replace.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.ContentPacks.Deactivate.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.ContentPacks.Deactivate.Replace.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Datasets.Dependencies.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Datasets.Dependencies.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Datasets.Version.Get.route", expected: 4) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Datasets.Version.Get.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Datasets.VersionHistory.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Datasets.VersionHistory.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Datasets.List.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Datasets.List.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Datasets.Create.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Datasets.Create.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Datasets.Get.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Datasets.Get.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Datasets.Update.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Datasets.Update.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Datasets.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Datasets.Delete.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.List.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.EntityContext.List.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.EntityContext.List.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.EntityContext.Get.route", expected: 4) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.EntityContext.Get.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Events.MatchingSignals.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Events.MatchingSignals.List.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.BulkDelete.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.BulkDelete.Delete.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.BulkExport.Run.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.BulkExport.Run.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Convert.Bulk.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Convert.Bulk.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Convert.Run.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Convert.Run.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Convert.Get.route", expected: 5) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Convert.Get.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Batch.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Batch.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Health.List.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Health.List.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Get.route", expected: 5) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Get.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Hygiene.Actions.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Hygiene.Actions.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Hygiene.Actions.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Hygiene.Actions.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Proposals.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Proposals.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Proposals.Get.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Proposals.Get.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Test.Run.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Test.Run.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Validation.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Validation.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Restore.Update.route", expected: 4) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Restore.Update.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.VersionHistory.Get.route", expected: 5) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.VersionHistory.Get.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.List.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.List.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Create.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Get.route", expected: 4) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Get.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Update.route", expected: 3) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Update.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.Delete.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.Rules.TestRuleId.route", expected: 4) { Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.Rules.TestRuleId.route) }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Bulk.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Bulk.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.List.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Create.route)
            }
            Self.record("DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Delete.route)
            }
        }
    }
#endif

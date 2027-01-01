#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_11
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.List.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Create.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Delete.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Update.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.List.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.List.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Cancel.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Cancel.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Publish.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Publish.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Start.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Start.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search.Run.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Rules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Rules.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter.AwsAccounts.Get.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter.AwsAccounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId.AzureAppRegistrations.Get.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId.AzureAppRegistrations.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate.Run.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.ValidateIntegrationConfigId.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.ValidateIntegrationConfigId.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Activate.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Activate.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Deactivate.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Deactivate.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview.Run.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview.Run.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Versions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Versions.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Get.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Rules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Rules.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Rules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Rules.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Validation.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Validation.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.VersionHistory.Get.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.VersionHistory.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.ContentPacks.States.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.ContentPacks.States.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.ContentPacks.Activate.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.ContentPacks.Activate.Replace.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.ContentPacks.Deactivate.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.ContentPacks.Deactivate.Replace.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Datasets.Dependencies.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Datasets.Dependencies.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Datasets.Version.Get.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Datasets.Version.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Datasets.VersionHistory.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Datasets.VersionHistory.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Datasets.List.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Datasets.List.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Datasets.Create.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Datasets.Create.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Datasets.Get.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Datasets.Get.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Datasets.Update.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Datasets.Update.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Datasets.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Datasets.Delete.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.EntityContext.List.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.EntityContext.List.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.EntityContext.Get.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.EntityContext.Get.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Events.MatchingSignals.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Events.MatchingSignals.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.BulkDelete.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.BulkDelete.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.BulkExport.Run.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.BulkExport.Run.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Bulk.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Bulk.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Run.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Run.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Get.route", expected: 5) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Get.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Health.Batch.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Health.Batch.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Health.List.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Health.List.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Health.Get.route", expected: 5) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Health.Get.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals.Get.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals.Get.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Test.Run.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Test.Run.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Validation.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Validation.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Restore.Update.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Restore.Update.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.VersionHistory.Get.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.VersionHistory.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.List.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.List.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Create.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Get.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Get.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Update.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Update.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.Delete.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Rules.TestRuleId.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Rules.TestRuleId.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Bulk.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Bulk.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Replace.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Replace.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Create.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Replace.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Replace.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Replace.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Create.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Get.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.Assignee.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.Assignee.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.State.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.State.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.Update.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.Update.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.Search.Run.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.Search.Run.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.Assignee.Update.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.Assignee.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.Entities.Get.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.Entities.Get.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.Incidents.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.Incidents.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.InvestigationQueries.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.InvestigationQueries.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.State.Update.route", expected: 5) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.State.Update.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.SuggestedActions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.SuggestedActions.List.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.Update.Update.route", expected: 5) {
                Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.Update.Update.route)
            }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.List.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.List.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Signals.Get.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Signals.Get.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Terraform.Bulk.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Terraform.Bulk.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Terraform.Convert.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Terraform.Convert.route) }
            Self.record("DatadogContracts11.V2.SecurityMonitoring.Terraform.Get.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SecurityMonitoring.Terraform.Get.route) }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Create.route)
            }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Update.route)
            }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Create.route)
            }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Update.route)
            }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Delete.route)
            }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Config.StandardPatterns.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Config.StandardPatterns.List.route)
            }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Config.List.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Config.List.route) }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Config.Update.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Config.Update.route) }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Groups.List.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Groups.List.route) }
            Self.record("DatadogContracts11.V2.SensitiveDataScanner.Groups.Get.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.SensitiveDataScanner.Groups.Get.route) }
            Self.record("DatadogContracts11.V2.Series.Create.route", expected: 2) { Benchmark.consume(DatadogContracts11.V2.Series.Create.route) }
            Self.record("DatadogContracts11.V2.ServiceAccounts.AccessTokens.List.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.AccessTokens.List.route) }
            Self.record("DatadogContracts11.V2.ServiceAccounts.AccessTokens.Create.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.AccessTokens.Create.route) }
            Self.record("DatadogContracts11.V2.ServiceAccounts.AccessTokens.Get.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.AccessTokens.Get.route) }
            Self.record("DatadogContracts11.V2.ServiceAccounts.AccessTokens.Update.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.AccessTokens.Update.route) }
            Self.record("DatadogContracts11.V2.ServiceAccounts.AccessTokens.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.AccessTokens.Delete.route) }
            Self.record("DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.List.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.List.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.Create.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.Create.route) }
            Self.record("DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.Get.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.Get.route) }
            Self.record("DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.Update.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.Update.route) }
            Self.record("DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.Delete.route) }
            Self.record("DatadogContracts11.V2.ServiceAccounts.Create.route", expected: 3) { Benchmark.consume(DatadogContracts11.V2.ServiceAccounts.Create.route) }
            Self.record("DatadogContracts11.V2.Services.Definitions.List.route", expected: 2) { Benchmark.consume(DatadogContracts11.V2.Services.Definitions.List.route) }
            Self.record("DatadogContracts11.V2.Services.Definitions.Create.route", expected: 2) { Benchmark.consume(DatadogContracts11.V2.Services.Definitions.Create.route) }
            Self.record("DatadogContracts11.V2.Services.Definitions.Get.route", expected: 2) { Benchmark.consume(DatadogContracts11.V2.Services.Definitions.Get.route) }
            Self.record("DatadogContracts11.V2.Services.Definitions.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts11.V2.Services.Definitions.Delete.route) }
        }
    }
#endif

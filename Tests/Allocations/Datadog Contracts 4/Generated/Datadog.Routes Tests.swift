#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Create.route)
            }
            Self.record("DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Replace.route)
            }
            Self.record("DatadogContracts4.V2.FeatureFlags.Environments.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Environments.List.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Environments.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Environments.Create.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Environments.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Environments.Get.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Environments.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Environments.Update.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Environments.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Environments.Delete.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Environments.Disable.route", expected: 4) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Environments.Disable.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Environments.Enable.route", expected: 4) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Environments.Enable.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.ExposureSchedules.Pause.route", expected: 4) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.ExposureSchedules.Pause.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.ExposureSchedules.Resume.route", expected: 4) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.ExposureSchedules.Resume.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.ExposureSchedules.Start.route", expected: 4) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.ExposureSchedules.Start.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.ExposureSchedules.Stop.route", expected: 4) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.ExposureSchedules.Stop.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.History.Export.Run.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.History.Export.Run.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.History.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.History.List.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.SavedFilters.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.SavedFilters.List.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.SavedFilters.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.SavedFilters.Create.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.SavedFilters.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.SavedFilters.Get.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.SavedFilters.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.SavedFilters.Update.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.SavedFilters.Archive.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.SavedFilters.Archive.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Suggestions.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Suggestions.Get.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Suggestions.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Suggestions.Delete.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Suggestions.Apply.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Suggestions.Apply.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Suggestions.Approve.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Suggestions.Approve.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Suggestions.Reject.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Suggestions.Reject.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Variants.Create.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Variants.Create.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Variants.Update.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Variants.Update.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Variants.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Variants.Delete.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.List.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Create.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Get.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Update.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Archive.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Archive.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.RequireApproval.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.RequireApproval.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.SuggestionsFeatureFlagId.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.SuggestionsFeatureFlagId.route) }
            Self.record("DatadogContracts4.V2.FeatureFlags.Unarchive.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.FeatureFlags.Unarchive.route) }
            Self.record("DatadogContracts4.V2.Fleet.AccessScopes.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.AccessScopes.List.route) }
            Self.record("DatadogContracts4.V2.Fleet.AccessScopes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.AccessScopes.Create.route) }
            Self.record("DatadogContracts4.V2.Fleet.AccessScopes.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.AccessScopes.Get.route) }
            Self.record("DatadogContracts4.V2.Fleet.AccessScopes.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.AccessScopes.Update.route) }
            Self.record("DatadogContracts4.V2.Fleet.AccessScopes.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.AccessScopes.Delete.route) }
            Self.record("DatadogContracts4.V2.Fleet.AgentVersions.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.AgentVersions.List.route) }
            Self.record("DatadogContracts4.V2.Fleet.Agents.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.Agents.List.route) }
            Self.record("DatadogContracts4.V2.Fleet.Agents.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.Agents.Get.route) }
            Self.record("DatadogContracts4.V2.Fleet.ConfigPolicies.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.ConfigPolicies.List.route) }
            Self.record("DatadogContracts4.V2.Fleet.ConfigPolicies.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.ConfigPolicies.Create.route) }
            Self.record("DatadogContracts4.V2.Fleet.ConfigPolicies.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.ConfigPolicies.Get.route) }
            Self.record("DatadogContracts4.V2.Fleet.ConfigPolicies.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.ConfigPolicies.Replace.route) }
            Self.record("DatadogContracts4.V2.Fleet.ConfigPolicies.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.ConfigPolicies.Delete.route) }
            Self.record("DatadogContracts4.V2.Fleet.Deployments.Configure.Run.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.Deployments.Configure.Run.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts4.V2.Fleet.Deployments.Upgrade.Run.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.Deployments.Upgrade.Run.route) }
            Self.record("DatadogContracts4.V2.Fleet.Deployments.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.Deployments.List.route) }
            Self.record("DatadogContracts4.V2.Fleet.Deployments.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.Deployments.Get.route) }
            Self.record("DatadogContracts4.V2.Fleet.Deployments.Cancel.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Fleet.Deployments.Cancel.route) }
            Self.record("DatadogContracts4.V2.Fleet.Schedules.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.Schedules.List.route) }
            Self.record("DatadogContracts4.V2.Fleet.Schedules.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Fleet.Schedules.Get.route) }
            Self.record("DatadogContracts4.V2.Folders.Items.Relationships.Parent.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts4.V2.Folders.Items.Relationships.Parent.Create.route)
            }
            Self.record("DatadogContracts4.V2.Folders.Items.Relationships.Parent.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts4.V2.Folders.Items.Relationships.Parent.Update.route)
            }
            Self.record("DatadogContracts4.V2.Folders.Items.Relationships.Parent.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts4.V2.Folders.Items.Relationships.Parent.Delete.route)
            }
            Self.record("DatadogContracts4.V2.Folders.Items.List.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Folders.Items.List.route) }
            Self.record("DatadogContracts4.V2.Folders.Relationships.Items.Create.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Folders.Relationships.Items.Create.route) }
            Self.record("DatadogContracts4.V2.Folders.Relationships.Items.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Folders.Relationships.Items.Delete.route) }
            Self.record("DatadogContracts4.V2.Folders.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Folders.List.route) }
            Self.record("DatadogContracts4.V2.Folders.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Folders.Create.route) }
            Self.record("DatadogContracts4.V2.Folders.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Folders.Get.route) }
            Self.record("DatadogContracts4.V2.Folders.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Folders.Update.route) }
            Self.record("DatadogContracts4.V2.Folders.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Folders.Delete.route) }
            Self.record("DatadogContracts4.V2.Forms.CreateAndPublish.Run.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Forms.CreateAndPublish.Run.route) }
            Self.record("DatadogContracts4.V2.Forms.Versions.UpsertAndPublish.Run.route", expected: 4) { Benchmark.consume(DatadogContracts4.V2.Forms.Versions.UpsertAndPublish.Run.route) }
            Self.record("DatadogContracts4.V2.Forms.Versions.Run.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Forms.Versions.Run.route) }
            Self.record("DatadogContracts4.V2.Forms.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Forms.List.route) }
            Self.record("DatadogContracts4.V2.Forms.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Forms.Create.route) }
            Self.record("DatadogContracts4.V2.Forms.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Forms.Get.route) }
            Self.record("DatadogContracts4.V2.Forms.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Forms.Update.route) }
            Self.record("DatadogContracts4.V2.Forms.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Forms.Delete.route) }
            Self.record("DatadogContracts4.V2.Forms.Clone.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Forms.Clone.route) }
            Self.record("DatadogContracts4.V2.Forms.Publish.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Forms.Publish.route) }
            Self.record("DatadogContracts4.V2.GlobalOrgs.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.GlobalOrgs.List.route) }
            Self.record("DatadogContracts4.V2.Governance.Config.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.Config.Get.route) }
            Self.record("DatadogContracts4.V2.Governance.Control.Detections.List.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Governance.Control.Detections.List.route) }
            Self.record("DatadogContracts4.V2.Governance.Control.NotificationSettings.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts4.V2.Governance.Control.NotificationSettings.Get.route)
            }
            Self.record("DatadogContracts4.V2.Governance.Control.NotificationSettings.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts4.V2.Governance.Control.NotificationSettings.Update.route)
            }
            Self.record("DatadogContracts4.V2.Governance.Control.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.Control.List.route) }
            Self.record("DatadogContracts4.V2.Governance.Control.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.Control.Get.route) }
            Self.record("DatadogContracts4.V2.Governance.Control.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.Control.Update.route) }
            Self.record("DatadogContracts4.V2.Governance.Detections.Mitigate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.Detections.Mitigate.Run.route) }
            Self.record("DatadogContracts4.V2.Governance.Detections.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.Detections.Get.route) }
            Self.record("DatadogContracts4.V2.Governance.Detections.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.Detections.Update.route) }
            Self.record("DatadogContracts4.V2.Governance.Insights.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.Insights.List.route) }
            Self.record("DatadogContracts4.V2.Governance.NotificationSettings.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Governance.NotificationSettings.Get.route) }
            Self.record("DatadogContracts4.V2.Governance.NotificationSettings.Update.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Governance.NotificationSettings.Update.route) }
            Self.record("DatadogContracts4.V2.Governance.TagRules.Score.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Governance.TagRules.Score.Get.route) }
            Self.record("DatadogContracts4.V2.Governance.TagRules.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.TagRules.List.route) }
            Self.record("DatadogContracts4.V2.Governance.TagRules.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.TagRules.Create.route) }
            Self.record("DatadogContracts4.V2.Governance.TagRules.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.TagRules.Get.route) }
            Self.record("DatadogContracts4.V2.Governance.TagRules.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.TagRules.Update.route) }
            Self.record("DatadogContracts4.V2.Governance.TagRules.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.TagRules.Delete.route) }
            Self.record("DatadogContracts4.V2.Governance.TelemetryQuotas.List.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Governance.TelemetryQuotas.List.route) }
            Self.record("DatadogContracts4.V2.Governance.TelemetryQuotas.Create.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Governance.TelemetryQuotas.Create.route) }
            Self.record("DatadogContracts4.V2.Governance.TelemetryQuotas.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Governance.TelemetryQuotas.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts4.V2.Governance.TelemetryQuotas.Update.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Governance.TelemetryQuotas.Update.route) }
            Self.record("DatadogContracts4.V2.Governance.TelemetryQuotas.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Governance.TelemetryQuotas.Delete.route) }
            Self.record("DatadogContracts4.V2.Governance.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.Get.route) }
            Self.record("DatadogContracts4.V2.Governance.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Governance.Replace.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Parts.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Parts.Replace.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Datasets.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Datasets.List.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Create.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Get.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Delete.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Complete.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Complete.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Runs.Compare.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Runs.Compare.Get.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Runs.EndpointConfig.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Runs.EndpointConfig.Replace.route)
            }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Runs.Import.Run.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Runs.Import.Run.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Runs.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Runs.Get.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Runs.Cancel.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Runs.Cancel.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Runs.List.route", expected: 4) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Runs.List.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Runs.Create.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Runs.Create.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Sweeps.Compare.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Sweeps.Compare.Get.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Sweeps.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Sweeps.Get.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Sweeps.Cancel.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Sweeps.Cancel.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Sweeps.List.route", expected: 4) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Sweeps.List.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Sweeps.Create.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Sweeps.Create.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.TestConnection.Run.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.TestConnection.Run.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.List.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.List.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Create.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Get.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Update.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Update.route) }
            Self.record("DatadogContracts4.V2.Gpu.Benchmarks.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Gpu.Benchmarks.Delete.route) }
            Self.record("DatadogContracts4.V2.Hamr.Get.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Hamr.Get.route) }
            Self.record("DatadogContracts4.V2.Hamr.Create.route", expected: 2) { Benchmark.consume(DatadogContracts4.V2.Hamr.Create.route) }
            Self.record("DatadogContracts4.V2.IdentityProviders.Users.List.route", expected: 4) { Benchmark.consume(DatadogContracts4.V2.IdentityProviders.Users.List.route) }
            Self.record("DatadogContracts4.V2.IdentityProviders.List.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.IdentityProviders.List.route) }
            Self.record("DatadogContracts4.V2.IdentityProviders.Update.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.IdentityProviders.Update.route) }
            Self.record("DatadogContracts4.V2.Idp.EntityIntegrations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Idp.EntityIntegrations.Get.route) }
            Self.record("DatadogContracts4.V2.Idp.EntityIntegrations.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Idp.EntityIntegrations.Replace.route) }
            Self.record("DatadogContracts4.V2.Idp.EntityIntegrations.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts4.V2.Idp.EntityIntegrations.Delete.route) }
        }
    }
#endif

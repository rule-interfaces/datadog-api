#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_20
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts20.V2.Statuspages.Degradations.Backfill.Run.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Degradations.Backfill.Run.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Degradations.Updates.Update.route", expected: 4) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Degradations.Updates.Update.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Degradations.Updates.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Degradations.Updates.Delete.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Degradations.List.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Degradations.List.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Degradations.Create.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Degradations.Create.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Degradations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Degradations.Get.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Degradations.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Degradations.Update.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Degradations.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Degradations.Delete.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Maintenances.Backfill.Run.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Maintenances.Backfill.Run.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Maintenances.Updates.Update.route", expected: 4) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Maintenances.Updates.Update.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Maintenances.List.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Maintenances.List.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Maintenances.Create.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Maintenances.Create.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Maintenances.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Maintenances.Get.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Maintenances.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Maintenances.Update.route) }
            Self.record("DatadogContracts20.V2.Statuspages.AccessPolicies.Email.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.AccessPolicies.Email.List.route) }
            Self.record("DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Create.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Create.route) }
            Self.record("DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Delete.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Components.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Components.List.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Components.Create.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Components.Create.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Components.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Components.Get.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Components.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Components.Update.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Components.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Components.Delete.route) }
            Self.record("DatadogContracts20.V2.Statuspages.DegradationTemplates.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.DegradationTemplates.List.route) }
            Self.record("DatadogContracts20.V2.Statuspages.DegradationTemplates.Create.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.DegradationTemplates.Create.route) }
            Self.record("DatadogContracts20.V2.Statuspages.DegradationTemplates.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.DegradationTemplates.Get.route) }
            Self.record("DatadogContracts20.V2.Statuspages.DegradationTemplates.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.DegradationTemplates.Update.route) }
            Self.record("DatadogContracts20.V2.Statuspages.DegradationTemplates.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.DegradationTemplates.Delete.route) }
            Self.record("DatadogContracts20.V2.Statuspages.MaintenanceTemplates.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.MaintenanceTemplates.List.route) }
            Self.record("DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Create.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Create.route) }
            Self.record("DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Get.route) }
            Self.record("DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Update.route) }
            Self.record("DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Delete.route) }
            Self.record("DatadogContracts20.V2.Statuspages.List.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Statuspages.List.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Create.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Create.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Get.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Update.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Update.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Delete.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Publish.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Publish.route) }
            Self.record("DatadogContracts20.V2.Statuspages.Unpublish.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Statuspages.Unpublish.route) }
            Self.record("DatadogContracts20.V2.Stegadography.GetWidgets.Run.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Stegadography.GetWidgets.Run.route) }
            Self.record("DatadogContracts20.V2.Synthetics.ApiMultistep.Subtests.Parents.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts20.V2.Synthetics.ApiMultistep.Subtests.Parents.List.route)
            }
            Self.record("DatadogContracts20.V2.Synthetics.ApiMultistep.Subtests.Get.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.ApiMultistep.Subtests.Get.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Downtimes.Tests.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Downtimes.Tests.Replace.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Downtimes.Tests.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Downtimes.Tests.Delete.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Downtimes.List.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Downtimes.List.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Downtimes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Downtimes.Create.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Downtimes.Get.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Downtimes.Get.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Downtimes.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Downtimes.Replace.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Downtimes.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Downtimes.Delete.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Settings.OnDemandConcurrencyCap.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts20.V2.Synthetics.Settings.OnDemandConcurrencyCap.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts20.V2.Synthetics.Settings.OnDemandConcurrencyCap.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts20.V2.Synthetics.Settings.OnDemandConcurrencyCap.Create.route)
            }
            Self.record("DatadogContracts20.V2.Synthetics.Suites.BulkDelete.Run.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Suites.BulkDelete.Run.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Suites.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Suites.Search.Run.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Suites.Jsonpatch.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Suites.Jsonpatch.Update.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Suites.Create.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Suites.Create.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Suites.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Suites.Get.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Suites.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Suites.Replace.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Browser.Results.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Browser.Results.List.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Browser.Results.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Browser.Results.Get.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.BulkDelete.Run.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.BulkDelete.Run.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Fast.Get.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Fast.Get.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Network.Create.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Network.Create.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Network.Get.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Network.Get.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Network.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Network.Replace.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.PollResults.List.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.PollResults.List.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Files.Download.Run.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Files.Download.Run.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Create.route)
            }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadAbort.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadAbort.Run.route)
            }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadComplete.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Files.MultipartUploadComplete.Run.route)
            }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.ParentSuites.List.route", expected: 4) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.ParentSuites.List.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Results.List.route", expected: 4) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Results.List.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.Results.Get.route", expected: 4) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.Results.Get.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.VersionHistory.List.route", expected: 4) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.VersionHistory.List.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Get.route", expected: 4) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Get.route) }
            Self.record("DatadogContracts20.V2.Synthetics.Variables.Jsonpatch.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Synthetics.Variables.Jsonpatch.Update.route) }
            Self.record("DatadogContracts20.V2.Tags.Enrichment.Reorder.Run.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Tags.Enrichment.Reorder.Run.route) }
            Self.record("DatadogContracts20.V2.Tags.Enrichment.Status.List.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Tags.Enrichment.Status.List.route) }
            Self.record("DatadogContracts20.V2.Tags.Enrichment.ValidateQuery.Run.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Tags.Enrichment.ValidateQuery.Run.route) }
            Self.record("DatadogContracts20.V2.Tags.Enrichment.List.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Tags.Enrichment.List.route) }
            Self.record("DatadogContracts20.V2.Tags.Enrichment.Create.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Tags.Enrichment.Create.route) }
            Self.record("DatadogContracts20.V2.Tags.Enrichment.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Tags.Enrichment.Get.route) }
            Self.record("DatadogContracts20.V2.Tags.Enrichment.Update.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Tags.Enrichment.Update.route) }
            Self.record("DatadogContracts20.V2.Tags.Enrichment.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Tags.Enrichment.Delete.route) }
            Self.record("DatadogContracts20.V2.Team.Connections.List.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Team.Connections.List.route) }
            Self.record("DatadogContracts20.V2.Team.Connections.Create.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Team.Connections.Create.route) }
            Self.record("DatadogContracts20.V2.Team.Connections.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Team.Connections.Delete.route) }
            Self.record("DatadogContracts20.V2.Team.Sync.List.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Team.Sync.List.route) }
            Self.record("DatadogContracts20.V2.Team.Sync.Run.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Team.Sync.Run.route) }
            Self.record("DatadogContracts20.V2.Team.Links.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Links.List.route) }
            Self.record("DatadogContracts20.V2.Team.Links.Create.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Links.Create.route) }
            Self.record("DatadogContracts20.V2.Team.Links.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Links.Get.route) }
            Self.record("DatadogContracts20.V2.Team.Links.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Links.Update.route) }
            Self.record("DatadogContracts20.V2.Team.Links.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Links.Delete.route) }
            Self.record("DatadogContracts20.V2.Team.Members.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Members.List.route) }
            Self.record("DatadogContracts20.V2.Team.Memberships.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Memberships.List.route) }
            Self.record("DatadogContracts20.V2.Team.Memberships.Create.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Memberships.Create.route) }
            Self.record("DatadogContracts20.V2.Team.Memberships.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Memberships.Update.route) }
            Self.record("DatadogContracts20.V2.Team.Memberships.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Memberships.Delete.route) }
            Self.record("DatadogContracts20.V2.Team.NotificationRules.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.NotificationRules.List.route) }
            Self.record("DatadogContracts20.V2.Team.NotificationRules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.NotificationRules.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts20.V2.Team.NotificationRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.NotificationRules.Get.route) }
            Self.record("DatadogContracts20.V2.Team.NotificationRules.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.NotificationRules.Update.route) }
            Self.record("DatadogContracts20.V2.Team.NotificationRules.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.NotificationRules.Delete.route) }
            Self.record("DatadogContracts20.V2.Team.PermissionSettings.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.PermissionSettings.List.route) }
            Self.record("DatadogContracts20.V2.Team.PermissionSettings.Update.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.PermissionSettings.Update.route) }
            Self.record("DatadogContracts20.V2.Team.MemberTeams.List.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.MemberTeams.List.route) }
            Self.record("DatadogContracts20.V2.Team.MemberTeams.Create.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.MemberTeams.Create.route) }
            Self.record("DatadogContracts20.V2.Team.MemberTeams.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.MemberTeams.Delete.route) }
            Self.record("DatadogContracts20.V2.Team.List.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Team.List.route) }
            Self.record("DatadogContracts20.V2.Team.Create.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Team.Create.route) }
            Self.record("DatadogContracts20.V2.Team.Get.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Get.route) }
            Self.record("DatadogContracts20.V2.Team.Update.route", expected: 2) { Benchmark.consume(DatadogContracts20.V2.Team.Update.route) }
            Self.record("DatadogContracts20.V2.Team.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts20.V2.Team.Delete.route) }
        }
    }
#endif

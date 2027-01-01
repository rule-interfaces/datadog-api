#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_10
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts10.V2.Rum.Analytics.Aggregate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Analytics.Aggregate.Run.route) }
            Self.record("DatadogContracts10.V2.Rum.Applications.GeoipProcessing.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Rum.Applications.GeoipProcessing.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Applications.GeoipProcessing.Update.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Rum.Applications.GeoipProcessing.Update.route) }
            Self.record("DatadogContracts10.V2.Rum.Applications.Relationships.RetentionFilters.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.Relationships.RetentionFilters.Update.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilterSuggestions.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilterSuggestions.List.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.List.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.Create.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.Get.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.Update.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Permanent.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Permanent.List.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Permanent.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Permanent.Get.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Permanent.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Permanent.Update.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Create.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Get.route", expected: 4) { Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Update.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.RetentionFilters.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Applications.RetentionFilters.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Applications.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Applications.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Applications.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Applications.Create.route) }
            Self.record("DatadogContracts10.V2.Rum.Applications.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Applications.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Applications.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Applications.Update.route) }
            Self.record("DatadogContracts10.V2.Rum.Applications.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Applications.Delete.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Archive.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Archive.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Archive.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Archive.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Archive.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Archive.Replace.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Archive.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Archive.Delete.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Metrics.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Metrics.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Metrics.Create.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Metrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Metrics.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Metrics.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Metrics.Update.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Metrics.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Metrics.Delete.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.RetentionQuota.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.RetentionQuota.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.RetentionQuota.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.RetentionQuota.Replace.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.RetentionQuota.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.RetentionQuota.Delete.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Operations.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Operations.Create.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Create.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Config.TeamsOwnership.Rules.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.TeamsOwnership.Rules.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Create.route) }
            Self.record("DatadogContracts10.V2.Rum.Config.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Config.Update.route) }
            Self.record("DatadogContracts10.V2.Rum.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Events.Search.Run.route) }
            Self.record("DatadogContracts10.V2.Rum.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Events.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Operations.ByName.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Operations.ByName.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Operations.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Operations.Search.Run.route) }
            Self.record("DatadogContracts10.V2.Rum.Operations.StrongLinks.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Operations.StrongLinks.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Operations.StrongLinks.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Operations.StrongLinks.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts10.V2.Rum.Operations.StrongLinks.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Operations.StrongLinks.Replace.route) }
            Self.record("DatadogContracts10.V2.Rum.Operations.StrongLinks.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Operations.StrongLinks.Delete.route) }
            Self.record("DatadogContracts10.V2.Rum.Operations.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Operations.Create.route) }
            Self.record("DatadogContracts10.V2.Rum.Operations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Rum.Operations.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Operations.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Operations.Replace.route) }
            Self.record("DatadogContracts10.V2.Rum.Operations.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Operations.Delete.route) }
            Self.record("DatadogContracts10.V2.Rum.Query.Insight.AggregatedLongTasks.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Query.Insight.AggregatedLongTasks.Create.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Query.Insight.AggregatedWaterfall.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Query.Insight.AggregatedWaterfall.Create.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Query.Timeseries.Aggregate.Get.route", expected: 4) { Benchmark.consume(DatadogContracts10.V2.Rum.Query.Timeseries.Aggregate.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Query.Timeseries.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Query.Timeseries.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Recover.Count.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Recover.Count.Create.route) }
            Self.record("DatadogContracts10.V2.Rum.Recover.Requests.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Recover.Requests.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Recover.Requests.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Recover.Requests.Create.route) }
            Self.record("DatadogContracts10.V2.Rum.Recover.Requests.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Recover.Requests.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Recover.Requests.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Recover.Requests.Update.route) }
            Self.record("DatadogContracts10.V2.Rum.Recover.Sessions.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Recover.Sessions.Create.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.DeletePlaylistIdRequest.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.DeletePlaylistIdRequest.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Replace.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.DeletePlaylistIdSessionId.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.DeletePlaylistIdSessionId.route)
            }
            Self.record("DatadogContracts10.V2.Rum.Replay.Playlists.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Playlists.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Playlists.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Playlists.Create.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Playlists.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Playlists.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Playlists.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Playlists.Replace.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Playlists.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Playlists.Delete.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Sessions.Views.Segments.Get.route", expected: 4) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Sessions.Views.Segments.Get.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Sessions.Watchers.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Sessions.Watchers.List.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Sessions.Watches.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Sessions.Watches.Create.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.Sessions.Watches.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Rum.Replay.Sessions.Watches.Delete.route) }
            Self.record("DatadogContracts10.V2.Rum.Replay.ViewershipHistory.Sessions.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Rum.Replay.ViewershipHistory.Sessions.List.route)
            }
            Self.record("DatadogContracts10.V2.SamlConfigurations.IdpMetadata.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.SamlConfigurations.IdpMetadata.Create.route) }
            Self.record("DatadogContracts10.V2.SamlConfigurations.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.SamlConfigurations.List.route) }
            Self.record("DatadogContracts10.V2.SamlConfigurations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.SamlConfigurations.Get.route) }
            Self.record("DatadogContracts10.V2.SamlConfigurations.Update.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.SamlConfigurations.Update.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Campaigns.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Campaigns.List.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Campaigns.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Campaigns.Create.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Campaigns.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Campaigns.Get.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Campaigns.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Campaigns.Replace.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Campaigns.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Campaigns.Delete.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Outcomes.Batch.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Outcomes.Batch.Create.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Outcomes.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Outcomes.List.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Outcomes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Outcomes.Create.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Rules.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Rules.List.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Rules.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Rules.Create.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Rules.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Rules.Update.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Rules.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Rules.Delete.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Scorecards.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Scorecards.List.route) }
            Self.record("DatadogContracts10.V2.Scorecard.Scores.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Scorecard.Scores.Get.route) }
            Self.record("DatadogContracts10.V2.Seats.Users.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Seats.Users.List.route) }
            Self.record("DatadogContracts10.V2.Seats.Users.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Seats.Users.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts10.V2.Seats.Users.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Seats.Users.Delete.route) }
            Self.record("DatadogContracts10.V2.SecurityEntities.RiskScores.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.SecurityEntities.RiskScores.List.route) }
            Self.record("DatadogContracts10.V2.SecurityEntities.RiskScores.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.SecurityEntities.RiskScores.Get.route) }
            Self.record("DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners.List.route)
            }
            Self.record("DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners.Get.route)
            }
            Self.record("DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners.Replace.route)
            }
            Self.record("DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Security.Asm.Services.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Asm.Services.Get.route) }
            Self.record("DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Validate.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Validate.Run.route)
            }
            Self.record("DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Publish.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Publish.Update.route)
            }
            Self.record("DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Revisions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Revisions.List.route)
            }
            Self.record("DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.List.route)
            }
            Self.record("DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Get.route)
            }
            Self.record("DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Update.route)
            }
            Self.record("DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Assignee.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.Assignee.Update.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.List.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.Get.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.Disable.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.Disable.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.Enable.route", expected: 4) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.Enable.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Reorder.Run.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Reorder.Run.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.List.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Get.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Replace.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Reorder.Run.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Reorder.Run.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.InboxRules.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.InboxRules.List.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Get.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Replace.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Reorder.Run.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Reorder.Run.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.MuteRules.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.MuteRules.List.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Get.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Replace.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.MuteRules.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.Reorder.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.Reorder.Run.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.List.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.Get.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.Replace.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.Reorder.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.Reorder.Run.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.List.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.Get.route)
            }
        }

        @Test
        func `Routes 4`() {
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.Replace.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.CasesValue.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.CasesValue.Create.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.CasesValue.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.CasesValue.Delete.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.CasesValue.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.CasesValue.Update.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.JiraIssues.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.JiraIssues.Create.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.JiraIssues.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.JiraIssues.Update.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.LinearIssues.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.LinearIssues.Create.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.LinearIssues.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.LinearIssues.Update.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.Mute.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.Mute.Update.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.NotificationRules.Preview.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.NotificationRules.Preview.Run.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.NotificationRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.NotificationRules.List.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.NotificationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.NotificationRules.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.NotificationRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.NotificationRules.Get.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.NotificationRules.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.NotificationRules.Replace.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.NotificationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.NotificationRules.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.Search.Run.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.ServicenowTickets.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.ServicenowTickets.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.ServicenowTickets.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Findings.ServicenowTickets.Update.route)
            }
            Self.record("DatadogContracts10.V2.Security.Findings.Severity.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.Severity.Update.route) }
            Self.record("DatadogContracts10.V2.Security.Findings.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Findings.List.route) }
            Self.record("DatadogContracts10.V2.Security.Ownership.History.ListResourceIdQuery.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Ownership.History.ListResourceIdQuery.route)
            }
            Self.record("DatadogContracts10.V2.Security.Ownership.History.ListResourceIdOwnerType.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Ownership.History.ListResourceIdOwnerType.route)
            }
            Self.record("DatadogContracts10.V2.Security.Ownership.Evidence.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Security.Ownership.Evidence.Get.route) }
            Self.record("DatadogContracts10.V2.Security.Ownership.GetResourceId.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Ownership.GetResourceId.route) }
            Self.record("DatadogContracts10.V2.Security.Ownership.GetResourceIdOwnerType.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Ownership.GetResourceIdOwnerType.route)
            }
            Self.record("DatadogContracts10.V2.Security.Ownership.Feedback.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Security.Ownership.Feedback.route) }
            Self.record("DatadogContracts10.V2.Security.RemediationGroups.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Security.RemediationGroups.List.route) }
            Self.record("DatadogContracts10.V2.Security.RemediationGroups.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Security.RemediationGroups.Get.route) }
            Self.record("DatadogContracts10.V2.Security.Sboms.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Sboms.List.route) }
            Self.record("DatadogContracts10.V2.Security.Sboms.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Sboms.Get.route) }
            Self.record("DatadogContracts10.V2.Security.ScannedAssetsMetadata.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Security.ScannedAssetsMetadata.List.route) }
            Self.record("DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors.Get.route)
            }
            Self.record("DatadogContracts10.V2.Security.Siem.IocExplorer.Indicator.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Siem.IocExplorer.Indicator.Get.route) }
            Self.record("DatadogContracts10.V2.Security.Siem.IocExplorer.Triage.Run.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Siem.IocExplorer.Triage.Run.route) }
            Self.record("DatadogContracts10.V2.Security.Siem.IocExplorer.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Siem.IocExplorer.List.route) }
            Self.record("DatadogContracts10.V2.Security.Signals.NotificationRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Security.Signals.NotificationRules.Get.route) }
            Self.record("DatadogContracts10.V2.Security.Signals.NotificationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Signals.NotificationRules.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.Signals.NotificationRules.GetId.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Signals.NotificationRules.GetId.route)
            }
            Self.record("DatadogContracts10.V2.Security.Signals.NotificationRules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Signals.NotificationRules.Update.route)
            }
            Self.record("DatadogContracts10.V2.Security.Signals.NotificationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Signals.NotificationRules.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Security.ThreatIntel.Stix.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.ThreatIntel.Stix.Create.route) }
            Self.record("DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Get.route)
            }
            Self.record("DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Create.route)
            }
            Self.record("DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.GetId.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.GetId.route)
            }
            Self.record("DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Update.route)
            }
            Self.record("DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Security.Vulnerabilities.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Vulnerabilities.List.route) }
            Self.record("DatadogContracts10.V2.Security.Vulnerabilities.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Security.Vulnerabilities.Create.route) }
            Self.record("DatadogContracts10.V2.Security.VulnerableAssets.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Security.VulnerableAssets.List.route) }
        }
    }
#endif

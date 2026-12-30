#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_18
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts18.V2.Rum.Analytics.Aggregate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Analytics.Aggregate.Run.route) }
            Self.record("DatadogContracts18.V2.Rum.Applications.GeoipProcessing.Get.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.Rum.Applications.GeoipProcessing.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Applications.GeoipProcessing.Update.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.Rum.Applications.GeoipProcessing.Update.route) }
            Self.record("DatadogContracts18.V2.Rum.Applications.Relationships.RetentionFilters.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.Relationships.RetentionFilters.Update.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilterSuggestions.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilterSuggestions.List.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.List.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Create.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Get.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Update.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Delete.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.List.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.Get.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.Update.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.List.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Create.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Get.route", expected: 4) { Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Update.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.RetentionFilters.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Delete.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Applications.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Applications.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Applications.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Applications.Create.route) }
            Self.record("DatadogContracts18.V2.Rum.Applications.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Applications.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Applications.Update.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Applications.Update.route) }
            Self.record("DatadogContracts18.V2.Rum.Applications.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Applications.Delete.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Archive.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Archive.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Archive.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Archive.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Archive.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Archive.Replace.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Archive.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Archive.Delete.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Metrics.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Metrics.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Metrics.Create.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Metrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Metrics.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Metrics.Update.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Metrics.Update.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Metrics.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Metrics.Delete.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.RetentionQuota.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.RetentionQuota.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.RetentionQuota.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.RetentionQuota.Replace.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.RetentionQuota.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.RetentionQuota.Delete.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Operations.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Operations.Create.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Create.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Delete.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Config.TeamsOwnership.Rules.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.TeamsOwnership.Rules.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Create.route) }
            Self.record("DatadogContracts18.V2.Rum.Config.Update.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Config.Update.route) }
            Self.record("DatadogContracts18.V2.Rum.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Events.Search.Run.route) }
            Self.record("DatadogContracts18.V2.Rum.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Events.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Operations.ByName.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Operations.ByName.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Operations.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Operations.Search.Run.route) }
            Self.record("DatadogContracts18.V2.Rum.Operations.StrongLinks.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Operations.StrongLinks.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Operations.StrongLinks.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Operations.StrongLinks.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts18.V2.Rum.Operations.StrongLinks.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Operations.StrongLinks.Replace.route) }
            Self.record("DatadogContracts18.V2.Rum.Operations.StrongLinks.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Operations.StrongLinks.Delete.route) }
            Self.record("DatadogContracts18.V2.Rum.Operations.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Operations.Create.route) }
            Self.record("DatadogContracts18.V2.Rum.Operations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.Rum.Operations.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Operations.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Operations.Replace.route) }
            Self.record("DatadogContracts18.V2.Rum.Operations.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Operations.Delete.route) }
            Self.record("DatadogContracts18.V2.Rum.Query.Insight.AggregatedLongTasks.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Query.Insight.AggregatedLongTasks.Create.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Query.Insight.AggregatedWaterfall.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Query.Insight.AggregatedWaterfall.Create.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Get.route", expected: 4) { Benchmark.consume(DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Query.Timeseries.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Query.Timeseries.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Recover.Count.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Recover.Count.Create.route) }
            Self.record("DatadogContracts18.V2.Rum.Recover.Requests.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Recover.Requests.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Recover.Requests.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Recover.Requests.Create.route) }
            Self.record("DatadogContracts18.V2.Rum.Recover.Requests.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Recover.Requests.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Recover.Requests.Update.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Recover.Requests.Update.route) }
            Self.record("DatadogContracts18.V2.Rum.Recover.Sessions.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Recover.Sessions.Create.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Playlists.Sessions.List.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Playlists.Sessions.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Playlists.Sessions.DeletePlaylistIdRequest.route", expected: 3) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Playlists.Sessions.DeletePlaylistIdRequest.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Replay.Playlists.Sessions.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Playlists.Sessions.Replace.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Playlists.Sessions.DeletePlaylistIdSessionId.route", expected: 3) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Playlists.Sessions.DeletePlaylistIdSessionId.route)
            }
            Self.record("DatadogContracts18.V2.Rum.Replay.Playlists.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Playlists.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Playlists.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Playlists.Create.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Playlists.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Playlists.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Playlists.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Playlists.Replace.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Playlists.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Playlists.Delete.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Get.route", expected: 4) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Get.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Sessions.Watchers.List.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Sessions.Watchers.List.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Sessions.Watches.Create.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Sessions.Watches.Create.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.Sessions.Watches.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.Rum.Replay.Sessions.Watches.Delete.route) }
            Self.record("DatadogContracts18.V2.Rum.Replay.ViewershipHistory.Sessions.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts18.V2.Rum.Replay.ViewershipHistory.Sessions.List.route)
            }
            Self.record("DatadogContracts18.V2.SamlConfigurations.IdpMetadata.Create.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.SamlConfigurations.IdpMetadata.Create.route) }
            Self.record("DatadogContracts18.V2.SamlConfigurations.List.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.SamlConfigurations.List.route) }
            Self.record("DatadogContracts18.V2.SamlConfigurations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.SamlConfigurations.Get.route) }
            Self.record("DatadogContracts18.V2.SamlConfigurations.Update.route", expected: 3) { Benchmark.consume(DatadogContracts18.V2.SamlConfigurations.Update.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Campaigns.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Campaigns.List.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Campaigns.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Campaigns.Create.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Campaigns.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Campaigns.Get.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Campaigns.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Campaigns.Replace.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Campaigns.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Campaigns.Delete.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Outcomes.Batch.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Outcomes.Batch.Create.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Outcomes.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Outcomes.List.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Outcomes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Outcomes.Create.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Rules.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Rules.List.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Rules.Create.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Rules.Create.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Rules.Update.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Rules.Update.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Rules.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Rules.Delete.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Scorecards.List.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Scorecards.List.route) }
            Self.record("DatadogContracts18.V2.Scorecard.Scores.Get.route", expected: 2) { Benchmark.consume(DatadogContracts18.V2.Scorecard.Scores.Get.route) }
        }
    }
#endif

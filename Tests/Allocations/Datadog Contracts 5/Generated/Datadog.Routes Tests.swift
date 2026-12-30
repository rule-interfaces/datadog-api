#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts5.V2.CasesValue.Aggregate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Aggregate.Run.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Bulk.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Bulk.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Count.Get.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Count.Get.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Link.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Link.List.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Link.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Link.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Link.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Link.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Favorites.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Favorites.List.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Favorites.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Favorites.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Favorites.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Favorites.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.NotificationRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.NotificationRules.List.route)
            }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.NotificationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.NotificationRules.Create.route)
            }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.NotificationRules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.NotificationRules.Update.route)
            }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.NotificationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.NotificationRules.Delete.route)
            }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Rules.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Rules.List.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Rules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Rules.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Rules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Rules.Get.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Rules.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Rules.Replace.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Rules.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Rules.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Rules.Disable.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Rules.Disable.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Rules.Enable.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Rules.Enable.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.List.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Get.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Update.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Update.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Projects.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Projects.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Types.CustomAttributes.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Types.CustomAttributes.List.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Types.CustomAttributes.ListCaseTypeId.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.CasesValue.Types.CustomAttributes.ListCaseTypeId.route)
            }
            Self.record("DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Update.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Update.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Types.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Types.List.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Types.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Types.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Types.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Types.Replace.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Types.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Types.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Views.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Views.List.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Views.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Views.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Views.Get.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Views.Get.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Views.Update.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Views.Update.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Views.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Views.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Comment.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Comment.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Comment.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Comment.Replace.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Comment.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Comment.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.CustomAttributes.Update.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.CustomAttributes.Update.route) }
            Self.record("DatadogContracts5.V2.CasesValue.CustomAttributes.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.CustomAttributes.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Insights.Replace.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Insights.Replace.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Insights.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Insights.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Relationships.Incidents.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.CasesValue.Relationships.Incidents.Create.route)
            }
            Self.record("DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Create.route)
            }
            Self.record("DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Update.route)
            }
            Self.record("DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Delete.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts5.V2.CasesValue.Relationships.Notebook.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Relationships.Notebook.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Relationships.Project.Update.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Relationships.Project.Update.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets.Create.route)
            }
            Self.record("DatadogContracts5.V2.CasesValue.Timelines.List.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Timelines.List.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Watchers.List.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Watchers.List.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Watchers.Update.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Watchers.Update.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Watchers.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Watchers.Delete.route) }
            Self.record("DatadogContracts5.V2.CasesValue.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.List.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Create.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Get.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Archive.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Archive.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Assign.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Assign.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Attributes.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Attributes.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Description.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Description.route) }
            Self.record("DatadogContracts5.V2.CasesValue.DueDate.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.DueDate.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Priority.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Priority.route) }
            Self.record("DatadogContracts5.V2.CasesValue.ResolvedReason.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.ResolvedReason.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Status.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Status.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Title.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Title.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Unarchive.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Unarchive.route) }
            Self.record("DatadogContracts5.V2.CasesValue.Unassign.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.CasesValue.Unassign.route) }
            Self.record("DatadogContracts5.V2.Catalog.Entity.Preview.Run.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Catalog.Entity.Preview.Run.route) }
            Self.record("DatadogContracts5.V2.Catalog.Entity.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Catalog.Entity.List.route) }
            Self.record("DatadogContracts5.V2.Catalog.Entity.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Catalog.Entity.Create.route) }
            Self.record("DatadogContracts5.V2.Catalog.Entity.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Catalog.Entity.Delete.route) }
            Self.record("DatadogContracts5.V2.Catalog.Kind.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Catalog.Kind.List.route) }
            Self.record("DatadogContracts5.V2.Catalog.Kind.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Catalog.Kind.Create.route) }
            Self.record("DatadogContracts5.V2.Catalog.Kind.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Catalog.Kind.Delete.route) }
            Self.record("DatadogContracts5.V2.Catalog.Relation.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Catalog.Relation.List.route) }
            Self.record("DatadogContracts5.V2.Ci.Github.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Ci.Github.Accounts.List.route) }
            Self.record("DatadogContracts5.V2.Ci.Github.Accounts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Ci.Github.Accounts.Update.route) }
            Self.record("DatadogContracts5.V2.Ci.Pipeline.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Ci.Pipeline.Create.route) }
            Self.record("DatadogContracts5.V2.Ci.Pipelines.Analytics.Aggregate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Ci.Pipelines.Analytics.Aggregate.Run.route) }
            Self.record("DatadogContracts5.V2.Ci.Pipelines.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Ci.Pipelines.Events.Search.Run.route) }
            Self.record("DatadogContracts5.V2.Ci.Pipelines.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Ci.Pipelines.Events.List.route) }
            Self.record("DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Create.route)
            }
            Self.record("DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Update.route)
            }
            Self.record("DatadogContracts5.V2.Ci.TestOptimization.Settings.Service.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Ci.TestOptimization.Settings.Service.Create.route)
            }
            Self.record("DatadogContracts5.V2.Ci.TestOptimization.Settings.Service.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Ci.TestOptimization.Settings.Service.Update.route)
            }
            Self.record("DatadogContracts5.V2.Ci.TestOptimization.Settings.Service.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Ci.TestOptimization.Settings.Service.Delete.route)
            }
            Self.record("DatadogContracts5.V2.Ci.Tests.Analytics.Aggregate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Ci.Tests.Analytics.Aggregate.Run.route) }
            Self.record("DatadogContracts5.V2.Ci.Tests.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Ci.Tests.Events.Search.Run.route) }
            Self.record("DatadogContracts5.V2.Ci.Tests.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Ci.Tests.Events.List.route) }
            Self.record("DatadogContracts5.V2.Cilogs.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Cilogs.Create.route) }
            Self.record("DatadogContracts5.V2.CloudIntegration.Accounts.List.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CloudIntegration.Accounts.List.route) }
            Self.record("DatadogContracts5.V2.CloudIntegration.Accounts.Create.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CloudIntegration.Accounts.Create.route) }
            Self.record("DatadogContracts5.V2.CloudIntegration.Accounts.Get.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CloudIntegration.Accounts.Get.route) }
            Self.record("DatadogContracts5.V2.CloudIntegration.Accounts.Update.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CloudIntegration.Accounts.Update.route) }
            Self.record("DatadogContracts5.V2.CloudIntegration.Accounts.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CloudIntegration.Accounts.Delete.route) }
            Self.record("DatadogContracts5.V2.CloudIntegration.Schema.Get.route", expected: 4) { Benchmark.consume(DatadogContracts5.V2.CloudIntegration.Schema.Get.route) }
        }
    }
#endif

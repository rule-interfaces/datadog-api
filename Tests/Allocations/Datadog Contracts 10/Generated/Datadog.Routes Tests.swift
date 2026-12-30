#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_10
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts.Replace.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Datasets.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.List.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Create.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Get.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Delete.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Complete.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Complete.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Runs.Compare.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Runs.Compare.Get.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig.Replace.route)
            }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import.Run.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import.Run.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Runs.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Runs.Get.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Runs.Cancel.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Runs.Cancel.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Runs.List.route", expected: 4) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Runs.List.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Runs.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Runs.Create.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare.Get.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Get.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Cancel.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Cancel.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.List.route", expected: 4) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.List.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Create.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.TestConnection.Run.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.TestConnection.Run.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.List.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Create.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Get.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Update.route) }
            Self.record("DatadogContracts10.V2.Gpu.Benchmarks.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Gpu.Benchmarks.Delete.route) }
            Self.record("DatadogContracts10.V2.Hamr.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Hamr.Get.route) }
            Self.record("DatadogContracts10.V2.Hamr.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Hamr.Create.route) }
            Self.record("DatadogContracts10.V2.IdentityProviders.Users.List.route", expected: 4) { Benchmark.consume(DatadogContracts10.V2.IdentityProviders.Users.List.route) }
            Self.record("DatadogContracts10.V2.IdentityProviders.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.IdentityProviders.List.route) }
            Self.record("DatadogContracts10.V2.IdentityProviders.Update.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.IdentityProviders.Update.route) }
            Self.record("DatadogContracts10.V2.Idp.EntityIntegrations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Idp.EntityIntegrations.Get.route) }
            Self.record("DatadogContracts10.V2.Idp.EntityIntegrations.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Idp.EntityIntegrations.Replace.route) }
            Self.record("DatadogContracts10.V2.Idp.EntityIntegrations.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Idp.EntityIntegrations.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.List.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Create.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Replace.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.Global.Settings.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Global.Settings.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Global.Settings.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Global.Settings.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Create.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Update.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Create.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Update.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.ImpactFields.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.ImpactFields.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.ImpactFields.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.ImpactFields.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.ImpactFields.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.ImpactFields.Replace.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.ImpactFields.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.ImpactFields.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.NotificationRules.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.NotificationRules.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.NotificationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.NotificationRules.Create.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.NotificationRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.NotificationRules.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.NotificationRules.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.NotificationRules.Replace.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts10.V2.Incidents.Config.NotificationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.NotificationRules.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.NotificationTemplates.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.List.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Create.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Get.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Update.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.List.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Create.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Get.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Update.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.Rules.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Rules.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Rules.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Rules.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Rules.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Rules.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Rules.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Rules.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Rules.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Rules.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Statuses.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Statuses.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Statuses.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Statuses.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Statuses.Get.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Statuses.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Statuses.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Statuses.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Statuses.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Statuses.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.TransitionForms.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.TransitionForms.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.TransitionForms.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.TransitionForms.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.TransitionForms.Update.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.TransitionForms.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Types.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Types.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Types.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Types.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Types.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Types.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Types.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Types.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.Types.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.Types.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.UserDefinedFields.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Create.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Update.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Create.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Update.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Import.Run.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Import.Run.route) }
            Self.record("DatadogContracts10.V2.Incidents.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Search.Run.route) }
            Self.record("DatadogContracts10.V2.Incidents.Ai.Postmortem.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Ai.Postmortem.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Attachments.Postmortems.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Attachments.Postmortems.Create.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Attachments.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Attachments.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Attachments.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Attachments.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Attachments.Update.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Attachments.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.Attachments.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Attachments.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.CasesValue.Page.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.CasesValue.Page.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts10.V2.Incidents.Configurations.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Configurations.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Configurations.Update.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Configurations.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.Impacts.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Impacts.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Impacts.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Impacts.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Impacts.Update.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Impacts.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.Impacts.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Impacts.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.Pages.Link.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Pages.Link.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Relationships.Integrations.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Relationships.Integrations.List.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Relationships.Integrations.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Relationships.Integrations.Create.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Relationships.Integrations.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Relationships.Integrations.Get.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Relationships.Integrations.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Relationships.Integrations.Update.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Relationships.Integrations.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts10.V2.Incidents.Relationships.Integrations.Delete.route)
            }
            Self.record("DatadogContracts10.V2.Incidents.Relationships.Todos.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Relationships.Todos.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Relationships.Todos.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Relationships.Todos.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Relationships.Todos.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Relationships.Todos.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Relationships.Todos.Update.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Relationships.Todos.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.Relationships.Todos.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Relationships.Todos.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.Responders.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Responders.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Responders.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Responders.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Responders.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Responders.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Responders.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Responders.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.TimestampOverrides.List.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.TimestampOverrides.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.TimestampOverrides.Create.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.TimestampOverrides.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.TimestampOverrides.Update.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.TimestampOverrides.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.TimestampOverrides.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.TimestampOverrides.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.List.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.List.route) }
            Self.record("DatadogContracts10.V2.Incidents.Create.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Create.route) }
            Self.record("DatadogContracts10.V2.Incidents.Get.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Get.route) }
            Self.record("DatadogContracts10.V2.Incidents.Update.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Update.route) }
            Self.record("DatadogContracts10.V2.Incidents.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts10.V2.Incidents.Delete.route) }
            Self.record("DatadogContracts10.V2.Incidents.Page.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.Page.route) }
            Self.record("DatadogContracts10.V2.Incidents.ServicenowRecords.route", expected: 3) { Benchmark.consume(DatadogContracts10.V2.Incidents.ServicenowRecords.route) }
        }
    }
#endif

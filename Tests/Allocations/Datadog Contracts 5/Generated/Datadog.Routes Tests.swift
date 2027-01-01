#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts5.V2.Incidents.Config.Global.IncidentHandles.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Global.IncidentHandles.List.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.Global.IncidentHandles.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Global.IncidentHandles.Create.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.Global.IncidentHandles.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Global.IncidentHandles.Replace.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.Global.IncidentHandles.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Global.IncidentHandles.Delete.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.Global.Settings.Get.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Global.Settings.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Global.Settings.Update.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Global.Settings.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.GoogleChatConfigurations.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.GoogleChatConfigurations.Create.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.GoogleChatConfigurations.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.GoogleChatConfigurations.Update.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.GoogleMeetConfigurations.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.GoogleMeetConfigurations.Create.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.GoogleMeetConfigurations.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.GoogleMeetConfigurations.Update.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.ImpactFields.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.ImpactFields.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.ImpactFields.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.ImpactFields.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.ImpactFields.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.ImpactFields.Replace.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.ImpactFields.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.ImpactFields.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.NotificationRules.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.NotificationRules.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.NotificationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.NotificationRules.Create.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.NotificationRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.NotificationRules.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.NotificationRules.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.NotificationRules.Replace.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.NotificationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.NotificationRules.Delete.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.NotificationTemplates.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.NotificationTemplates.List.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.NotificationTemplates.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.NotificationTemplates.Create.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.NotificationTemplates.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.NotificationTemplates.Get.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.NotificationTemplates.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.NotificationTemplates.Update.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.NotificationTemplates.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.NotificationTemplates.Delete.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.PostmortemTemplates.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.PostmortemTemplates.List.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.PostmortemTemplates.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.PostmortemTemplates.Create.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.PostmortemTemplates.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.PostmortemTemplates.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.PostmortemTemplates.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.PostmortemTemplates.Update.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.PostmortemTemplates.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.PostmortemTemplates.Delete.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.Rules.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Rules.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Rules.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Rules.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Rules.Get.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Rules.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Rules.Update.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Rules.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Rules.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Rules.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Statuses.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Statuses.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Statuses.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Statuses.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Statuses.Get.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Statuses.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Statuses.Update.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Statuses.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Statuses.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Statuses.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.TransitionForms.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.TransitionForms.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.TransitionForms.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.TransitionForms.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.TransitionForms.Update.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.TransitionForms.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Types.OrgSettings.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Types.OrgSettings.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Types.OrgSettings.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Types.OrgSettings.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Types.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Types.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Types.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Types.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Types.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Types.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Types.Update.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Types.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.Types.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.Types.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.UserDefinedFields.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.UserDefinedFields.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts5.V2.Incidents.Config.UserDefinedFields.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.UserDefinedFields.Create.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.UserDefinedFields.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.UserDefinedFields.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.UserDefinedFields.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.UserDefinedFields.Update.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.UserDefinedFields.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Config.UserDefinedFields.Delete.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Config.UserDefinedRoles.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.UserDefinedRoles.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.UserDefinedRoles.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.UserDefinedRoles.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.UserDefinedRoles.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.UserDefinedRoles.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.UserDefinedRoles.Update.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.UserDefinedRoles.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Config.UserDefinedRoles.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Config.UserDefinedRoles.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.Import.Run.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Import.Run.route) }
            Self.record("DatadogContracts5.V2.Incidents.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Search.Run.route) }
            Self.record("DatadogContracts5.V2.Incidents.Ai.Postmortem.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Ai.Postmortem.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Attachments.Postmortems.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Attachments.Postmortems.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Attachments.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Attachments.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Attachments.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Attachments.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Attachments.Update.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Attachments.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Attachments.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Attachments.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.CasesValue.Page.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.CasesValue.Page.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Configurations.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Configurations.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Configurations.Update.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Configurations.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Impacts.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Impacts.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Impacts.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Impacts.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Impacts.Update.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Impacts.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Impacts.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Impacts.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.Pages.Link.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Pages.Link.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Relationships.Integrations.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Relationships.Integrations.List.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Relationships.Integrations.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Relationships.Integrations.Create.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Relationships.Integrations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Relationships.Integrations.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Relationships.Integrations.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Relationships.Integrations.Update.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Relationships.Integrations.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.Incidents.Relationships.Integrations.Delete.route)
            }
            Self.record("DatadogContracts5.V2.Incidents.Relationships.Todos.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Relationships.Todos.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Relationships.Todos.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Relationships.Todos.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Relationships.Todos.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Relationships.Todos.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Relationships.Todos.Update.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Relationships.Todos.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Relationships.Todos.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Relationships.Todos.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.Responders.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Responders.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Responders.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Responders.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Responders.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Responders.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Responders.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Responders.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.TimestampOverrides.List.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.TimestampOverrides.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.TimestampOverrides.Create.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.TimestampOverrides.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.TimestampOverrides.Update.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.TimestampOverrides.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.TimestampOverrides.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.TimestampOverrides.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.List.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.List.route) }
            Self.record("DatadogContracts5.V2.Incidents.Create.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Create.route) }
            Self.record("DatadogContracts5.V2.Incidents.Get.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Get.route) }
            Self.record("DatadogContracts5.V2.Incidents.Update.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Update.route) }
            Self.record("DatadogContracts5.V2.Incidents.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts5.V2.Incidents.Delete.route) }
            Self.record("DatadogContracts5.V2.Incidents.Page.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.Page.route) }
            Self.record("DatadogContracts5.V2.Incidents.ServicenowRecords.route", expected: 3) { Benchmark.consume(DatadogContracts5.V2.Incidents.ServicenowRecords.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Databricks.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Databricks.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Databricks.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Databricks.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Databricks.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Databricks.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Databricks.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Databricks.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Databricks.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Databricks.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.GithubCosts.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.GithubCosts.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.GithubCosts.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.GithubCosts.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.GithubCosts.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.GithubCosts.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.GithubCosts.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.GithubCosts.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.GithubCosts.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.GithubCosts.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Delete.route)
            }
        }

        @Test
        func `Routes 4`() {
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Delete.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Twilio.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Twilio.Accounts.List.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Twilio.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Twilio.Accounts.Create.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Twilio.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Twilio.Accounts.Get.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Twilio.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Twilio.Accounts.Update.route)
            }
            Self.record("DatadogContracts5.V2.IntegrationInterfaces.Twilio.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts5.V2.IntegrationInterfaces.Twilio.Accounts.Delete.route)
            }
        }
    }
#endif

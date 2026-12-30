#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_15
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts15.V2.ModelGroups.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelGroups.List.route) }
            Self.record("DatadogContracts15.V2.ModelGroups.Create.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelGroups.Create.route) }
            Self.record("DatadogContracts15.V2.ModelGroups.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelGroups.Get.route) }
            Self.record("DatadogContracts15.V2.ModelGroups.Update.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelGroups.Update.route) }
            Self.record("DatadogContracts15.V2.ModelGroups.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelGroups.Delete.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Artifacts.Content.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Artifacts.Content.Get.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.FacetKeys.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.FacetKeys.List.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.FacetValues.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.FacetValues.List.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.ProjectFacetKeys.List.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.ProjectFacetKeys.List.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.List.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.List.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Projects.Artifacts.List.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Projects.Artifacts.List.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Projects.Owners.Update.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Projects.Owners.Update.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Projects.Owners.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Projects.Owners.Delete.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Projects.Star.Run.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Projects.Star.Run.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Projects.Star.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Projects.Star.Delete.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Projects.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Projects.List.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Projects.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Projects.Get.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Runs.Artifacts.List.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Runs.Artifacts.List.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Runs.Pin.Run.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Runs.Pin.Run.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Runs.Pin.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Runs.Pin.Delete.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Runs.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Runs.List.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Runs.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Runs.Get.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Runs.Update.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Runs.Update.route) }
            Self.record("DatadogContracts15.V2.ModelLabApi.Runs.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ModelLabApi.Runs.Delete.route) }
            Self.record("DatadogContracts15.V2.Models.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Models.List.route) }
            Self.record("DatadogContracts15.V2.Monitor.NotificationRule.List.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.Monitor.NotificationRule.List.route) }
            Self.record("DatadogContracts15.V2.Monitor.NotificationRule.Create.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.Monitor.NotificationRule.Create.route) }
            Self.record("DatadogContracts15.V2.Monitor.NotificationRule.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.Monitor.NotificationRule.Get.route) }
            Self.record("DatadogContracts15.V2.Monitor.NotificationRule.Update.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.Monitor.NotificationRule.Update.route) }
            Self.record("DatadogContracts15.V2.Monitor.NotificationRule.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.Monitor.NotificationRule.Delete.route) }
            Self.record("DatadogContracts15.V2.Monitor.Policy.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Policy.List.route) }
            Self.record("DatadogContracts15.V2.Monitor.Policy.Create.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Policy.Create.route) }
            Self.record("DatadogContracts15.V2.Monitor.Policy.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Policy.Get.route) }
            Self.record("DatadogContracts15.V2.Monitor.Policy.Update.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Policy.Update.route) }
            Self.record("DatadogContracts15.V2.Monitor.Policy.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Policy.Delete.route) }
            Self.record("DatadogContracts15.V2.Monitor.Template.Validate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Template.Validate.Run.route) }
            Self.record("DatadogContracts15.V2.Monitor.Template.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Template.List.route) }
            Self.record("DatadogContracts15.V2.Monitor.Template.Create.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Template.Create.route) }
            Self.record("DatadogContracts15.V2.Monitor.Template.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Template.Get.route) }
            Self.record("DatadogContracts15.V2.Monitor.Template.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Template.Replace.route) }
            Self.record("DatadogContracts15.V2.Monitor.Template.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Monitor.Template.Delete.route) }
            Self.record("DatadogContracts15.V2.Monitor.Template.ValidateTemplateId.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.Monitor.Template.ValidateTemplateId.route) }
            Self.record("DatadogContracts15.V2.Monitor.DowntimeMatches.List.route", expected: 4) { Benchmark.consume(DatadogContracts15.V2.Monitor.DowntimeMatches.List.route) }
            Self.record("DatadogContracts15.V2.Ndm.Devices.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Ndm.Devices.List.route) }
            Self.record("DatadogContracts15.V2.Ndm.Devices.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Ndm.Devices.Get.route) }
            Self.record("DatadogContracts15.V2.Ndm.Interfaces.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Ndm.Interfaces.List.route) }
            Self.record("DatadogContracts15.V2.Ndm.Tags.Devices.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Ndm.Tags.Devices.Get.route) }
            Self.record("DatadogContracts15.V2.Ndm.Tags.Devices.Update.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Ndm.Tags.Devices.Update.route) }
            Self.record("DatadogContracts15.V2.Ndm.Tags.Interfaces.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Ndm.Tags.Interfaces.Get.route) }
            Self.record("DatadogContracts15.V2.Ndm.Tags.Interfaces.Update.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Ndm.Tags.Interfaces.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts15.V2.Network.Connections.Aggregate.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Network.Connections.Aggregate.List.route) }
            Self.record("DatadogContracts15.V2.Network.Dns.Aggregate.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Network.Dns.Aggregate.List.route) }
            Self.record("DatadogContracts15.V2.Oauth2.WellKnown.OpenidConfiguration.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts15.V2.Oauth2.WellKnown.OpenidConfiguration.Get.route)
            }
            Self.record("DatadogContracts15.V2.Oauth2.WellKnown.Sites.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Oauth2.WellKnown.Sites.Get.route) }
            Self.record("DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Get.route) }
            Self.record("DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Create.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Create.route) }
            Self.record("DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Delete.route) }
            Self.record("DatadogContracts15.V2.Oauth2.Register.Run.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.Oauth2.Register.Run.route) }
            Self.record("DatadogContracts15.V2.ObsPipelines.Pipelines.Validate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ObsPipelines.Pipelines.Validate.Run.route) }
            Self.record("DatadogContracts15.V2.ObsPipelines.Pipelines.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ObsPipelines.Pipelines.List.route) }
            Self.record("DatadogContracts15.V2.ObsPipelines.Pipelines.Create.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ObsPipelines.Pipelines.Create.route) }
            Self.record("DatadogContracts15.V2.ObsPipelines.Pipelines.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ObsPipelines.Pipelines.Get.route) }
            Self.record("DatadogContracts15.V2.ObsPipelines.Pipelines.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ObsPipelines.Pipelines.Replace.route) }
            Self.record("DatadogContracts15.V2.ObsPipelines.Pipelines.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.ObsPipelines.Pipelines.Delete.route) }
            Self.record("DatadogContracts15.V2.OnCall.EscalationPolicies.List.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.EscalationPolicies.List.route) }
            Self.record("DatadogContracts15.V2.OnCall.EscalationPolicies.Create.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.EscalationPolicies.Create.route) }
            Self.record("DatadogContracts15.V2.OnCall.EscalationPolicies.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.EscalationPolicies.Get.route) }
            Self.record("DatadogContracts15.V2.OnCall.EscalationPolicies.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.EscalationPolicies.Replace.route) }
            Self.record("DatadogContracts15.V2.OnCall.EscalationPolicies.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.EscalationPolicies.Delete.route) }
            Self.record("DatadogContracts15.V2.OnCall.Pages.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.OnCall.Pages.List.route) }
            Self.record("DatadogContracts15.V2.OnCall.Pages.Create.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.OnCall.Pages.Create.route) }
            Self.record("DatadogContracts15.V2.OnCall.Pages.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.OnCall.Pages.Get.route) }
            Self.record("DatadogContracts15.V2.OnCall.Pages.Acknowledge.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Pages.Acknowledge.route) }
            Self.record("DatadogContracts15.V2.OnCall.Pages.Comments.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Pages.Comments.route) }
            Self.record("DatadogContracts15.V2.OnCall.Pages.Escalate.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Pages.Escalate.route) }
            Self.record("DatadogContracts15.V2.OnCall.Pages.Reroute.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Pages.Reroute.route) }
            Self.record("DatadogContracts15.V2.OnCall.Pages.Resolve.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Pages.Resolve.route) }
            Self.record("DatadogContracts15.V2.OnCall.Schedules.OnCall.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Schedules.OnCall.Get.route) }
            Self.record("DatadogContracts15.V2.OnCall.Schedules.Overrides.List.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Schedules.Overrides.List.route) }
            Self.record("DatadogContracts15.V2.OnCall.Schedules.Overrides.Create.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Schedules.Overrides.Create.route) }
            Self.record("DatadogContracts15.V2.OnCall.Schedules.Overrides.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Schedules.Overrides.Delete.route) }
            Self.record("DatadogContracts15.V2.OnCall.Schedules.Responders.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Schedules.Responders.Get.route) }
            Self.record("DatadogContracts15.V2.OnCall.Schedules.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.OnCall.Schedules.List.route) }
            Self.record("DatadogContracts15.V2.OnCall.Schedules.Create.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.OnCall.Schedules.Create.route) }
            Self.record("DatadogContracts15.V2.OnCall.Schedules.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.OnCall.Schedules.Get.route) }
            Self.record("DatadogContracts15.V2.OnCall.Schedules.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.OnCall.Schedules.Replace.route) }
            Self.record("DatadogContracts15.V2.OnCall.Schedules.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.OnCall.Schedules.Delete.route) }
            Self.record("DatadogContracts15.V2.OnCall.Teams.OnCall.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Teams.OnCall.Get.route) }
            Self.record("DatadogContracts15.V2.OnCall.Teams.RoutingRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Teams.RoutingRules.Get.route) }
            Self.record("DatadogContracts15.V2.OnCall.Teams.RoutingRules.Update.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Teams.RoutingRules.Update.route) }
            Self.record("DatadogContracts15.V2.OnCall.Teams.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.OnCall.Teams.List.route) }
            Self.record("DatadogContracts15.V2.OnCall.Teams.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V2.OnCall.Teams.Get.route) }
            Self.record("DatadogContracts15.V2.OnCall.Users.NotificationChannels.List.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Users.NotificationChannels.List.route) }
            Self.record("DatadogContracts15.V2.OnCall.Users.NotificationChannels.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts15.V2.OnCall.Users.NotificationChannels.Create.route)
            }
            Self.record("DatadogContracts15.V2.OnCall.Users.NotificationChannels.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Users.NotificationChannels.Get.route) }
            Self.record("DatadogContracts15.V2.OnCall.Users.NotificationChannels.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts15.V2.OnCall.Users.NotificationChannels.Delete.route)
            }
            Self.record("DatadogContracts15.V2.OnCall.Users.NotificationRules.List.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Users.NotificationRules.List.route) }
            Self.record("DatadogContracts15.V2.OnCall.Users.NotificationRules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Users.NotificationRules.Create.route) }
            Self.record("DatadogContracts15.V2.OnCall.Users.NotificationRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Users.NotificationRules.Get.route) }
            Self.record("DatadogContracts15.V2.OnCall.Users.NotificationRules.Update.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Users.NotificationRules.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts15.V2.OnCall.Users.NotificationRules.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts15.V2.OnCall.Users.NotificationRules.Delete.route) }
        }
    }
#endif

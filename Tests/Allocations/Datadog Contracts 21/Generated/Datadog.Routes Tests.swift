#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_21
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts21.V2.TeamHierarchyLinks.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.TeamHierarchyLinks.List.route) }
            Self.record("DatadogContracts21.V2.TeamHierarchyLinks.Create.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.TeamHierarchyLinks.Create.route) }
            Self.record("DatadogContracts21.V2.TeamHierarchyLinks.Get.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.TeamHierarchyLinks.Get.route) }
            Self.record("DatadogContracts21.V2.TeamHierarchyLinks.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.TeamHierarchyLinks.Delete.route) }
            Self.record("DatadogContracts21.V2.Test.FlakyTestManagement.Tests.Create.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Test.FlakyTestManagement.Tests.Create.route) }
            Self.record("DatadogContracts21.V2.Test.FlakyTestManagement.Tests.Update.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Test.FlakyTestManagement.Tests.Update.route) }
            Self.record("DatadogContracts21.V2.TimeseriesAnomalyInvestigations.Create.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.TimeseriesAnomalyInvestigations.Create.route) }
            Self.record("DatadogContracts21.V2.Trace.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Trace.Get.route) }
            Self.record("DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Grant.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Grant.Delete.route)
            }
            Self.record("DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.List.route) }
            Self.record("DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Get.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Get.route) }
            Self.record("DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Decision.route", expected: 4) {
                Benchmark.consume(DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Decision.route)
            }
            Self.record("DatadogContracts21.V2.Usage.BillingDimensionMapping.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.BillingDimensionMapping.List.route) }
            Self.record("DatadogContracts21.V2.Usage.CostByOrg.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Usage.CostByOrg.List.route) }
            Self.record("DatadogContracts21.V2.Usage.EstimatedCost.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Usage.EstimatedCost.List.route) }
            Self.record("DatadogContracts21.V2.Usage.HistoricalCost.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Usage.HistoricalCost.List.route) }
            Self.record("DatadogContracts21.V2.Usage.HourlyUsage.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Usage.HourlyUsage.List.route) }
            Self.record("DatadogContracts21.V2.Usage.MonthlyResources.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.MonthlyResources.List.route) }
            Self.record("DatadogContracts21.V2.Usage.ProjectedCost.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Usage.ProjectedCost.List.route) }
            Self.record("DatadogContracts21.V2.Usage.Quotas.Pending.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.Quotas.Pending.Delete.route) }
            Self.record("DatadogContracts21.V2.Usage.Quotas.GetQuotaNamespaceQuery.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Usage.Quotas.GetQuotaNamespaceQuery.route) }
            Self.record("DatadogContracts21.V2.Usage.Quotas.UpdateQuotaNamespaceQuery.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Usage.Quotas.UpdateQuotaNamespaceQuery.route) }
            Self.record("DatadogContracts21.V2.Usage.Quotas.GetQuotaNamespaceId.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Usage.Quotas.GetQuotaNamespaceId.route) }
            Self.record("DatadogContracts21.V2.Usage.Quotas.UpdateQuotaNamespaceId.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Usage.Quotas.UpdateQuotaNamespaceId.route) }
            Self.record("DatadogContracts21.V2.Usage.Quotas.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Usage.Quotas.Delete.route) }
            Self.record("DatadogContracts21.V2.Usage.Summary.AvailableFields.Get.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.Summary.AvailableFields.Get.route) }
            Self.record("DatadogContracts21.V2.Usage.TemporaryGrantRequests.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.TemporaryGrantRequests.List.route) }
            Self.record("DatadogContracts21.V2.Usage.TemporaryGrantRequests.Create.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.TemporaryGrantRequests.Create.route) }
            Self.record("DatadogContracts21.V2.Usage.TemporaryGrantRequests.Get.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.TemporaryGrantRequests.Get.route) }
            Self.record("DatadogContracts21.V2.Usage.TemporaryGrantRequests.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.TemporaryGrantRequests.Delete.route) }
            Self.record("DatadogContracts21.V2.Usage.UsageAttributionTypes.Get.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Usage.UsageAttributionTypes.Get.route) }
            Self.record("DatadogContracts21.V2.UserAuthorizedClients.Client.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.UserAuthorizedClients.Client.Delete.route) }
            Self.record("DatadogContracts21.V2.UserAuthorizedClients.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.UserAuthorizedClients.List.route) }
            Self.record("DatadogContracts21.V2.UserAuthorizedClients.Get.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.UserAuthorizedClients.Get.route) }
            Self.record("DatadogContracts21.V2.UserAuthorizedClients.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.UserAuthorizedClients.Delete.route) }
            Self.record("DatadogContracts21.V2.UserInvitations.Create.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.UserInvitations.Create.route) }
            Self.record("DatadogContracts21.V2.UserInvitations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.UserInvitations.Get.route) }
            Self.record("DatadogContracts21.V2.Users.IdentityProviders.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Users.IdentityProviders.List.route) }
            Self.record("DatadogContracts21.V2.Users.Invitations.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Users.Invitations.Delete.route) }
            Self.record("DatadogContracts21.V2.Users.Orgs.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Users.Orgs.List.route) }
            Self.record("DatadogContracts21.V2.Users.Permissions.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Users.Permissions.List.route) }
            Self.record("DatadogContracts21.V2.Users.Relationships.IdentityProviders.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts21.V2.Users.Relationships.IdentityProviders.Update.route)
            }
            Self.record("DatadogContracts21.V2.Users.Memberships.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Users.Memberships.List.route) }
            Self.record("DatadogContracts21.V2.Users.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Users.List.route) }
            Self.record("DatadogContracts21.V2.Users.Create.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Users.Create.route) }
            Self.record("DatadogContracts21.V2.Users.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Users.Get.route) }
            Self.record("DatadogContracts21.V2.Users.Update.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Users.Update.route) }
            Self.record("DatadogContracts21.V2.Users.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Users.Delete.route) }
            Self.record("DatadogContracts21.V2.Validate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Validate.Run.route) }
            Self.record("DatadogContracts21.V2.ValidateKeys.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.ValidateKeys.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts21.V2.WebIntegrations.Accounts.List.route", expected: 4) { Benchmark.consume(DatadogContracts21.V2.WebIntegrations.Accounts.List.route) }
            Self.record("DatadogContracts21.V2.WebIntegrations.Accounts.Create.route", expected: 4) { Benchmark.consume(DatadogContracts21.V2.WebIntegrations.Accounts.Create.route) }
            Self.record("DatadogContracts21.V2.WebIntegrations.Accounts.Get.route", expected: 4) { Benchmark.consume(DatadogContracts21.V2.WebIntegrations.Accounts.Get.route) }
            Self.record("DatadogContracts21.V2.WebIntegrations.Accounts.Update.route", expected: 4) { Benchmark.consume(DatadogContracts21.V2.WebIntegrations.Accounts.Update.route) }
            Self.record("DatadogContracts21.V2.WebIntegrations.Accounts.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts21.V2.WebIntegrations.Accounts.Delete.route) }
            Self.record("DatadogContracts21.V2.Widgets.GetExperienceTypeQuery.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Widgets.GetExperienceTypeQuery.route) }
            Self.record("DatadogContracts21.V2.Widgets.Update.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Widgets.Update.route) }
            Self.record("DatadogContracts21.V2.Widgets.GetExperienceTypeUuid.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Widgets.GetExperienceTypeUuid.route) }
            Self.record("DatadogContracts21.V2.Widgets.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Widgets.Replace.route) }
            Self.record("DatadogContracts21.V2.Widgets.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Widgets.Delete.route) }
            Self.record("DatadogContracts21.V2.Wif.Aws.IntakeMapping.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Aws.IntakeMapping.List.route) }
            Self.record("DatadogContracts21.V2.Wif.Aws.IntakeMapping.Create.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Aws.IntakeMapping.Create.route) }
            Self.record("DatadogContracts21.V2.Wif.Aws.IntakeMapping.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Aws.IntakeMapping.Get.route) }
            Self.record("DatadogContracts21.V2.Wif.Aws.IntakeMapping.Update.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Aws.IntakeMapping.Update.route) }
            Self.record("DatadogContracts21.V2.Wif.Aws.IntakeMapping.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Aws.IntakeMapping.Delete.route) }
            Self.record("DatadogContracts21.V2.Wif.Aws.PersonaMapping.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Aws.PersonaMapping.List.route) }
            Self.record("DatadogContracts21.V2.Wif.Aws.PersonaMapping.Create.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Aws.PersonaMapping.Create.route) }
            Self.record("DatadogContracts21.V2.Wif.Aws.PersonaMapping.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Aws.PersonaMapping.Get.route) }
            Self.record("DatadogContracts21.V2.Wif.Aws.PersonaMapping.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Aws.PersonaMapping.Delete.route) }
            Self.record("DatadogContracts21.V2.Wif.Github.IntakeMapping.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Github.IntakeMapping.List.route) }
            Self.record("DatadogContracts21.V2.Wif.Github.IntakeMapping.Create.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Github.IntakeMapping.Create.route) }
            Self.record("DatadogContracts21.V2.Wif.Github.IntakeMapping.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Github.IntakeMapping.Get.route) }
            Self.record("DatadogContracts21.V2.Wif.Github.IntakeMapping.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Github.IntakeMapping.Delete.route) }
            Self.record("DatadogContracts21.V2.Wif.Github.PersonaMapping.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Github.PersonaMapping.List.route) }
            Self.record("DatadogContracts21.V2.Wif.Github.PersonaMapping.Create.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Github.PersonaMapping.Create.route) }
            Self.record("DatadogContracts21.V2.Wif.Github.PersonaMapping.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Github.PersonaMapping.Get.route) }
            Self.record("DatadogContracts21.V2.Wif.Github.PersonaMapping.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Github.PersonaMapping.Delete.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.IntakeMapping.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.IntakeMapping.List.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Create.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Create.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Get.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Delete.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.PersonaMapping.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.PersonaMapping.List.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.PersonaMapping.Create.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.PersonaMapping.Create.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.PersonaMapping.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.PersonaMapping.Get.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.PersonaMapping.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.PersonaMapping.Delete.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.Provider.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.Provider.List.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.Provider.Create.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.Provider.Create.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.Provider.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.Provider.Get.route) }
            Self.record("DatadogContracts21.V2.Wif.Oidc.Provider.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Oidc.Provider.Delete.route) }
            Self.record("DatadogContracts21.V2.Wif.Terraform.PersonaMapping.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Terraform.PersonaMapping.List.route) }
            Self.record("DatadogContracts21.V2.Wif.Terraform.PersonaMapping.Create.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Terraform.PersonaMapping.Create.route) }
            Self.record("DatadogContracts21.V2.Wif.Terraform.PersonaMapping.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Terraform.PersonaMapping.Get.route) }
            Self.record("DatadogContracts21.V2.Wif.Terraform.PersonaMapping.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Wif.Terraform.PersonaMapping.Delete.route) }
            Self.record("DatadogContracts21.V2.Workflows.Instances.Cancel.Replace.route", expected: 4) { Benchmark.consume(DatadogContracts21.V2.Workflows.Instances.Cancel.Replace.route) }
            Self.record("DatadogContracts21.V2.Workflows.Instances.List.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Workflows.Instances.List.route) }
            Self.record("DatadogContracts21.V2.Workflows.Instances.Create.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Workflows.Instances.Create.route) }
            Self.record("DatadogContracts21.V2.Workflows.Instances.Get.route", expected: 3) { Benchmark.consume(DatadogContracts21.V2.Workflows.Instances.Get.route) }
            Self.record("DatadogContracts21.V2.Workflows.List.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Workflows.List.route) }
            Self.record("DatadogContracts21.V2.Workflows.Create.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Workflows.Create.route) }
            Self.record("DatadogContracts21.V2.Workflows.Get.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Workflows.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts21.V2.Workflows.Update.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Workflows.Update.route) }
            Self.record("DatadogContracts21.V2.Workflows.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts21.V2.Workflows.Delete.route) }
        }
    }
#endif

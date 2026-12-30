#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_16
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts16.V2.Org.Disable.Run.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Org.Disable.Run.route) }
            Self.record("DatadogContracts16.V2.Org.SamlConfigurations.Update.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Org.SamlConfigurations.Update.route) }
            Self.record("DatadogContracts16.V2.Org.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Org.List.route) }
            Self.record("DatadogContracts16.V2.OrgAuthorizedClients.User.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts16.V2.OrgAuthorizedClients.User.Delete.route) }
            Self.record("DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.List.route)
            }
            Self.record("DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Delete.route)
            }
            Self.record("DatadogContracts16.V2.OrgAuthorizedClients.List.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgAuthorizedClients.List.route) }
            Self.record("DatadogContracts16.V2.OrgAuthorizedClients.Get.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgAuthorizedClients.Get.route) }
            Self.record("DatadogContracts16.V2.OrgAuthorizedClients.Update.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgAuthorizedClients.Update.route) }
            Self.record("DatadogContracts16.V2.OrgAuthorizedClients.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgAuthorizedClients.Delete.route) }
            Self.record("DatadogContracts16.V2.OrgConfigs.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgConfigs.List.route) }
            Self.record("DatadogContracts16.V2.OrgConfigs.Get.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgConfigs.Get.route) }
            Self.record("DatadogContracts16.V2.OrgConfigs.Update.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgConfigs.Update.route) }
            Self.record("DatadogContracts16.V2.OrgConnections.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgConnections.List.route) }
            Self.record("DatadogContracts16.V2.OrgConnections.Create.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgConnections.Create.route) }
            Self.record("DatadogContracts16.V2.OrgConnections.Update.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgConnections.Update.route) }
            Self.record("DatadogContracts16.V2.OrgConnections.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgConnections.Delete.route) }
            Self.record("DatadogContracts16.V2.OrgGroupMemberships.Bulk.Update.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupMemberships.Bulk.Update.route) }
            Self.record("DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.Run.route) }
            Self.record("DatadogContracts16.V2.OrgGroupMemberships.List.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupMemberships.List.route) }
            Self.record("DatadogContracts16.V2.OrgGroupMemberships.Create.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupMemberships.Create.route) }
            Self.record("DatadogContracts16.V2.OrgGroupMemberships.Get.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupMemberships.Get.route) }
            Self.record("DatadogContracts16.V2.OrgGroupMemberships.Update.route", expected: 4) { Benchmark.consume(DatadogContracts16.V2.OrgGroupMemberships.Update.route) }
            Self.record("DatadogContracts16.V2.OrgGroupMemberships.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupMemberships.Delete.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicies.List.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicies.List.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicies.Create.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicies.Create.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicies.Get.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicies.Get.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicies.Update.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicies.Update.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicies.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicies.Delete.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicyConfigs.List.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicyConfigs.List.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicyOverrides.List.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicyOverrides.List.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicyOverrides.Create.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicyOverrides.Create.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicyOverrides.Get.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicyOverrides.Get.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicyOverrides.Update.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicyOverrides.Update.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicyOverrides.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicyOverrides.Delete.route) }
            Self.record("DatadogContracts16.V2.OrgGroupPolicySuggestions.List.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.OrgGroupPolicySuggestions.List.route) }
            Self.record("DatadogContracts16.V2.OrgGroups.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgGroups.List.route) }
            Self.record("DatadogContracts16.V2.OrgGroups.Create.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgGroups.Create.route) }
            Self.record("DatadogContracts16.V2.OrgGroups.Get.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgGroups.Get.route) }
            Self.record("DatadogContracts16.V2.OrgGroups.Update.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgGroups.Update.route) }
            Self.record("DatadogContracts16.V2.OrgGroups.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.OrgGroups.Delete.route) }
            Self.record("DatadogContracts16.V2.Permissions.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Permissions.List.route) }
            Self.record("DatadogContracts16.V2.PersonalAccessTokens.List.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.PersonalAccessTokens.List.route) }
            Self.record("DatadogContracts16.V2.PersonalAccessTokens.Create.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.PersonalAccessTokens.Create.route) }
            Self.record("DatadogContracts16.V2.PersonalAccessTokens.Get.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.PersonalAccessTokens.Get.route) }
            Self.record("DatadogContracts16.V2.PersonalAccessTokens.Update.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.PersonalAccessTokens.Update.route) }
            Self.record("DatadogContracts16.V2.PersonalAccessTokens.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.PersonalAccessTokens.Delete.route) }
            Self.record("DatadogContracts16.V2.Policies.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Policies.List.route) }
            Self.record("DatadogContracts16.V2.Policies.Create.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Policies.Create.route) }
            Self.record("DatadogContracts16.V2.Policies.Get.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Policies.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts16.V2.Policies.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Policies.Delete.route) }
            Self.record("DatadogContracts16.V2.PostureManagement.Findings.List.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.PostureManagement.Findings.List.route) }
            Self.record("DatadogContracts16.V2.PostureManagement.Findings.Get.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.PostureManagement.Findings.Get.route) }
            Self.record("DatadogContracts16.V2.Powerpacks.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Powerpacks.List.route) }
            Self.record("DatadogContracts16.V2.Powerpacks.Create.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Powerpacks.Create.route) }
            Self.record("DatadogContracts16.V2.Powerpacks.Get.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Powerpacks.Get.route) }
            Self.record("DatadogContracts16.V2.Powerpacks.Update.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Powerpacks.Update.route) }
            Self.record("DatadogContracts16.V2.Powerpacks.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Powerpacks.Delete.route) }
            Self.record("DatadogContracts16.V2.Processes.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Processes.List.route) }
            Self.record("DatadogContracts16.V2.Prodlytics.Create.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Prodlytics.Create.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Accounts.FacetInfo.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Accounts.FacetInfo.Create.route)
            }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Accounts.Query.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Accounts.Query.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Analytics.List.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Analytics.List.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Analytics.Scalar.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Analytics.Scalar.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Analytics.Timeseries.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Analytics.Timeseries.Run.route)
            }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Journey.Funnel.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Journey.Funnel.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Journey.List.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Journey.List.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Journey.Scalar.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Journey.Scalar.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Retention.Grid.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Retention.Grid.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Retention.List.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Retention.List.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Retention.Scalar.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Retention.Scalar.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Retention.Timeseries.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Retention.Timeseries.Run.route)
            }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Sankey.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Sankey.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Users.EventFilteredQuery.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Users.EventFilteredQuery.Run.route)
            }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Users.FacetInfo.Create.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Users.FacetInfo.Create.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Users.Query.Run.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Users.Query.Run.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Users.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Users.Delete.route) }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Create.route)
            }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Update.route)
            }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Delete.route)
            }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Mapping.Connections.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Mapping.Connections.List.route)
            }
            Self.record("DatadogContracts16.V2.ProductAnalytics.Mapping.Get.route", expected: 4) { Benchmark.consume(DatadogContracts16.V2.ProductAnalytics.Mapping.Get.route) }
            Self.record("DatadogContracts16.V2.ProductCatalog.Skus.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.ProductCatalog.Skus.List.route) }
            Self.record("DatadogContracts16.V2.ProviderModels.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.ProviderModels.List.route) }
            Self.record("DatadogContracts16.V2.Providers.Deletion.Get.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.Deletion.Get.route) }
            Self.record("DatadogContracts16.V2.Providers.Deletion.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.Deletion.Delete.route) }
            Self.record("DatadogContracts16.V2.Providers.ModelValue.Update.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.ModelValue.Update.route) }
            Self.record("DatadogContracts16.V2.Providers.ModelValue.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.ModelValue.Delete.route) }
            Self.record("DatadogContracts16.V2.Providers.ModelPricing.Get.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.ModelPricing.Get.route) }
            Self.record("DatadogContracts16.V2.Providers.ModelPricing.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.ModelPricing.Replace.route) }
            Self.record("DatadogContracts16.V2.Providers.ModelPricing.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.ModelPricing.Delete.route) }
            Self.record("DatadogContracts16.V2.Providers.Models.Bulk.Create.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.Models.Bulk.Create.route) }
            Self.record("DatadogContracts16.V2.Providers.Models.Pricing.Get.route", expected: 4) { Benchmark.consume(DatadogContracts16.V2.Providers.Models.Pricing.Get.route) }
            Self.record("DatadogContracts16.V2.Providers.Models.Pricing.Replace.route", expected: 4) { Benchmark.consume(DatadogContracts16.V2.Providers.Models.Pricing.Replace.route) }
            Self.record("DatadogContracts16.V2.Providers.Models.Pricing.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts16.V2.Providers.Models.Pricing.Delete.route) }
            Self.record("DatadogContracts16.V2.Providers.Models.List.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.Models.List.route) }
            Self.record("DatadogContracts16.V2.Providers.Models.Create.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.Models.Create.route) }
            Self.record("DatadogContracts16.V2.Providers.Models.Update.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.Models.Update.route) }
            Self.record("DatadogContracts16.V2.Providers.Models.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts16.V2.Providers.Models.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts16.V2.Providers.List.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Providers.List.route) }
            Self.record("DatadogContracts16.V2.Providers.Create.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Providers.Create.route) }
            Self.record("DatadogContracts16.V2.Providers.Get.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Providers.Get.route) }
            Self.record("DatadogContracts16.V2.Providers.Update.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Providers.Update.route) }
            Self.record("DatadogContracts16.V2.Providers.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts16.V2.Providers.Delete.route) }
        }
    }
#endif

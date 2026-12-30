#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks.Create.route)
            }
            Self.record("DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks.Get.route)
            }
            Self.record("DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks.Replace.route)
            }
            Self.record("DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks.Delete.route)
            }
            Self.record("DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Get.route)
            }
            Self.record("DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Replace.route)
            }
            Self.record("DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs.Update.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs.Update.route) }
            Self.record("DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs.Delete.route) }
            Self.record("DatadogContracts6.V2.CodeCoverage.Branch.Summary.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.CodeCoverage.Branch.Summary.Create.route) }
            Self.record("DatadogContracts6.V2.CodeCoverage.Commit.Summary.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.CodeCoverage.Commit.Summary.Create.route) }
            Self.record("DatadogContracts6.V2.CodeCoverage.Files.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.CodeCoverage.Files.Create.route) }
            Self.record("DatadogContracts6.V2.CodeCoverage.Pr.Summary.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.CodeCoverage.Pr.Summary.Create.route) }
            Self.record("DatadogContracts6.V2.ComplianceFindings.RuleBasedView.Get.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.ComplianceFindings.RuleBasedView.Get.route) }
            Self.record("DatadogContracts6.V2.ContainerImages.List.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.ContainerImages.List.route) }
            Self.record("DatadogContracts6.V2.Containers.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Containers.List.route) }
            Self.record("DatadogContracts6.V2.Cost.AccountFilters.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AccountFilters.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.AccountFilters.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AccountFilters.Update.route) }
            Self.record("DatadogContracts6.V2.Cost.Anomalies.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Anomalies.List.route) }
            Self.record("DatadogContracts6.V2.Cost.Anomalies.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Anomalies.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.ArbitraryRule.Reorder.Run.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.ArbitraryRule.Reorder.Run.route) }
            Self.record("DatadogContracts6.V2.Cost.ArbitraryRule.Status.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.ArbitraryRule.Status.List.route) }
            Self.record("DatadogContracts6.V2.Cost.ArbitraryRule.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.ArbitraryRule.List.route) }
            Self.record("DatadogContracts6.V2.Cost.ArbitraryRule.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.ArbitraryRule.Create.route) }
            Self.record("DatadogContracts6.V2.Cost.ArbitraryRule.Get.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Cost.ArbitraryRule.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.ArbitraryRule.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.ArbitraryRule.Update.route) }
            Self.record("DatadogContracts6.V2.Cost.ArbitraryRule.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.ArbitraryRule.Delete.route) }
            Self.record("DatadogContracts6.V2.Cost.AwsCurConfig.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AwsCurConfig.List.route) }
            Self.record("DatadogContracts6.V2.Cost.AwsCurConfig.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AwsCurConfig.Create.route) }
            Self.record("DatadogContracts6.V2.Cost.AwsCurConfig.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AwsCurConfig.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.AwsCurConfig.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AwsCurConfig.Update.route) }
            Self.record("DatadogContracts6.V2.Cost.AwsCurConfig.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AwsCurConfig.Delete.route) }
            Self.record("DatadogContracts6.V2.Cost.AzureUcConfig.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AzureUcConfig.List.route) }
            Self.record("DatadogContracts6.V2.Cost.AzureUcConfig.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AzureUcConfig.Create.route) }
            Self.record("DatadogContracts6.V2.Cost.AzureUcConfig.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AzureUcConfig.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.AzureUcConfig.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AzureUcConfig.Update.route) }
            Self.record("DatadogContracts6.V2.Cost.AzureUcConfig.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.AzureUcConfig.Delete.route) }
            Self.record("DatadogContracts6.V2.Cost.Budget.Csv.Validate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Budget.Csv.Validate.Run.route) }
            Self.record("DatadogContracts6.V2.Cost.Budget.CustomForecast.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Budget.CustomForecast.Replace.route) }
            Self.record("DatadogContracts6.V2.Cost.Budget.CustomForecast.Get.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Cost.Budget.CustomForecast.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.Budget.CustomForecast.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Cost.Budget.CustomForecast.Delete.route) }
            Self.record("DatadogContracts6.V2.Cost.Budget.Validate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Budget.Validate.Run.route) }
            Self.record("DatadogContracts6.V2.Cost.Budget.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Budget.Update.route) }
            Self.record("DatadogContracts6.V2.Cost.Budget.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Budget.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.Budget.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Budget.Delete.route) }
            Self.record("DatadogContracts6.V2.Cost.Budgets.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Budgets.List.route) }
            Self.record("DatadogContracts6.V2.Cost.CloudAccounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.CloudAccounts.List.route) }
            Self.record("DatadogContracts6.V2.Cost.Commitments.CommitmentList.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Commitments.CommitmentList.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.Commitments.Coverage.Scalar.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Commitments.Coverage.Scalar.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.Commitments.Coverage.Timeseries.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Commitments.Coverage.Timeseries.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts6.V2.Cost.Commitments.Savings.Scalar.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Commitments.Savings.Scalar.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.Commitments.Savings.Timeseries.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Commitments.Savings.Timeseries.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.Commitments.Utilization.Scalar.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Commitments.Utilization.Scalar.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.Commitments.Utilization.Timeseries.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Cost.Commitments.Utilization.Timeseries.Get.route)
            }
            Self.record("DatadogContracts6.V2.Cost.CustomCosts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.CustomCosts.List.route) }
            Self.record("DatadogContracts6.V2.Cost.CustomCosts.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.CustomCosts.Replace.route) }
            Self.record("DatadogContracts6.V2.Cost.CustomCosts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.CustomCosts.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.CustomCosts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.CustomCosts.Update.route) }
            Self.record("DatadogContracts6.V2.Cost.CustomCosts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.CustomCosts.Delete.route) }
            Self.record("DatadogContracts6.V2.Cost.GcpUcConfig.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.GcpUcConfig.List.route) }
            Self.record("DatadogContracts6.V2.Cost.GcpUcConfig.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.GcpUcConfig.Create.route) }
            Self.record("DatadogContracts6.V2.Cost.GcpUcConfig.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.GcpUcConfig.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.GcpUcConfig.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.GcpUcConfig.Update.route) }
            Self.record("DatadogContracts6.V2.Cost.GcpUcConfig.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.GcpUcConfig.Delete.route) }
            Self.record("DatadogContracts6.V2.Cost.OciConfig.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.OciConfig.List.route) }
            Self.record("DatadogContracts6.V2.Cost.Recommendations.Aggregate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Recommendations.Aggregate.Run.route) }
            Self.record("DatadogContracts6.V2.Cost.Recommendations.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Recommendations.Create.route) }
            Self.record("DatadogContracts6.V2.Cost.TagDescriptions.Generate.Get.route", expected: 4) { Benchmark.consume(DatadogContracts6.V2.Cost.TagDescriptions.Generate.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.TagDescriptions.List.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Cost.TagDescriptions.List.route) }
            Self.record("DatadogContracts6.V2.Cost.TagDescriptions.Get.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Cost.TagDescriptions.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.TagDescriptions.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Cost.TagDescriptions.Replace.route) }
            Self.record("DatadogContracts6.V2.Cost.TagDescriptions.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Cost.TagDescriptions.Delete.route) }
            Self.record("DatadogContracts6.V2.Cost.TagKeys.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.TagKeys.List.route) }
            Self.record("DatadogContracts6.V2.Cost.TagKeys.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.TagKeys.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.TagMetadata.Currency.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.TagMetadata.Currency.List.route) }
            Self.record("DatadogContracts6.V2.Cost.TagMetadata.Metrics.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.TagMetadata.Metrics.List.route) }
            Self.record("DatadogContracts6.V2.Cost.TagMetadata.Months.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.TagMetadata.Months.List.route) }
            Self.record("DatadogContracts6.V2.Cost.TagMetadata.Orchestrators.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.TagMetadata.Orchestrators.List.route) }
            Self.record("DatadogContracts6.V2.Cost.TagMetadata.TagSources.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.TagMetadata.TagSources.List.route) }
            Self.record("DatadogContracts6.V2.Cost.TagMetadata.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.TagMetadata.List.route) }
            Self.record("DatadogContracts6.V2.Cost.Tags.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.Tags.List.route) }
            Self.record("DatadogContracts6.V2.Cost.UnitCosts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.UnitCosts.List.route) }
            Self.record("DatadogContracts6.V2.Cost.UnitCosts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.UnitCosts.Create.route) }
            Self.record("DatadogContracts6.V2.Cost.UnitCosts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.UnitCosts.Get.route) }
            Self.record("DatadogContracts6.V2.Cost.UnitCosts.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.UnitCosts.Replace.route) }
            Self.record("DatadogContracts6.V2.Cost.UnitCosts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Cost.UnitCosts.Delete.route) }
            Self.record("DatadogContracts6.V2.CostByTag.ActiveBillingDimensions.Get.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.CostByTag.ActiveBillingDimensions.Get.route) }
            Self.record("DatadogContracts6.V2.CostByTag.MonthlyCostAttribution.List.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.CostByTag.MonthlyCostAttribution.List.route) }
            Self.record("DatadogContracts6.V2.Csm.Onboarding.Agents.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Csm.Onboarding.Agents.List.route) }
            Self.record("DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.CloudAccounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.CloudAccounts.Get.route)
            }
            Self.record("DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.HostsAndContainers.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.HostsAndContainers.Get.route)
            }
            Self.record("DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.Serverless.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.Serverless.Get.route)
            }
            Self.record("DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents.List.route) }
            Self.record("DatadogContracts6.V2.Csm.Ownership.Settings.Untagged.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Csm.Ownership.Settings.Untagged.Get.route) }
            Self.record("DatadogContracts6.V2.Csm.Ownership.Settings.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Csm.Ownership.Settings.Get.route) }
            Self.record("DatadogContracts6.V2.Csm.Ownership.Settings.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Csm.Ownership.Settings.Create.route) }
            Self.record("DatadogContracts6.V2.Csm.Settings.AgentlessHosts.FacetInfo.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Csm.Settings.AgentlessHosts.FacetInfo.Get.route)
            }
            Self.record("DatadogContracts6.V2.Csm.Settings.AgentlessHosts.Facets.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Csm.Settings.AgentlessHosts.Facets.List.route) }
            Self.record("DatadogContracts6.V2.Csm.Settings.AgentlessHosts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Csm.Settings.AgentlessHosts.List.route) }
            Self.record("DatadogContracts6.V2.Csm.Settings.Hosts.FacetInfo.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Csm.Settings.Hosts.FacetInfo.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts6.V2.Csm.Settings.Hosts.Facets.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Csm.Settings.Hosts.Facets.List.route) }
            Self.record("DatadogContracts6.V2.Csm.Settings.Hosts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Csm.Settings.Hosts.List.route) }
        }
    }
#endif

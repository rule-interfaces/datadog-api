public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cost: Cost.Interface, Sendable {
        public protocol Interface {
            var accountFilters: DatadogContracts6.V2.Cost.AccountFilters { get }
            var anomalies: DatadogContracts6.V2.Cost.Anomalies { get }
            var arbitraryRule: DatadogContracts6.V2.Cost.ArbitraryRule { get }
            var awsCurConfig: DatadogContracts6.V2.Cost.AwsCurConfig { get }
            var azureUcConfig: DatadogContracts6.V2.Cost.AzureUcConfig { get }
            var budget: DatadogContracts6.V2.Cost.Budget { get }
            var budgets: DatadogContracts6.V2.Cost.Budgets { get }
            var cloudAccounts: DatadogContracts6.V2.Cost.CloudAccounts { get }
            var commitments: DatadogContracts6.V2.Cost.Commitments { get }
            var customCosts: DatadogContracts6.V2.Cost.CustomCosts { get }
            var gcpUcConfig: DatadogContracts6.V2.Cost.GcpUcConfig { get }
            var ociConfig: DatadogContracts6.V2.Cost.OciConfig { get }
            var recommendations: DatadogContracts6.V2.Cost.Recommendations { get }
            var tagDescriptions: DatadogContracts6.V2.Cost.TagDescriptions { get }
            var tagKeys: DatadogContracts6.V2.Cost.TagKeys { get }
            var tagMetadata: DatadogContracts6.V2.Cost.TagMetadata { get }
            var tags: DatadogContracts6.V2.Cost.Tags { get }
            var unitCosts: DatadogContracts6.V2.Cost.UnitCosts { get }
        }
    }
}

extension DatadogContracts6.V2.Cost: HTTP.Interface {}

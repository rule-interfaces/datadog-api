public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cost: Cost.Interface, Sendable {
        public protocol Interface {
            var accountFilters: DatadogContracts2.V2.Cost.AccountFilters { get }
            var anomalies: DatadogContracts2.V2.Cost.Anomalies { get }
            var arbitraryRule: DatadogContracts2.V2.Cost.ArbitraryRule { get }
            var awsCurConfig: DatadogContracts2.V2.Cost.AwsCurConfig { get }
            var azureUcConfig: DatadogContracts2.V2.Cost.AzureUcConfig { get }
            var budget: DatadogContracts2.V2.Cost.Budget { get }
            var budgets: DatadogContracts2.V2.Cost.Budgets { get }
            var cloudAccounts: DatadogContracts2.V2.Cost.CloudAccounts { get }
            var commitments: DatadogContracts2.V2.Cost.Commitments { get }
            var customCosts: DatadogContracts2.V2.Cost.CustomCosts { get }
            var gcpUcConfig: DatadogContracts2.V2.Cost.GcpUcConfig { get }
            var ociConfig: DatadogContracts2.V2.Cost.OciConfig { get }
            var recommendations: DatadogContracts2.V2.Cost.Recommendations { get }
            var tagDescriptions: DatadogContracts2.V2.Cost.TagDescriptions { get }
            var tagKeys: DatadogContracts2.V2.Cost.TagKeys { get }
            var tagMetadata: DatadogContracts2.V2.Cost.TagMetadata { get }
            var tags: DatadogContracts2.V2.Cost.Tags { get }
            var unitCosts: DatadogContracts2.V2.Cost.UnitCosts { get }
        }
    }
}

extension DatadogContracts2.V2.Cost: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductAnalytics: ProductAnalytics.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts9.V2.ProductAnalytics.Accounts { get }
            var analytics: DatadogContracts9.V2.ProductAnalytics.Analytics { get }
            var journey: DatadogContracts9.V2.ProductAnalytics.Journey { get }
            var retention: DatadogContracts9.V2.ProductAnalytics.Retention { get }
            var sankey: DatadogContracts9.V2.ProductAnalytics.Sankey { get }
            var users: DatadogContracts9.V2.ProductAnalytics.Users { get }
            var mapping: DatadogContracts9.V2.ProductAnalytics.Mapping { get }
        }
    }
}

extension DatadogContracts9.V2.ProductAnalytics: HTTP.Interface {}

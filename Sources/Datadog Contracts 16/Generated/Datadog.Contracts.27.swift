public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts16.V2.ProductAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var facetInfo: DatadogContracts16.V2.ProductAnalytics.Accounts.FacetInfo { get }
            var query: DatadogContracts16.V2.ProductAnalytics.Accounts.Query { get }
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Accounts: HTTP.Interface {}

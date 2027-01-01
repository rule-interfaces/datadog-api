public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebIntegrations: WebIntegrations.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts13.V2.WebIntegrations.Accounts { get }
        }
    }
}

extension DatadogContracts13.V2.WebIntegrations: HTTP.Interface {}

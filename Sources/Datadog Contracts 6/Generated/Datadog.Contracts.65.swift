public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Okta: Okta.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts6.V2.Integrations.Okta.Accounts { get }
        }
    }
}

extension DatadogContracts6.V2.Integrations.Okta: HTTP.Interface {}

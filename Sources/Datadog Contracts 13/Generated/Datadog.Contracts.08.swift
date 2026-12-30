public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fastly: Fastly.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts13.V2.Integrations.Fastly.Accounts { get }
        }
    }
}

extension DatadogContracts13.V2.Integrations.Fastly: HTTP.Interface {}

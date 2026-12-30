public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConfluentCloud: ConfluentCloud.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts { get }
        }
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud: HTTP.Interface {}

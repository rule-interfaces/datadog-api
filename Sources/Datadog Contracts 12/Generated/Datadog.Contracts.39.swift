public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Opsgenie: Opsgenie.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts12.V2.Integration.Opsgenie.Accounts { get }
            var services: DatadogContracts12.V2.Integration.Opsgenie.Services { get }
        }
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie: HTTP.Interface {}

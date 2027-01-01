public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.AgentlessScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var aws: DatadogContracts1.V2.AgentlessScanning.Accounts.Aws { get }
            var azure: DatadogContracts1.V2.AgentlessScanning.Accounts.Azure { get }
            var gcp: DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp { get }
        }
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Accounts: HTTP.Interface {}

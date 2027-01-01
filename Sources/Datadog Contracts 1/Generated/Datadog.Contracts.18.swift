public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentlessScanning: AgentlessScanning.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts1.V2.AgentlessScanning.Accounts { get }
            var ondemand: DatadogContracts1.V2.AgentlessScanning.Ondemand { get }
        }
    }
}

extension DatadogContracts1.V2.AgentlessScanning: HTTP.Interface {}

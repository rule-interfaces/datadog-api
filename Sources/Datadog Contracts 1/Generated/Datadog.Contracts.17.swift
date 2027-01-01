public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.AgentlessScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ondemand: Ondemand.Interface, Sendable {
        public protocol Interface {
            var aws: DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws { get }
        }
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Ondemand: HTTP.Interface {}

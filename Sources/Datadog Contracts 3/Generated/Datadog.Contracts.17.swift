public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2.AgentlessScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ondemand: Ondemand.Interface, Sendable {
        public protocol Interface {
            var aws: DatadogContracts3.V2.AgentlessScanning.Ondemand.Aws { get }
        }
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Ondemand: HTTP.Interface {}

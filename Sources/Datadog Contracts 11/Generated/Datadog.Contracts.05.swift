public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudWorkloadSecurity: CloudWorkloadSecurity.Interface, Sendable {
        public protocol Interface {
            var agentEvents: DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity: HTTP.Interface {}

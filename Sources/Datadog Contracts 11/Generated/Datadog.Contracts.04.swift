public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentEvents: AgentEvents.Interface, Sendable {
        public protocol Interface {
            var search: DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents: HTTP.Interface {}

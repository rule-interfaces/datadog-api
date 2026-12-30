public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Csm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var agentlessHosts: DatadogContracts6.V2.Csm.Settings.AgentlessHosts { get }
            var hosts: DatadogContracts6.V2.Csm.Settings.Hosts { get }
        }
    }
}

extension DatadogContracts6.V2.Csm.Settings: HTTP.Interface {}

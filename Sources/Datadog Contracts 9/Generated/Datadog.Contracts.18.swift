public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fleet: Fleet.Interface, Sendable {
        public protocol Interface {
            var accessScopes: DatadogContracts9.V2.Fleet.AccessScopes { get }
            var agentVersions: DatadogContracts9.V2.Fleet.AgentVersions { get }
            var agents: DatadogContracts9.V2.Fleet.Agents { get }
            var configPolicies: DatadogContracts9.V2.Fleet.ConfigPolicies { get }
            var deployments: DatadogContracts9.V2.Fleet.Deployments { get }
            var schedules: DatadogContracts9.V2.Fleet.Schedules { get }
        }
    }
}

extension DatadogContracts9.V2.Fleet: HTTP.Interface {}

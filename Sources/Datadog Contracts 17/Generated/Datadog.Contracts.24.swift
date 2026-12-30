public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts17.V2.RemoteConfig.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cws: Cws.Interface, Sendable {
        public protocol Interface {
            var agentRules: DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules { get }
            var policy: DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy { get }
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws: HTTP.Interface {}

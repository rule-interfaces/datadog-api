public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Network: Network.Interface, Sendable {
        public protocol Interface {
            var connections: DatadogContracts15.V2.Network.Connections { get }
            var dns: DatadogContracts15.V2.Network.Dns { get }
        }
    }
}

extension DatadogContracts15.V2.Network: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2.Network {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dns: Dns.Interface, Sendable {
        public protocol Interface {
            var aggregate: DatadogContracts8.V2.Network.Dns.Aggregate { get }
        }
    }
}

extension DatadogContracts8.V2.Network.Dns: HTTP.Interface {}

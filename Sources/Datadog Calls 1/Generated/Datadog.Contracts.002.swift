public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts.API.Unstable.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var tracers: DatadogContracts.API.Unstable.Fleet.Agents.Tracers { get }
        }
    }
}

extension DatadogContracts.API.Unstable.Fleet.Agents: HTTP.Interface {}

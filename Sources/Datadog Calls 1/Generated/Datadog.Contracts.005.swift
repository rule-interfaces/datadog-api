public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fleet: Fleet.Interface, Sendable {
        public protocol Interface {
            var agents: DatadogContracts.API.Unstable.Fleet.Agents { get }
            var schedules: DatadogContracts.API.Unstable.Fleet.Schedules { get }
            var tracers: DatadogContracts.API.Unstable.Fleet.Tracers { get }
        }
    }
}

extension DatadogContracts.API.Unstable.Fleet: HTTP.Interface {}

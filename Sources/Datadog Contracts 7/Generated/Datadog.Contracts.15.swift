public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.DataObservability.Monitors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var status: DatadogContracts7.V2.DataObservability.Monitors.Runs.Status { get }
        }
    }
}

extension DatadogContracts7.V2.DataObservability.Monitors.Runs: HTTP.Interface {}

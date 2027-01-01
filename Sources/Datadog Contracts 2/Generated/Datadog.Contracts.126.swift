public import Datadog_Types
public import Datadog_Types_14
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.DataObservability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Monitors: Monitors.Interface, Sendable {
        public protocol Interface {
            var runs: DatadogContracts2.V2.DataObservability.Monitors.Runs { get }
            func run(monitorId: Int64) async throws(Datadog.Failure) -> Datadog.RunDataObservabilityMonitorResponse
        }
    }
}

extension DatadogContracts2.V2.DataObservability.Monitors: HTTP.Interface {}

extension DatadogContracts2.V2.DataObservability.Monitors.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/data-observability/monitors"
        \.monitorId
        "run"
    }
}

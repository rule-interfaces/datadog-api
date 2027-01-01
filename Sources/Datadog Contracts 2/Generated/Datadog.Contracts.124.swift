public import Datadog_Types
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.DataObservability.Monitors.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(runId: String) async throws(Datadog.Failure) -> Datadog.GetDataObservabilityMonitorRunStatusResponse
        }
    }
}

extension DatadogContracts2.V2.DataObservability.Monitors.Runs.Status: HTTP.Interface {}

extension DatadogContracts2.V2.DataObservability.Monitors.Runs.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/data-observability/monitors/runs"
        \.runId
        "status"
    }
}

public import Datadog_Types
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension DatadogContracts14.V1.Monitor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Downtimes: Downtimes.Interface, Sendable {
        public protocol Interface {
            func list(monitorId: Int64) async throws(Datadog.Failure) -> [Datadog.Downtime]
        }
    }
}

extension DatadogContracts14.V1.Monitor.Downtimes: HTTP.Interface {}

extension DatadogContracts14.V1.Monitor.Downtimes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/monitor"
        \.monitorId
        "downtimes"
    }
}

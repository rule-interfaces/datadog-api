public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts15.V2.ModelLabApi.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pin: Pin.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(runId: Int64) async throws(Datadog.Failure)
            func delete(runId: Int64) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Pin: HTTP.Interface {}

extension DatadogContracts15.V2.ModelLabApi.Runs.Pin.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/model-lab-api/runs"
        \.runId
        "pin"
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Pin.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/model-lab-api/runs"
        \.runId
        "pin"
    }
}

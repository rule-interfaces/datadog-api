public import Datadog_Types
public import Datadog_Types_7
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts22.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CheckRun: CheckRun.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [Datadog.ServiceCheck]) async throws(Datadog.Failure) -> Datadog.V1IntakePayloadAccepted
        }
    }
}

extension DatadogContracts22.V1.CheckRun: HTTP.Interface {}

extension DatadogContracts22.V1.CheckRun.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/check_run"
        HTTP.Body.json([Datadog.ServiceCheck].self)
    }
}

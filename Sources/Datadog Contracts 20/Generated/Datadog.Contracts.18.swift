public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts20.V2.Synthetics.Downtimes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tests: Tests.Interface, Sendable {
        public protocol Interface {
            func replace(downtimeId: String, testId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimeResponse
            func delete(downtimeId: String, testId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimeResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Downtimes.Tests: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Downtimes.Tests.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/synthetics/downtimes"
        \.downtimeId
        "tests"
        \.testId
    }
}

extension DatadogContracts20.V2.Synthetics.Downtimes.Tests.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/synthetics/downtimes"
        \.downtimeId
        "tests"
        \.testId
    }
}

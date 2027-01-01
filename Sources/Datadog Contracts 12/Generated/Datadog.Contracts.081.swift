public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fast: Fast.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Datadog.Failure) -> Datadog.SyntheticsFastTestResult?
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Tests.Fast: HTTP.Interface {}

extension DatadogContracts12.V2.Synthetics.Tests.Fast.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/synthetics/tests/fast"
        \.id
    }
}

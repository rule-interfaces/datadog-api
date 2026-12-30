public import Datadog_Types
public import Datadog_Types_19
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts20.V2.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ParentSuites: ParentSuites.Interface, Sendable {
        public protocol Interface {
            func list(publicId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsTestParentSuitesResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.ParentSuites: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Tests.ParentSuites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/synthetics/tests/fast/{}", "api/v2/synthetics/tests/network/{}")
        "api/v2/synthetics/tests"
        \.publicId
        "parent-suites"
    }
}

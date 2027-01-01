public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Synthetics.ApiMultistep.Subtests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parents: Parents.Interface, Sendable {
        public protocol Interface {
            func list(publicId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsApiMultistepParentTestsResponse
        }
    }
}

extension DatadogContracts12.V2.Synthetics.ApiMultistep.Subtests.Parents: HTTP.Interface {}

extension DatadogContracts12.V2.Synthetics.ApiMultistep.Subtests.Parents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/synthetics/api-multistep/subtests"
        \.publicId
        "parents"
    }
}

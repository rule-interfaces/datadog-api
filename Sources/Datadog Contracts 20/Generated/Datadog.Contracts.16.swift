public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts20.V2.Synthetics.ApiMultistep {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subtests: Subtests.Interface, Sendable {
        public protocol Interface {
            var parents: DatadogContracts20.V2.Synthetics.ApiMultistep.Subtests.Parents { get }
            func get(publicId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsApiMultistepSubtestsResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.ApiMultistep.Subtests: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.ApiMultistep.Subtests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/synthetics/api-multistep/subtests"
        \.publicId
    }
}

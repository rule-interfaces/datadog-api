public import Datadog_Types
public import Datadog_Types_15
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateNewExternalId: GenerateNewExternalId.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Datadog.Failure) -> Datadog.AWSNewExternalIDResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.GenerateNewExternalId: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Aws.GenerateNewExternalId.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/aws/generate_new_external_id"
    }
}

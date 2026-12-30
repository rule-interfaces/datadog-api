public import Datadog_Types
public import Datadog_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts24.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Datadog.Failure) -> Datadog.AuthenticationValidationResponse
        }
    }
}

extension DatadogContracts24.V1.Validate: HTTP.Interface {}

extension DatadogContracts24.V1.Validate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/validate"
    }
}

public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValidateManagedPolicy: ValidateManagedPolicy.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts12.V2.Integration.Aws.ValidateManagedPolicy.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.AWSManagedPolicyValidationResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.ValidateManagedPolicy: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Aws.ValidateManagedPolicy.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/aws/validate_managed_policy"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Aws.ValidateManagedPolicy.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.Integration.Aws.ValidateManagedPolicy {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.Integration.Aws.ValidateManagedPolicy.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSManagedPolicyValidationRequestData

        public init(data: Datadog.AWSManagedPolicyValidationRequestData) {
            self.data = data
        }
    }
}

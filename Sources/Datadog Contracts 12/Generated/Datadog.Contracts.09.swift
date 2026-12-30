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
    public struct IamPermissions: IamPermissions.Interface, Sendable {
        public protocol Interface {
            var resourceCollection: DatadogContracts12.V2.Integration.Aws.IamPermissions.ResourceCollection { get }
            var standard: DatadogContracts12.V2.Integration.Aws.IamPermissions.Standard { get }
            func get() async throws(Datadog.Failure) -> Datadog.AWSIntegrationIamPermissionsResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.IamPermissions: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Aws.IamPermissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/aws/iam_permissions"
    }
}

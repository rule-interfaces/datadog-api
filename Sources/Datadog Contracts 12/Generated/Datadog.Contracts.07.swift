public import Datadog_Types
public import Datadog_Types_15
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Integration.Aws.IamPermissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourceCollection: ResourceCollection.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.AWSIntegrationIamPermissionsResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.IamPermissions.ResourceCollection: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Aws.IamPermissions.ResourceCollection.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/aws/iam_permissions/resource_collection"
    }
}

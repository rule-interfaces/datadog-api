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
    public struct AvailableNamespaces: AvailableNamespaces.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AWSNamespacesResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.AvailableNamespaces: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Aws.AvailableNamespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/aws/available_namespaces"
    }
}

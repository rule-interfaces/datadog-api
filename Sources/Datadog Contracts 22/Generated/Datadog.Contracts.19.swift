public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension DatadogContracts22.V1.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AvailableNamespaceRules: AvailableNamespaceRules.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> [String]
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.AvailableNamespaceRules: HTTP.Interface {}

extension DatadogContracts22.V1.Integration.Aws.AvailableNamespaceRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/aws/available_namespace_rules"
    }
}

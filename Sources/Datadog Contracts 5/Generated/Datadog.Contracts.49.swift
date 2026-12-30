public import Datadog_Types
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts5.V2.CloudIntegration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(integration: String) async throws(Datadog.Failure) -> Datadog.CloudIntegrationSchemaResponse
        }
    }
}

extension DatadogContracts5.V2.CloudIntegration.Schema: HTTP.Interface {}

extension DatadogContracts5.V2.CloudIntegration.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cloud-integration"
        \.integration
        "schema"
    }
}

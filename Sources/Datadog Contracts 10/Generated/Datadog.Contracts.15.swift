public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Idp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EntityIntegrations: EntityIntegrations.Interface, Sendable {
        public protocol Interface {
            func get(integrationId: String) async throws(Datadog.Failure) -> Datadog.EntityIntegrationConfigResponse
            func replace(integrationId: String, _ request: DatadogContracts10.V2.Idp.EntityIntegrations.Request.Replace) async throws(Datadog.Failure) -> Datadog.EntityIntegrationConfigResponse
            func delete(integrationId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Idp.EntityIntegrations: HTTP.Interface {}

extension DatadogContracts10.V2.Idp.EntityIntegrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/idp/entity_integrations"
        \.integrationId
    }
}

extension DatadogContracts10.V2.Idp.EntityIntegrations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/idp/entity_integrations"
        \.integrationId
        HTTP.Body.json(DatadogContracts10.V2.Idp.EntityIntegrations.Request.Replace.self)
    }
}

extension DatadogContracts10.V2.Idp.EntityIntegrations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/idp/entity_integrations"
        \.integrationId
    }
}

extension DatadogContracts10.V2.Idp.EntityIntegrations {
    public enum Request {}
}

extension DatadogContracts10.V2.Idp.EntityIntegrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EntityIntegrationConfigRequestData

        public init(data: Datadog.EntityIntegrationConfigRequestData) {
            self.data = data
        }
    }
}

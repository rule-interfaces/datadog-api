public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Incidents.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            func list(incidentId: String) async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataListResponse
            func create(
                incidentId: String,
                _ request: DatadogContracts10.V2.Incidents.Relationships.Integrations.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataResponse
            func get(incidentId: String, integrationMetadataId: String) async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataResponse
            func update(
                incidentId: String,
                integrationMetadataId: String,
                _ request: DatadogContracts10.V2.Incidents.Relationships.Integrations.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataResponse
            func delete(incidentId: String, integrationMetadataId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Integrations: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Relationships.Integrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents"
        \.incidentId
        "relationships/integrations"
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Integrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "relationships/integrations"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Relationships.Integrations.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Integrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents"
        \.incidentId
        "relationships/integrations"
        \.integrationMetadataId
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Integrations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents"
        \.incidentId
        "relationships/integrations"
        \.integrationMetadataId
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Relationships.Integrations.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Integrations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents"
        \.incidentId
        "relationships/integrations"
        \.integrationMetadataId
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Integrations {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Relationships.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentIntegrationMetadataCreateData

        public init(data: Datadog.IncidentIntegrationMetadataCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentIntegrationMetadataPatchData

        public init(data: Datadog.IncidentIntegrationMetadataPatchData) {
            self.data = data
        }
    }
}

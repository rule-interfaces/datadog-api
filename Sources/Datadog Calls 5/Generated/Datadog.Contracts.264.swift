public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Incident.Relationships {
    public struct Integrations: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident.Relationships {
    public var integrations: Datadog.Path.V2.Incident.Relationships.Integrations { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.Relationships.Integrations {
    public func list() async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataListResponse {
        try await self.contract.v2.incidents.relationships.integrations.list(incidentId: self.incidentId)
    }

    public func create(data: Datadog.IncidentIntegrationMetadataCreateData) async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataResponse {
        try await self.contract.v2.incidents.relationships.integrations.create(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.Relationships.Integrations.Request.Create(data: data))
    }
}

public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Incident.Relationships {
    public struct IntegrationMetadata: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
        package let integrationMetadataId: String
    }
}

extension Datadog.Path.V2.Incident.Relationships {
    public func integrationMetadata(_ integrationMetadataId: String) -> Datadog.Path.V2.Incident.Relationships.IntegrationMetadata {
        .init(contract: contract, incidentId: incidentId, integrationMetadataId: integrationMetadataId)
    }
}

extension Datadog.Path.V2.Incident.Relationships.IntegrationMetadata {
    public func get() async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataResponse {
        try await self.contract.v2.incidents.relationships.integrations.get(incidentId: self.incidentId, integrationMetadataId: self.integrationMetadataId)
    }

    public func update(data: Datadog.IncidentIntegrationMetadataPatchData) async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataResponse {
        try await self.contract.v2.incidents.relationships.integrations.update(
            incidentId: self.incidentId,
            integrationMetadataId: self.integrationMetadataId,
            DatadogContracts10.V2.Incidents.Relationships.Integrations.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) {
        try await self.contract.v2.incidents.relationships.integrations.delete(incidentId: self.incidentId, integrationMetadataId: self.integrationMetadataId)
    }
}

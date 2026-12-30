public import Datadog_Calls_1
public import Datadog_Contracts_10
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct Incident: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2 {
    public func incident(_ incidentId: String) -> Datadog.Path.V2.Incident { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident {
    public func get(include: Datadog.Joined<DatadogContracts10.V2.Incidents.Request.GetQuery.Include>? = nil) async throws(Datadog.Failure) -> Datadog.IncidentResponse {
        try await self.contract.v2.incidents.get(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.Request.GetQuery(include: include))
    }

    public func update(
        data: Datadog.IncidentUpdateData,
        include: Datadog.Joined<DatadogContracts10.V2.Incidents.Request.UpdateQuery.Include>? = nil
    ) async throws(Datadog.Failure) -> Datadog.IncidentResponse {
        try await self.contract.v2.incidents.update(
            incidentId: self.incidentId,
            DatadogContracts10.V2.Incidents.Request.UpdateQuery(include: include),
            DatadogContracts10.V2.Incidents.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.delete(incidentId: self.incidentId) }

    public func page(data: Datadog.IncidentCreateOnCallPageDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentPageUUIDResponse {
        try await self.contract.v2.incidents.page(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.Request.Page(data: data))
    }

    public func servicenowRecords(data: Datadog.IncidentServiceNowRecordDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataResponse {
        try await self.contract.v2.incidents.servicenowRecords(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.Request.ServicenowRecords(data: data))
    }
}

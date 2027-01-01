public import Datadog_Calls_1
public import Datadog_Contracts_5
public import Datadog_Types_11
public import Datadog_Types_23

extension Datadog.Path.V2.Incident {
    public struct Impacts: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident {
    public var impacts: Datadog.Path.V2.Incident.Impacts { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.Impacts {
    public func list(include: Datadog.Joined<DatadogContracts5.V2.Incidents.Impacts.Request.ListQuery.Include>? = nil) async throws(Datadog.Failure) -> Datadog.IncidentImpactsResponse {
        try await self.contract.v2.incidents.impacts.list(incidentId: self.incidentId, DatadogContracts5.V2.Incidents.Impacts.Request.ListQuery(include: include))
    }

    public func create(
        data: Datadog.IncidentImpactCreateData,
        include: Datadog.Joined<DatadogContracts5.V2.Incidents.Impacts.Request.CreateQuery.Include>? = nil
    ) async throws(Datadog.Failure) -> Datadog.IncidentImpactResponse {
        try await self.contract.v2.incidents.impacts.create(
            incidentId: self.incidentId,
            DatadogContracts5.V2.Incidents.Impacts.Request.CreateQuery(include: include),
            DatadogContracts5.V2.Incidents.Impacts.Request.Create(data: data)
        )
    }
}

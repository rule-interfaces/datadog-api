public import Datadog_Calls_1
public import Datadog_Contracts_10
public import Datadog_Types_12
public import Datadog_Types_23

extension Datadog.Path.V2.Incident {
    public struct Impact: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
        package let impactId: String
    }
}

extension Datadog.Path.V2.Incident {
    public func impact(_ impactId: String) -> Datadog.Path.V2.Incident.Impact { .init(contract: contract, incidentId: incidentId, impactId: impactId) }
}

extension Datadog.Path.V2.Incident.Impact {
    public func update(
        data: Datadog.IncidentImpactPatchData,
        include: Datadog.Joined<DatadogContracts10.V2.Incidents.Impacts.Request.UpdateQuery.Include>? = nil
    ) async throws(Datadog.Failure) -> Datadog.IncidentImpactResponse {
        try await self.contract.v2.incidents.impacts.update(
            incidentId: self.incidentId,
            impactId: self.impactId,
            DatadogContracts10.V2.Incidents.Impacts.Request.UpdateQuery(include: include),
            DatadogContracts10.V2.Incidents.Impacts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.impacts.delete(incidentId: self.incidentId, impactId: self.impactId) }
}

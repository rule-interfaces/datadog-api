public import Datadog_Calls_1
public import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Incident {
    public struct Responders: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident {
    public var responders: Datadog.Path.V2.Incident.Responders { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.Responders {
    public func list(
        include: Datadog.Joined<DatadogContracts10.V2.Incidents.Responders.Request.ListQuery.Include>? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.IncidentRespondersResponse {
        try await self.contract.v2.incidents.responders.list(
            incidentId: self.incidentId,
            DatadogContracts10.V2.Incidents.Responders.Request.ListQuery(include: include, pageLimit: pageLimit, pageOffset: pageOffset)
        )
    }

    public func create(data: Datadog.IncidentResponderDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentResponderResponse {
        try await self.contract.v2.incidents.responders.create(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.Responders.Request.Create(data: data))
    }
}

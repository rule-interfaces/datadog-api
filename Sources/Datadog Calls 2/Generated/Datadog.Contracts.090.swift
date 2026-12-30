public import Datadog_Calls_1
public import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct Incidents: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var incidents: Datadog.Path.V2.Incidents { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents {
    public func list(
        include: Datadog.Joined<DatadogContracts10.V2.Incidents.Request.ListQuery.Include>? = nil,
        pageSize: Int64? = nil,
        pageOffset: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.IncidentsResponse {
        try await self.contract.v2.incidents.list(DatadogContracts10.V2.Incidents.Request.ListQuery(include: include, pageSize: pageSize, pageOffset: pageOffset))
    }

    public func create(data: Datadog.IncidentCreateData) async throws(Datadog.Failure) -> Datadog.IncidentResponse {
        try await self.contract.v2.incidents.create(DatadogContracts10.V2.Incidents.Request.Create(data: data))
    }
}

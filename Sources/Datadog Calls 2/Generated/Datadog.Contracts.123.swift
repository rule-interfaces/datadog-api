public import Datadog_Calls_1
public import Datadog_Contracts_10

extension Datadog.Path.V2.Incidents {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents {
    public var search: Datadog.Path.V2.Incidents.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Search {
    public func callAsFunction(
        query: String,
        include: DatadogContracts10.V2.Incidents.Search.RequestValues.CallAsFunctionQuery.Include? = nil,
        sort: String? = nil,
        pageSize: Int64? = nil,
        pageOffset: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.IncidentSearchResponse {
        try await self.contract.v2.incidents.search(
            DatadogContracts10.V2.Incidents.Search.RequestValues.CallAsFunctionQuery(query: query, include: include, sort: sort, pageSize: pageSize, pageOffset: pageOffset)
        )
    }
}

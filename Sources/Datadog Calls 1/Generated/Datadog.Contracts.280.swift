import Datadog_Contracts_7
public import Datadog_Types

extension Datadog.Path.V2.Dem.Journeys {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dem.Journeys {
    public var search: Datadog.Path.V2.Dem.Journeys.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Dem.Journeys.Search {
    public func callAsFunction(
        query: String? = nil,
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        creator: String? = nil,
        team: String? = nil,
        appId: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.DemJourneysListResponse {
        try await self.contract.v2.dem.journeys.search(
            DatadogContracts7.V2.Dem.Journeys.Search.RequestValues.CallAsFunctionQuery(query: query, pageOffset: pageOffset, pageLimit: pageLimit, creator: creator, team: team, appId: appId)
        )
    }
}

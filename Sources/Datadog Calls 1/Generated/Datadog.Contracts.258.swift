public import Datadog_Contracts_3

extension Datadog.Path.V2.Dem.Journeys.Inferred {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dem.Journeys.Inferred {
    public var search: Datadog.Path.V2.Dem.Journeys.Inferred.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Dem.Journeys.Inferred.Search {
    public func callAsFunction(
        status: DatadogContracts3.V2.Dem.Journeys.Inferred.Search.RequestValues.CallAsFunctionQuery.Status? = nil,
        q: String? = nil,
        appId: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.DemSearchInferredJourneysResponse {
        try await self.contract.v2.dem.journeys.inferred.search(DatadogContracts3.V2.Dem.Journeys.Inferred.Search.RequestValues.CallAsFunctionQuery(status: status, q: q, appId: appId))
    }
}

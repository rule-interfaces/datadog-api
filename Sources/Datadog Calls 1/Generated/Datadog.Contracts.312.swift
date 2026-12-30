public import Datadog_Contracts_7
public import Datadog_Types_12

extension Datadog.Path.V2.ErrorTracking.Issues {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ErrorTracking.Issues {
    public var search: Datadog.Path.V2.ErrorTracking.Issues.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.ErrorTracking.Issues.Search {
    public func callAsFunction(
        data: Datadog.IssuesSearchRequestData,
        include: Datadog.Joined<DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunctionQuery.Include>? = nil
    ) async throws(Datadog.Failure) -> Datadog.IssuesSearchResponse {
        try await self.contract.v2.errorTracking.issues.search(
            DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunctionQuery(include: include),
            DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunction(data: data)
        )
    }
}

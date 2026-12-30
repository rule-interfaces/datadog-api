public import Datadog_Calls_1
import Datadog_Contracts_23

extension Datadog.Path.V1.Slo {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Slo {
    public var search: Datadog.Path.V1.Slo.Search { .init(contract: contract) }
}

extension Datadog.Path.V1.Slo.Search {
    public func callAsFunction(query: String? = nil, pageSize: Int64? = nil, pageNumber: Int64? = nil, includeFacets: Bool? = nil) async throws(Datadog.Failure) -> Datadog.SearchSLOResponse {
        try await self.contract.v1.slo.search(
            DatadogContracts23.V1.Slo.Search.RequestValues.CallAsFunctionQuery(query: query, pageSize: pageSize, pageNumber: pageNumber, includeFacets: includeFacets)
        )
    }
}

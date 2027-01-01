public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_23

extension Datadog.Path.V2.Synthetics.Suites {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics.Suites {
    public var search: Datadog.Path.V2.Synthetics.Suites.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Synthetics.Suites.Search {
    public func callAsFunction(
        query: String? = nil,
        sort: String? = nil,
        facetsOnly: Bool? = nil,
        start: Int64? = nil,
        count: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsSuiteSearchResponse {
        try await self.contract.v2.synthetics.suites.search(
            DatadogContracts12.V2.Synthetics.Suites.Search.RequestValues.CallAsFunctionQuery(query: query, sort: sort, facetsOnly: facetsOnly, start: start, count: count)
        )
    }
}

public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_12

extension Datadog.Path.V1 {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var search: Datadog.Path.V1.Search { .init(contract: contract) }
}

extension Datadog.Path.V1.Search {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(q: String) async throws(Datadog.Failure) -> Datadog.MetricSearchResponse {
        try await self.contract.v1.search(DatadogContracts14.V1.Search.RequestValues.CallAsFunctionQuery(q: q))
    }
}

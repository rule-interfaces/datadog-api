public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V2.Metrics {
    public struct FilteringRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var filteringRules: Datadog.Path.V2.Metrics.FilteringRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.FilteringRules {
    public func list(sort: String? = nil, pageOffset: Int64? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.MetricFilteringRuleListResponse {
        try await self.contract.v2.metrics.filteringRules.list(DatadogContracts14.V2.Metrics.FilteringRules.Request.ListQuery(sort: sort, pageOffset: pageOffset, pageLimit: pageLimit))
    }
}

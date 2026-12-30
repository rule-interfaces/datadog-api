public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V2.Metrics {
    public struct ServerFilteringRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var serverFilteringRules: Datadog.Path.V2.Metrics.ServerFilteringRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.ServerFilteringRules {
    public func list(sort: String? = nil, pageOffset: Int64? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringRuleListResponse {
        try await self.contract.v2.metrics.serverFilteringRules.list(DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.ListQuery(sort: sort, pageOffset: pageOffset, pageLimit: pageLimit))
    }

    public func create(data: Datadog.MetricServerFilteringRuleCreateData) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringRuleMutationResponse {
        try await self.contract.v2.metrics.serverFilteringRules.create(DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.Create(data: data))
    }
}

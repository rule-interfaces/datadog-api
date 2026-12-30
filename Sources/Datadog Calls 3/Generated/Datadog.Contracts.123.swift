public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V2.Metrics {
    public struct ServerFilteringRule: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Metrics {
    public func serverFilteringRule(_ id: String) -> Datadog.Path.V2.Metrics.ServerFilteringRule { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Metrics.ServerFilteringRule {
    public func get(
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        filterSearch: String? = nil,
        filterType: DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.GetQuery.FilterType? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringRuleResponse {
        try await self.contract.v2.metrics.serverFilteringRules.get(
            id: self.id,
            DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.GetQuery(pageOffset: pageOffset, pageLimit: pageLimit, filterSearch: filterSearch, filterType: filterType, sort: sort)
        )
    }

    public func replace(data: Datadog.MetricServerFilteringRuleReplaceData) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringRuleMutationResponse {
        try await self.contract.v2.metrics.serverFilteringRules.replace(id: self.id, DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.Replace(data: data))
    }

    public func update(data: Datadog.MetricServerFilteringRuleUpdateData) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringRuleMutationResponse {
        try await self.contract.v2.metrics.serverFilteringRules.update(id: self.id, DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.metrics.serverFilteringRules.delete(id: self.id) }
}

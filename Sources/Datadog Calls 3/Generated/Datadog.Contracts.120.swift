public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V2.Metrics {
    public struct AgentFilteringRule: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Metrics {
    public func agentFilteringRule(_ id: String) -> Datadog.Path.V2.Metrics.AgentFilteringRule { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Metrics.AgentFilteringRule {
    public func get(
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        filterSearch: String? = nil,
        filterType: DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.GetQuery.FilterType? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringRuleResponse {
        try await self.contract.v2.metrics.agentFilteringRules.get(
            id: self.id,
            DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.GetQuery(pageOffset: pageOffset, pageLimit: pageLimit, filterSearch: filterSearch, filterType: filterType, sort: sort)
        )
    }

    public func replace(data: Datadog.MetricAgentFilteringRuleReplaceData) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringRuleMutationResponse {
        try await self.contract.v2.metrics.agentFilteringRules.replace(id: self.id, DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.Replace(data: data))
    }

    public func update(data: Datadog.MetricAgentFilteringRuleUpdateData) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringRuleMutationResponse {
        try await self.contract.v2.metrics.agentFilteringRules.update(id: self.id, DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.metrics.agentFilteringRules.delete(id: self.id) }
}

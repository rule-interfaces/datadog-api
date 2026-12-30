public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V2.Metrics {
    public struct AgentFilteringRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var agentFilteringRules: Datadog.Path.V2.Metrics.AgentFilteringRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.AgentFilteringRules {
    public func list(sort: String? = nil, pageOffset: Int64? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringRuleListResponse {
        try await self.contract.v2.metrics.agentFilteringRules.list(DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.ListQuery(sort: sort, pageOffset: pageOffset, pageLimit: pageLimit))
    }

    public func create(data: Datadog.MetricAgentFilteringRuleCreateData) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringRuleMutationResponse {
        try await self.contract.v2.metrics.agentFilteringRules.create(DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.Create(data: data))
    }
}

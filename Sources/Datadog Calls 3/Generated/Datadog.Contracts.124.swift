public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_12
public import Datadog_Types_18

extension Datadog.Path.V2.Metrics {
    public struct TagAggregationRule: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Metrics {
    public func tagAggregationRule(_ id: String) -> Datadog.Path.V2.Metrics.TagAggregationRule { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Metrics.TagAggregationRule {
    public func get(pageOffset: Int64? = nil, pageLimit: Int64? = nil, filterSearch: String? = nil) async throws(Datadog.Failure) -> Datadog.MetricTagAggregationRuleResponse {
        try await self.contract.v2.metrics.tagAggregationRules.get(
            id: self.id,
            DatadogContracts14.V2.Metrics.TagAggregationRules.Request.GetQuery(pageOffset: pageOffset, pageLimit: pageLimit, filterSearch: filterSearch)
        )
    }

    public func update(data: Datadog.MetricTagAggregationRuleUpdateData) async throws(Datadog.Failure) -> Datadog.MetricTagAggregationRuleMutationResponse {
        try await self.contract.v2.metrics.tagAggregationRules.update(id: self.id, DatadogContracts14.V2.Metrics.TagAggregationRules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.metrics.tagAggregationRules.delete(id: self.id) }
}

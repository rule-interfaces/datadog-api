public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_12
public import Datadog_Types_18

extension Datadog.Path.V2.Metrics {
    public struct TagAggregationRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var tagAggregationRules: Datadog.Path.V2.Metrics.TagAggregationRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.TagAggregationRules {
    public func list() async throws(Datadog.Failure) -> Datadog.MetricTagAggregationRuleListResponse { try await self.contract.v2.metrics.tagAggregationRules.list() }

    public func create(data: Datadog.MetricTagAggregationRuleCreateData) async throws(Datadog.Failure) -> Datadog.MetricTagAggregationRuleMutationResponse {
        try await self.contract.v2.metrics.tagAggregationRules.create(DatadogContracts14.V2.Metrics.TagAggregationRules.Request.Create(data: data))
    }
}

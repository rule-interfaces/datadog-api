public import Datadog_Calls_1
import Datadog_Contracts_7
public import Datadog_Types_18

extension Datadog.Path.V2.Metrics {
    public struct TagAggregationEstimates: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var tagAggregationEstimates: Datadog.Path.V2.Metrics.TagAggregationEstimates { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.TagAggregationEstimates {
    public func list(filterMetricName: String) async throws(Datadog.Failure) -> Datadog.MetricTagAggregationEstimateListResponse {
        try await self.contract.v2.metrics.tagAggregationEstimates.list(DatadogContracts7.V2.Metrics.TagAggregationEstimates.Request.ListQuery(filterMetricName: filterMetricName))
    }
}

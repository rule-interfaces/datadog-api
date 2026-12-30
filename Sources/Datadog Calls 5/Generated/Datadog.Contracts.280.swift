public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V2.Metric {
    public struct Estimate: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metric {
    public var estimate: Datadog.Path.V2.Metric.Estimate { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metric.Estimate {
    public func get(
        filterGroups: String? = nil,
        filterExcludeTagsMode: Bool? = nil,
        filterHoursAgo: Int32? = nil,
        filterNumAggregations: Int32? = nil,
        filterPct: Bool? = nil,
        filterTimespanH: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.MetricEstimateResponse {
        try await self.contract.v2.metrics.estimate.get(
            metricName: self.metricName,
            DatadogContracts14.V2.Metrics.Estimate.Request.GetQuery(
                filterGroups: filterGroups,
                filterExcludeTagsMode: filterExcludeTagsMode,
                filterHoursAgo: filterHoursAgo,
                filterNumAggregations: filterNumAggregations,
                filterPct: filterPct,
                filterTimespanH: filterTimespanH
            )
        )
    }
}

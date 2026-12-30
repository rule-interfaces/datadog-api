public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct Metrics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var metrics: Datadog.Path.V2.Metrics { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics {
    public func list(
        filterConfigured: Bool? = nil,
        filterIsConfigurable: Bool? = nil,
        filterIsCustom: Bool? = nil,
        filterTagsConfigured: String? = nil,
        filterMetricType: DatadogContracts14.V2.Metrics.Request.ListQuery.FilterMetricType? = nil,
        filterIncludePercentiles: Bool? = nil,
        filterQueried: Bool? = nil,
        filterQueriedWindowSeconds: Int64? = nil,
        filterTags: String? = nil,
        filterRelatedAssets: Bool? = nil,
        filterMetricsId: String? = nil,
        filterHistoricalMetrics: Bool? = nil,
        include: String? = nil,
        sort: String? = nil,
        windowSeconds: Int64? = nil,
        pageSize: Int32? = nil,
        pageCursor: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.MetricsAndMetricTagConfigurationsResponse {
        try await self.contract.v2.metrics.list(
            DatadogContracts14.V2.Metrics.Request.ListQuery(
                filterConfigured: filterConfigured,
                filterIsConfigurable: filterIsConfigurable,
                filterIsCustom: filterIsCustom,
                filterTagsConfigured: filterTagsConfigured,
                filterMetricType: filterMetricType,
                filterIncludePercentiles: filterIncludePercentiles,
                filterQueried: filterQueried,
                filterQueriedWindowSeconds: filterQueriedWindowSeconds,
                filterTags: filterTags,
                filterRelatedAssets: filterRelatedAssets,
                filterMetricsId: filterMetricsId,
                filterHistoricalMetrics: filterHistoricalMetrics,
                include: include,
                sort: sort,
                windowSeconds: windowSeconds,
                pageSize: pageSize,
                pageCursor: pageCursor
            )
        )
    }
}

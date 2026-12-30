public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V2.Metric {
    public struct AllTags: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metric {
    public var allTags: Datadog.Path.V2.Metric.AllTags { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metric.AllTags {
    public func list(
        windowSeconds: Int64? = nil,
        filterTags: String? = nil,
        filterMatch: String? = nil,
        filterIncludeTagValues: Bool? = nil,
        filterAllowPartial: Bool? = nil,
        pageLimit: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.MetricAllTagsResponse {
        try await self.contract.v2.metrics.allTags.list(
            metricName: self.metricName,
            DatadogContracts14.V2.Metrics.AllTags.Request.ListQuery(
                windowSeconds: windowSeconds,
                filterTags: filterTags,
                filterMatch: filterMatch,
                filterIncludeTagValues: filterIncludeTagValues,
                filterAllowPartial: filterAllowPartial,
                pageLimit: pageLimit
            )
        )
    }
}

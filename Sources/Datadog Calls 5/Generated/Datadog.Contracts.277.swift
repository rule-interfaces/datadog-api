public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_21

extension Datadog.Path.V2.Metric {
    public struct ActiveConfigurations: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metric {
    public var activeConfigurations: Datadog.Path.V2.Metric.ActiveConfigurations { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metric.ActiveConfigurations {
    public func list(windowSeconds: Int64? = nil) async throws(Datadog.Failure) -> Datadog.MetricSuggestedTagsAndAggregationsResponse {
        try await self.contract.v2.metrics.activeConfigurations.list(metricName: self.metricName, DatadogContracts14.V2.Metrics.ActiveConfigurations.Request.ListQuery(windowSeconds: windowSeconds))
    }
}

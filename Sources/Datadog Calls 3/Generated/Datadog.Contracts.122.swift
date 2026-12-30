public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_17

extension Datadog.Path.V2.Metrics {
    public struct HistoricalMetricsConfiguration: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metrics {
    public func historicalMetricsConfiguration(_ metricName: String) -> Datadog.Path.V2.Metrics.HistoricalMetricsConfiguration { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metrics.HistoricalMetricsConfiguration {
    public func get() async throws(Datadog.Failure) -> Datadog.HistoricalMetricsConfigurationResponse {
        try await self.contract.v2.metrics.historicalMetricsConfigurations.get(metricName: self.metricName)
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.metrics.historicalMetricsConfigurations.delete(metricName: self.metricName) }
}

public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Metrics {
    public struct DerivedMetric: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metrics {
    public func derivedMetric(_ metricName: String) -> Datadog.Path.V2.Metrics.DerivedMetric { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metrics.DerivedMetric {
    public func get() async throws(Datadog.Failure) -> Datadog.DerivedMetricResponse { try await self.contract.v2.metrics.derivedMetrics.get(metricName: self.metricName) }

    public func replace(data: Datadog.DerivedMetricCreateData) async throws(Datadog.Failure) -> Datadog.DerivedMetricResponse {
        try await self.contract.v2.metrics.derivedMetrics.replace(metricName: self.metricName, DatadogContracts14.V2.Metrics.DerivedMetrics.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.metrics.derivedMetrics.delete(metricName: self.metricName) }
}

public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_9

extension Datadog.Path.V1 {
    public struct Metric: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V1 {
    public func metric(_ metricName: String) -> Datadog.Path.V1.Metric { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V1.Metric {
    public func get() async throws(Datadog.Failure) -> Datadog.V1MetricMetadata { try await self.contract.v1.metrics.get(metricName: self.metricName) }

    public func update(
        description: String? = nil,
        integration: String? = nil,
        perUnit: String? = nil,
        shortName: String? = nil,
        statsdInterval: Int64? = nil,
        type: String? = nil,
        unit: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.V1MetricMetadata {
        try await self.contract.v1.metrics.update(
            metricName: self.metricName,
            DatadogContracts14.V1.Metrics.Request.Update(
                description: description,
                integration: integration,
                perUnit: perUnit,
                shortName: shortName,
                statsdInterval: statsdInterval,
                type: type,
                unit: unit
            )
        )
    }
}

public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V2.Metric {
    public struct TagCardinalities: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metric {
    public var tagCardinalities: Datadog.Path.V2.Metric.TagCardinalities { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metric.TagCardinalities {
    public func list() async throws(Datadog.Failure) -> Datadog.MetricTagCardinalitiesResponse { try await self.contract.v2.metrics.tagCardinalities.list(metricName: self.metricName) }
}

public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_21

extension Datadog.Path.V2.Metrics {
    public struct Metadata: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var metadata: Datadog.Path.V2.Metrics.Metadata { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.Metadata {
    public func list(filterMetricName: String) async throws(Datadog.Failure) -> Datadog.MetricMetadataListResponse {
        try await self.contract.v2.metrics.metadata.list(DatadogContracts14.V2.Metrics.Metadata.Request.ListQuery(filterMetricName: filterMetricName))
    }
}

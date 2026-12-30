public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_21

extension Datadog.Path.V2.Metric {
    public struct Volumes: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metric {
    public var volumes: Datadog.Path.V2.Metric.Volumes { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metric.Volumes {
    public func list(windowSeconds: Int64? = nil) async throws(Datadog.Failure) -> Datadog.MetricVolumesResponse {
        try await self.contract.v2.metrics.volumes.list(metricName: self.metricName, DatadogContracts14.V2.Metrics.Volumes.Request.ListQuery(windowSeconds: windowSeconds))
    }
}

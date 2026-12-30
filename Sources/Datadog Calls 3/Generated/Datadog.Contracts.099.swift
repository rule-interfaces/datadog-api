public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Logs.Config {
    public struct Metric: Sendable {
        package let contract: DatadogContracts.API
        package let metricId: String
    }
}

extension Datadog.Path.V2.Logs.Config {
    public func metric(_ metricId: String) -> Datadog.Path.V2.Logs.Config.Metric { .init(contract: contract, metricId: metricId) }
}

extension Datadog.Path.V2.Logs.Config.Metric {
    public func get() async throws(Datadog.Failure) -> Datadog.LogsMetricResponse { try await self.contract.v2.logs.config.metrics.get(metricId: self.metricId) }

    public func update(data: Datadog.LogsMetricUpdateData) async throws(Datadog.Failure) -> Datadog.LogsMetricResponse {
        try await self.contract.v2.logs.config.metrics.update(metricId: self.metricId, DatadogContracts14.V2.Logs.Config.Metrics.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.logs.config.metrics.delete(metricId: self.metricId) }
}

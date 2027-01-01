public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Rum.Config {
    public struct Metric: Sendable {
        package let contract: DatadogContracts.API
        package let metricId: String
    }
}

extension Datadog.Path.V2.Rum.Config {
    public func metric(_ metricId: String) -> Datadog.Path.V2.Rum.Config.Metric { .init(contract: contract, metricId: metricId) }
}

extension Datadog.Path.V2.Rum.Config.Metric {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMMetricResponse { try await self.contract.v2.rum.config.metrics.get(metricId: self.metricId) }

    public func update(data: Datadog.RUMMetricUpdateData) async throws(Datadog.Failure) -> Datadog.RUMMetricResponse {
        try await self.contract.v2.rum.config.metrics.update(metricId: self.metricId, DatadogContracts10.V2.Rum.Config.Metrics.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.config.metrics.delete(metricId: self.metricId) }
}

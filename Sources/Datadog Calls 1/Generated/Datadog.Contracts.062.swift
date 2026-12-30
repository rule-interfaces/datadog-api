import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Apm.Config {
    public struct Metric: Sendable {
        package let contract: DatadogContracts.API
        package let metricId: String
    }
}

extension Datadog.Path.V2.Apm.Config {
    public func metric(_ metricId: String) -> Datadog.Path.V2.Apm.Config.Metric { .init(contract: contract, metricId: metricId) }
}

extension Datadog.Path.V2.Apm.Config.Metric {
    public func get() async throws(Datadog.Failure) -> Datadog.SpansMetricResponse { try await self.contract.v2.apm.config.metrics.get(metricId: self.metricId) }

    public func update(data: Datadog.SpansMetricUpdateData) async throws(Datadog.Failure) -> Datadog.SpansMetricResponse {
        try await self.contract.v2.apm.config.metrics.update(metricId: self.metricId, DatadogContracts4.V2.Apm.Config.Metrics.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.apm.config.metrics.delete(metricId: self.metricId) }
}

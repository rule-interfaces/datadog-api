import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Apm.Config {
    public struct Metrics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Apm.Config {
    public var metrics: Datadog.Path.V2.Apm.Config.Metrics { .init(contract: contract) }
}

extension Datadog.Path.V2.Apm.Config.Metrics {
    public func list() async throws(Datadog.Failure) -> Datadog.SpansMetricsResponse { try await self.contract.v2.apm.config.metrics.list() }

    public func create(data: Datadog.SpansMetricCreateData) async throws(Datadog.Failure) -> Datadog.SpansMetricResponse {
        try await self.contract.v2.apm.config.metrics.create(DatadogContracts1.V2.Apm.Config.Metrics.Request.Create(data: data))
    }
}

public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Logs.Config {
    public struct Metrics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs.Config {
    public var metrics: Datadog.Path.V2.Logs.Config.Metrics { .init(contract: contract) }
}

extension Datadog.Path.V2.Logs.Config.Metrics {
    public func list() async throws(Datadog.Failure) -> Datadog.LogsMetricsResponse { try await self.contract.v2.logs.config.metrics.list() }

    public func create(data: Datadog.LogsMetricCreateData) async throws(Datadog.Failure) -> Datadog.LogsMetricResponse {
        try await self.contract.v2.logs.config.metrics.create(DatadogContracts14.V2.Logs.Config.Metrics.Request.Create(data: data))
    }
}

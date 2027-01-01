public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Rum.Config {
    public struct Metrics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Config {
    public var metrics: Datadog.Path.V2.Rum.Config.Metrics { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Config.Metrics {
    public func list() async throws(Datadog.Failure) -> Datadog.RUMMetricsResponse { try await self.contract.v2.rum.config.metrics.list() }

    public func create(data: Datadog.RUMMetricCreateData) async throws(Datadog.Failure) -> Datadog.RUMMetricResponse {
        try await self.contract.v2.rum.config.metrics.create(DatadogContracts10.V2.Rum.Config.Metrics.Request.Create(data: data))
    }
}

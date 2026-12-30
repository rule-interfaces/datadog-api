public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_17
public import Datadog_Types_3
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Metrics {
    public struct HistoricalMetricsConfigurations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var historicalMetricsConfigurations: Datadog.Path.V2.Metrics.HistoricalMetricsConfigurations { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.HistoricalMetricsConfigurations {
    public func create(data: Datadog.HistoricalMetricsConfigurationCreateData) async throws(Datadog.Failure) -> Datadog.HistoricalMetricsConfigurationResponse {
        try await self.contract.v2.metrics.historicalMetricsConfigurations.create(DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Request.Create(data: data)).body
    }

    public func createReply(
        data: Datadog.HistoricalMetricsConfigurationCreateData
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.HistoricalMetricsConfigurationResponse> {
        try await self.contract.v2.metrics.historicalMetricsConfigurations.create(DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Request.Create(data: data))
    }
}

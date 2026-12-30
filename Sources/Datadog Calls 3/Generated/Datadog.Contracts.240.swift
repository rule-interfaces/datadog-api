public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_23

extension Datadog.Path.V2.ProductAnalytics.Retention {
    public struct Timeseries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Retention {
    public var timeseries: Datadog.Path.V2.ProductAnalytics.Retention.Timeseries { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Retention.Timeseries {
    public func callAsFunction(data: Datadog.ProductAnalyticsFormulaRetentionRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsTimeseriesResponse {
        try await self.contract.v2.productAnalytics.retention.timeseries(DatadogContracts16.V2.ProductAnalytics.Retention.Timeseries.RequestValues.CallAsFunction(data: data))
    }
}

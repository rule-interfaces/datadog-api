public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_23

extension Datadog.Path.V2.ProductAnalytics.Analytics {
    public struct Timeseries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Analytics {
    public var timeseries: Datadog.Path.V2.ProductAnalytics.Analytics.Timeseries { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Analytics.Timeseries {
    public func callAsFunction(data: Datadog.ProductAnalyticsAnalyticsRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsTimeseriesResponse {
        try await self.contract.v2.productAnalytics.analytics.timeseries(DatadogContracts16.V2.ProductAnalytics.Analytics.Timeseries.RequestValues.CallAsFunction(data: data))
    }
}

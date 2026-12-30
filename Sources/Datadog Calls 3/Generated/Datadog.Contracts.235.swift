public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_23

extension Datadog.Path.V2.ProductAnalytics.Journey {
    public struct Timeseries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Journey {
    public var timeseries: Datadog.Path.V2.ProductAnalytics.Journey.Timeseries { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Journey.Timeseries {
    public func callAsFunction(data: Datadog.ProductAnalyticsFormulaJourneyRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsJourneyTimeseriesResponse {
        try await self.contract.v2.productAnalytics.journey.timeseries(DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries.RequestValues.CallAsFunction(data: data))
    }
}

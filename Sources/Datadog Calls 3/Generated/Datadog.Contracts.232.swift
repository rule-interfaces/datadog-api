public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_24

extension Datadog.Path.V2.ProductAnalytics.Journey {
    public struct Funnel: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Journey {
    public var funnel: Datadog.Path.V2.ProductAnalytics.Journey.Funnel { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Journey.Funnel {
    public func callAsFunction(data: Datadog.ProductAnalyticsJourneyFunnelRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsJourneyFunnelResponse {
        try await self.contract.v2.productAnalytics.journey.funnel(DatadogContracts16.V2.ProductAnalytics.Journey.Funnel.RequestValues.CallAsFunction(data: data))
    }
}

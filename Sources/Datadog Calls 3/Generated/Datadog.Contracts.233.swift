public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_18

extension Datadog.Path.V2.ProductAnalytics.Journey {
    public struct List: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Journey {
    public var list: Datadog.Path.V2.ProductAnalytics.Journey.List { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Journey.List {
    public func callAsFunction(data: Datadog.ProductAnalyticsJourneyListRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsJourneyListResponse {
        try await self.contract.v2.productAnalytics.journey.list(DatadogContracts16.V2.ProductAnalytics.Journey.List.RequestValues.CallAsFunction(data: data))
    }
}

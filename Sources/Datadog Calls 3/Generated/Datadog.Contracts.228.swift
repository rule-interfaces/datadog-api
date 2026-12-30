public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_18

extension Datadog.Path.V2.ProductAnalytics.Analytics {
    public struct List: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Analytics {
    public var list: Datadog.Path.V2.ProductAnalytics.Analytics.List { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Analytics.List {
    public func callAsFunction(data: Datadog.ProductAnalyticsAnalyticsListRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsAnalyticsListResponse {
        try await self.contract.v2.productAnalytics.analytics.list(DatadogContracts16.V2.ProductAnalytics.Analytics.List.RequestValues.CallAsFunction(data: data))
    }
}

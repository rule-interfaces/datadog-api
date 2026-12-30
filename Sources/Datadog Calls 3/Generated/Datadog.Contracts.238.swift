public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_18

extension Datadog.Path.V2.ProductAnalytics.Retention {
    public struct List: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Retention {
    public var list: Datadog.Path.V2.ProductAnalytics.Retention.List { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Retention.List {
    public func callAsFunction(data: Datadog.ProductAnalyticsRetentionListRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsRetentionListResponse {
        try await self.contract.v2.productAnalytics.retention.list(DatadogContracts16.V2.ProductAnalytics.Retention.List.RequestValues.CallAsFunction(data: data))
    }
}

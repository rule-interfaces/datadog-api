public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_23

extension Datadog.Path.V2.ProductAnalytics.Retention {
    public struct Grid: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Retention {
    public var grid: Datadog.Path.V2.ProductAnalytics.Retention.Grid { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Retention.Grid {
    public func callAsFunction(data: Datadog.ProductAnalyticsRetentionGridRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsRetentionGridResponse {
        try await self.contract.v2.productAnalytics.retention.grid(DatadogContracts16.V2.ProductAnalytics.Retention.Grid.RequestValues.CallAsFunction(data: data))
    }
}

public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_23

extension Datadog.Path.V2.ProductAnalytics {
    public struct Sankey: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics {
    public var sankey: Datadog.Path.V2.ProductAnalytics.Sankey { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Sankey {
    public func callAsFunction(data: Datadog.ProductAnalyticsSankeyRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsSankeyResponse {
        try await self.contract.v2.productAnalytics.sankey(DatadogContracts16.V2.ProductAnalytics.Sankey.RequestValues.CallAsFunction(data: data))
    }
}

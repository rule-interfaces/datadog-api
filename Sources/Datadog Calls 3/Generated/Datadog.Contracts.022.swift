public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_15
public import Datadog_Types_22

extension Datadog.Path.V2.Rum.Query.Insight {
    public struct AggregatedWaterfall: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Query.Insight {
    public var aggregatedWaterfall: Datadog.Path.V2.Rum.Query.Insight.AggregatedWaterfall { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Query.Insight.AggregatedWaterfall {
    public func create(data: Datadog.AggregatedWaterfallRequestData) async throws(Datadog.Failure) -> Datadog.AggregatedWaterfallResponse {
        try await self.contract.v2.rum.query.insight.aggregatedWaterfall.create(DatadogContracts10.V2.Rum.Query.Insight.AggregatedWaterfall.Request.Create(data: data))
    }
}

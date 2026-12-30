public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_15

extension Datadog.Path.V2.Rum.Query.Insight {
    public struct AggregatedLongTasks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Query.Insight {
    public var aggregatedLongTasks: Datadog.Path.V2.Rum.Query.Insight.AggregatedLongTasks { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Query.Insight.AggregatedLongTasks {
    public func create(data: Datadog.AggregatedLongTasksRequestData) async throws(Datadog.Failure) -> Datadog.AggregatedLongTasksResponse {
        try await self.contract.v2.rum.query.insight.aggregatedLongTasks.create(DatadogContracts18.V2.Rum.Query.Insight.AggregatedLongTasks.Request.Create(data: data))
    }
}

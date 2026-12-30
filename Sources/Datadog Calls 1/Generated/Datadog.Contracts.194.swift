import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2.Cost.Recommendations {
    public struct Aggregate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Recommendations {
    public var aggregate: Datadog.Path.V2.Cost.Recommendations.Aggregate { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Recommendations.Aggregate {
    public func callAsFunction(data: Datadog.RecommendationsAggregateRequestData) async throws(Datadog.Failure) -> Datadog.RecommendationsAggregateResponse {
        try await self.contract.v2.cost.recommendations.aggregate(DatadogContracts6.V2.Cost.Recommendations.Aggregate.RequestValues.CallAsFunction(data: data))
    }
}

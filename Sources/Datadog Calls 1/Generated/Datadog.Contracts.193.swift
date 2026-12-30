import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_20

extension Datadog.Path.V2.Cost {
    public struct Recommendations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var recommendations: Datadog.Path.V2.Cost.Recommendations { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Recommendations {
    public func create(data: Datadog.RecommendationsFilterRequestData, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Datadog.Failure) -> Datadog.CostRecommendationArray {
        try await self.contract.v2.cost.recommendations.create(
            DatadogContracts6.V2.Cost.Recommendations.Request.CreateQuery(pageSize: pageSize, pageToken: pageToken),
            DatadogContracts6.V2.Cost.Recommendations.Request.Create(data: data)
        )
    }
}

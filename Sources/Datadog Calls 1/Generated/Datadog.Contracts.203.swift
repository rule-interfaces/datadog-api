import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Cost {
    public struct Tags: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var tags: Datadog.Path.V2.Cost.Tags { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Tags {
    public func list(
        filterMetric: String? = nil,
        filterMatch: String? = nil,
        filterTags: [String]? = nil,
        filterTagKeys: [String]? = nil,
        pageSize: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.CostTagsResponse {
        try await self.contract.v2.cost.tags.list(
            DatadogContracts6.V2.Cost.Tags.Request.ListQuery(filterMetric: filterMetric, filterMatch: filterMatch, filterTags: filterTags, filterTagKeys: filterTagKeys, pageSize: pageSize)
        )
    }
}

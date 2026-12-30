import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Cost {
    public struct TagKeys: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var tagKeys: Datadog.Path.V2.Cost.TagKeys { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.TagKeys {
    public func list(filterMetric: String? = nil, filterTags: [String]? = nil) async throws(Datadog.Failure) -> Datadog.CostTagKeysResponse {
        try await self.contract.v2.cost.tagKeys.list(DatadogContracts6.V2.Cost.TagKeys.Request.ListQuery(filterMetric: filterMetric, filterTags: filterTags))
    }
}

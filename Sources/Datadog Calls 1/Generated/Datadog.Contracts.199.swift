import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Cost {
    public struct TagKey: Sendable {
        package let contract: DatadogContracts.API
        package let tagKey: String
    }
}

extension Datadog.Path.V2.Cost {
    public func tagKey(_ tagKey: String) -> Datadog.Path.V2.Cost.TagKey { .init(contract: contract, tagKey: tagKey) }
}

extension Datadog.Path.V2.Cost.TagKey {
    public func get(filterMetric: String? = nil, pageSize: Int32? = nil) async throws(Datadog.Failure) -> Datadog.CostTagKeyResponse {
        try await self.contract.v2.cost.tagKeys.get(tagKey: self.tagKey, DatadogContracts2.V2.Cost.TagKeys.Request.GetQuery(filterMetric: filterMetric, pageSize: pageSize))
    }
}

import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Cost {
    public struct TagDescription: Sendable {
        package let contract: DatadogContracts.API
        package let tagKey: String
    }
}

extension Datadog.Path.V2.Cost {
    public func tagDescription(_ tagKey: String) -> Datadog.Path.V2.Cost.TagDescription { .init(contract: contract, tagKey: tagKey) }
}

extension Datadog.Path.V2.Cost.TagDescription {
    public func get(filterCloud: String? = nil) async throws(Datadog.Failure) -> Datadog.CostTagDescriptionResponse {
        try await self.contract.v2.cost.tagDescriptions.get(tagKey: self.tagKey, DatadogContracts6.V2.Cost.TagDescriptions.Request.GetQuery(filterCloud: filterCloud))
    }

    public func replace(data: Datadog.CostTagDescriptionUpsertRequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.cost.tagDescriptions.replace(tagKey: self.tagKey, DatadogContracts6.V2.Cost.TagDescriptions.Request.Replace(data: data))
    }

    public func delete(cloud: String? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.cost.tagDescriptions.delete(tagKey: self.tagKey, DatadogContracts6.V2.Cost.TagDescriptions.Request.DeleteQuery(cloud: cloud))
    }
}

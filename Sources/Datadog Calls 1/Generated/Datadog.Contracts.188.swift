import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Cost.TagMetadata {
    public struct TagSources: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.TagMetadata {
    public var tagSources: Datadog.Path.V2.Cost.TagMetadata.TagSources { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.TagMetadata.TagSources {
    public func list(filterMonth: String, filterProvider: String? = nil, filterMetric: String? = nil) async throws(Datadog.Failure) -> Datadog.CostTagKeySourcesResponse {
        try await self.contract.v2.cost.tagMetadata.tagSources.list(
            DatadogContracts2.V2.Cost.TagMetadata.TagSources.Request.ListQuery(filterMonth: filterMonth, filterProvider: filterProvider, filterMetric: filterMetric)
        )
    }
}

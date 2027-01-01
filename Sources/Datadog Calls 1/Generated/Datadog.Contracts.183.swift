public import Datadog_Contracts_2
public import Datadog_Types_16

extension Datadog.Path.V2.Cost {
    public struct TagMetadata: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var tagMetadata: Datadog.Path.V2.Cost.TagMetadata { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.TagMetadata {
    public func list(
        filterMonth: String,
        filterProvider: String? = nil,
        filterMetric: String? = nil,
        filterTagKey: String? = nil,
        filterDaily: DatadogContracts2.V2.Cost.TagMetadata.Request.ListQuery.FilterDaily? = nil
    ) async throws(Datadog.Failure) -> Datadog.CostTagKeyMetadataResponse {
        try await self.contract.v2.cost.tagMetadata.list(
            DatadogContracts2.V2.Cost.TagMetadata.Request.ListQuery(
                filterMonth: filterMonth,
                filterProvider: filterProvider,
                filterMetric: filterMetric,
                filterTagKey: filterTagKey,
                filterDaily: filterDaily
            )
        )
    }
}

public import Datadog_Contracts_5
public import Datadog_Types_23

extension Datadog.Path.V2.Catalog {
    public struct Relation: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Catalog {
    public var relation: Datadog.Path.V2.Catalog.Relation { .init(contract: contract) }
}

extension Datadog.Path.V2.Catalog.Relation {
    public func list(
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        filterType: DatadogContracts5.V2.Catalog.Relation.Request.ListQuery.FilterType? = nil,
        filterFromRef: String? = nil,
        filterToRef: String? = nil,
        include: DatadogContracts5.V2.Catalog.Relation.Request.ListQuery.Include? = nil,
        includeDiscovered: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListRelationCatalogResponse {
        try await self.contract.v2.catalog.relation.list(
            DatadogContracts5.V2.Catalog.Relation.Request.ListQuery(
                pageOffset: pageOffset,
                pageLimit: pageLimit,
                filterType: filterType,
                filterFromRef: filterFromRef,
                filterToRef: filterToRef,
                include: include,
                includeDiscovered: includeDiscovered
            )
        )
    }
}

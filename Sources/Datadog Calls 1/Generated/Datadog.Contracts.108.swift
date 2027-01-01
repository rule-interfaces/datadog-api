public import Datadog_Contracts_2
public import Datadog_Types_24

extension Datadog.Path.V2.Catalog {
    public struct Entity: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Catalog {
    public var entity: Datadog.Path.V2.Catalog.Entity { .init(contract: contract) }
}

extension Datadog.Path.V2.Catalog.Entity {
    public func list(
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        filterId: String? = nil,
        filterRef: String? = nil,
        filterName: String? = nil,
        filterKind: String? = nil,
        filterOwner: String? = nil,
        filterRelationType: DatadogContracts2.V2.Catalog.Entity.Request.ListQuery.FilterRelationType? = nil,
        filterExcludeSnapshot: String? = nil,
        include: DatadogContracts2.V2.Catalog.Entity.Request.ListQuery.Include? = nil,
        includeDiscovered: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListEntityCatalogResponse {
        try await self.contract.v2.catalog.entity.list(
            DatadogContracts2.V2.Catalog.Entity.Request.ListQuery(
                pageOffset: pageOffset,
                pageLimit: pageLimit,
                filterId: filterId,
                filterRef: filterRef,
                filterName: filterName,
                filterKind: filterKind,
                filterOwner: filterOwner,
                filterRelationType: filterRelationType,
                filterExcludeSnapshot: filterExcludeSnapshot,
                include: include,
                includeDiscovered: includeDiscovered
            )
        )
    }

    public func create(_ request: Datadog.UpsertCatalogEntityRequest) async throws(Datadog.Failure) -> Datadog.UpsertCatalogEntityResponse {
        try await self.contract.v2.catalog.entity.create(request)
    }
}

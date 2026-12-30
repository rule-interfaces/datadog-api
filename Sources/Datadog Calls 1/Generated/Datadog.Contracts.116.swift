import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_17
public import Datadog_Types_19

extension Datadog.Path.V2.Catalog {
    public struct Kind: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Catalog {
    public var kind: Datadog.Path.V2.Catalog.Kind { .init(contract: contract) }
}

extension Datadog.Path.V2.Catalog.Kind {
    public func list(pageOffset: Int64? = nil, pageLimit: Int64? = nil, filterId: String? = nil, filterName: String? = nil) async throws(Datadog.Failure) -> Datadog.ListKindCatalogResponse {
        try await self.contract.v2.catalog.kind.list(DatadogContracts5.V2.Catalog.Kind.Request.ListQuery(pageOffset: pageOffset, pageLimit: pageLimit, filterId: filterId, filterName: filterName))
    }

    public func create(_ request: Datadog.UpsertCatalogKindRequest) async throws(Datadog.Failure) -> Datadog.UpsertCatalogKindResponse { try await self.contract.v2.catalog.kind.create(request) }
}

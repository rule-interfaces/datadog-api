import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_24
public import Datadog_Types_9

extension Datadog.Path.V2 {
    public struct ApiKeys: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var apiKeys: Datadog.Path.V2.ApiKeys { .init(contract: contract) }
}

extension Datadog.Path.V2.ApiKeys {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        filter: String? = nil,
        filterCreatedAtStart: String? = nil,
        filterCreatedAtEnd: String? = nil,
        filterModifiedAtStart: String? = nil,
        filterModifiedAtEnd: String? = nil,
        include: String? = nil,
        filterRemoteConfigReadEnabled: Bool? = nil,
        filterCategory: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.APIKeysResponse {
        try await self.contract.v2.apiKeys.list(
            DatadogContracts1.V2.ApiKeys.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                sort: sort,
                filter: filter,
                filterCreatedAtStart: filterCreatedAtStart,
                filterCreatedAtEnd: filterCreatedAtEnd,
                filterModifiedAtStart: filterModifiedAtStart,
                filterModifiedAtEnd: filterModifiedAtEnd,
                include: include,
                filterRemoteConfigReadEnabled: filterRemoteConfigReadEnabled,
                filterCategory: filterCategory
            )
        )
    }

    public func create(data: Datadog.APIKeyCreateData) async throws(Datadog.Failure) -> Datadog.APIKeyResponse {
        try await self.contract.v2.apiKeys.create(DatadogContracts1.V2.ApiKeys.Request.Create(data: data))
    }
}

import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_24
public import Datadog_Types_9

extension Datadog.Path.V2.CurrentUser {
    public struct ApplicationKeys: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CurrentUser {
    public var applicationKeys: Datadog.Path.V2.CurrentUser.ApplicationKeys { .init(contract: contract) }
}

extension Datadog.Path.V2.CurrentUser.ApplicationKeys {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        filter: String? = nil,
        filterCreatedAtStart: String? = nil,
        filterCreatedAtEnd: String? = nil,
        include: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListApplicationKeysResponse {
        try await self.contract.v2.currentUser.applicationKeys.list(
            DatadogContracts2.V2.CurrentUser.ApplicationKeys.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                sort: sort,
                filter: filter,
                filterCreatedAtStart: filterCreatedAtStart,
                filterCreatedAtEnd: filterCreatedAtEnd,
                include: include
            )
        )
    }

    public func create(data: Datadog.ApplicationKeyCreateData) async throws(Datadog.Failure) -> Datadog.ApplicationKeyResponse {
        try await self.contract.v2.currentUser.applicationKeys.create(DatadogContracts2.V2.CurrentUser.ApplicationKeys.Request.Create(data: data))
    }
}

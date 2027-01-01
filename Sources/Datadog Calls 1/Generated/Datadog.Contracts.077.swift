import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct ApplicationKeys: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var applicationKeys: Datadog.Path.V2.ApplicationKeys { .init(contract: contract) }
}

extension Datadog.Path.V2.ApplicationKeys {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        filter: String? = nil,
        filterCreatedAtStart: String? = nil,
        filterCreatedAtEnd: String? = nil,
        filterOwnedBy: String? = nil,
        include: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListApplicationKeysResponse {
        try await self.contract.v2.applicationKeys.list(
            DatadogContracts1.V2.ApplicationKeys.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                sort: sort,
                filter: filter,
                filterCreatedAtStart: filterCreatedAtStart,
                filterCreatedAtEnd: filterCreatedAtEnd,
                filterOwnedBy: filterOwnedBy,
                include: include
            )
        )
    }
}

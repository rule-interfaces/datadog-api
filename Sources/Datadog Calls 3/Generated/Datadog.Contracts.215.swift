public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_13
public import Datadog_Types_23
public import Form

extension Datadog.Path.V2 {
    public struct PersonalAccessTokens: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var personalAccessTokens: Datadog.Path.V2.PersonalAccessTokens { .init(contract: contract) }
}

extension Datadog.Path.V2.PersonalAccessTokens {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        filter: String? = nil,
        filterOwnedBy: [String]? = nil,
        filterLeaked: Bool? = nil,
        include: Datadog.Joined<String>? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListPersonalAccessTokensResponse {
        try await self.contract.v2.personalAccessTokens.list(
            DatadogContracts16.V2.PersonalAccessTokens.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                sort: sort,
                filter: filter,
                filterOwnedBy: filterOwnedBy,
                filterLeaked: filterLeaked,
                include: include
            )
        )
    }

    public func create(data: Datadog.PersonalAccessTokenCreateData) async throws(Datadog.Failure) -> Datadog.PersonalAccessTokenCreateResponse {
        try await self.contract.v2.personalAccessTokens.create(DatadogContracts16.V2.PersonalAccessTokens.Request.Create(data: data))
    }
}

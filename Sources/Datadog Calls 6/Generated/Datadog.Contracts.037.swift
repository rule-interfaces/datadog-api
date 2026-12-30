public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_14
public import Datadog_Types_23
public import Form

extension Datadog.Path.V2.ServiceAccount {
    public struct AccessTokens: Sendable {
        package let contract: DatadogContracts.API
        package let serviceAccountId: String
    }
}

extension Datadog.Path.V2.ServiceAccount {
    public var accessTokens: Datadog.Path.V2.ServiceAccount.AccessTokens { .init(contract: contract, serviceAccountId: serviceAccountId) }
}

extension Datadog.Path.V2.ServiceAccount.AccessTokens {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        filter: String? = nil,
        filterLeaked: Bool? = nil,
        include: Datadog.Joined<String>? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListServiceAccessTokensResponse {
        try await self.contract.v2.serviceAccounts.accessTokens.list(
            serviceAccountId: self.serviceAccountId,
            DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, filter: filter, filterLeaked: filterLeaked, include: include)
        )
    }

    public func create(data: Datadog.ServiceAccountAccessTokenCreateData) async throws(Datadog.Failure) -> Datadog.ServiceAccessTokenCreateResponse {
        try await self.contract.v2.serviceAccounts.accessTokens.create(serviceAccountId: self.serviceAccountId, DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.Create(data: data))
    }
}

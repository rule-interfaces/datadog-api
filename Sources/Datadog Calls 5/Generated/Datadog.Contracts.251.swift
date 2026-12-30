public import Datadog_Calls_1
public import Datadog_Contracts_10

extension Datadog.Path.V2.IdentityProvider {
    public struct Users: Sendable {
        package let contract: DatadogContracts.API
        package let idpId: String
    }
}

extension Datadog.Path.V2.IdentityProvider {
    public var users: Datadog.Path.V2.IdentityProvider.Users { .init(contract: contract, idpId: idpId) }
}

extension Datadog.Path.V2.IdentityProvider.Users {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        sortDir: DatadogContracts10.V2.IdentityProviders.Users.Request.ListQuery.SortDir? = nil,
        filter: String? = nil,
        filterStatus: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.UsersResponse {
        try await self.contract.v2.identityProviders.users.list(
            idpId: self.idpId,
            DatadogContracts10.V2.IdentityProviders.Users.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, sortDir: sortDir, filter: filter, filterStatus: filterStatus)
        )
    }
}

public import Datadog_Calls_1
public import Datadog_Contracts_16
public import Datadog_Types_24

extension Datadog.Path.V2.OrgAuthorizedClient {
    public struct UserAuthorizedClients: Sendable {
        package let contract: DatadogContracts.API
        package let orgAuthorizedClientId: String
    }
}

extension Datadog.Path.V2.OrgAuthorizedClient {
    public var userAuthorizedClients: Datadog.Path.V2.OrgAuthorizedClient.UserAuthorizedClients { .init(contract: contract, orgAuthorizedClientId: orgAuthorizedClientId) }
}

extension Datadog.Path.V2.OrgAuthorizedClient.UserAuthorizedClients {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Request.ListQuery.Sort? = nil,
        filterDisabled: String? = nil,
        filterUserName: String? = nil,
        filterUserEmail: String? = nil,
        filterUserDisabled: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.UserAuthorizedClientsResponse {
        try await self.contract.v2.orgAuthorizedClients.userAuthorizedClients.list(
            orgAuthorizedClientId: self.orgAuthorizedClientId,
            DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                sort: sort,
                filterDisabled: filterDisabled,
                filterUserName: filterUserName,
                filterUserEmail: filterUserEmail,
                filterUserDisabled: filterUserDisabled
            )
        )
    }
}

public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct UserAuthorizedClients: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var userAuthorizedClients: Datadog.Path.V2.UserAuthorizedClients { .init(contract: contract) }
}

extension Datadog.Path.V2.UserAuthorizedClients {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        filter: String? = nil,
        filterDisabled: String? = nil,
        include: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.UserAuthorizedClientsResponse {
        try await self.contract.v2.userAuthorizedClients.list(
            DatadogContracts13.V2.UserAuthorizedClients.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, filter: filter, filterDisabled: filterDisabled, include: include)
        )
    }
}

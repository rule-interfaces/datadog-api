public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct OrgAuthorizedClients: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var orgAuthorizedClients: Datadog.Path.V2.OrgAuthorizedClients { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgAuthorizedClients {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        filter: String? = nil,
        filterOauth2ClientName: String? = nil,
        filterDisabled: String? = nil,
        include: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.OrgAuthorizedClientsResponse {
        try await self.contract.v2.orgAuthorizedClients.list(
            DatadogContracts16.V2.OrgAuthorizedClients.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                sort: sort,
                filter: filter,
                filterOauth2ClientName: filterOauth2ClientName,
                filterDisabled: filterDisabled,
                include: include
            )
        )
    }
}

public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_13
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct OrgAuthorizedClient: Sendable {
        package let contract: DatadogContracts.API
        package let orgAuthorizedClientId: String
    }
}

extension Datadog.Path.V2 {
    public func orgAuthorizedClient(_ orgAuthorizedClientId: String) -> Datadog.Path.V2.OrgAuthorizedClient { .init(contract: contract, orgAuthorizedClientId: orgAuthorizedClientId) }
}

extension Datadog.Path.V2.OrgAuthorizedClient {
    public func get(
        include: String? = nil,
        filterUserAuthorizedClientsDisabled: String? = nil,
        filterUserAuthorizedClientsUserDisabled: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.OrgAuthorizedClientResponse {
        try await self.contract.v2.orgAuthorizedClients.get(
            orgAuthorizedClientId: self.orgAuthorizedClientId,
            DatadogContracts16.V2.OrgAuthorizedClients.Request.GetQuery(
                include: include,
                filterUserAuthorizedClientsDisabled: filterUserAuthorizedClientsDisabled,
                filterUserAuthorizedClientsUserDisabled: filterUserAuthorizedClientsUserDisabled
            )
        )
    }

    public func update(data: Datadog.OrgAuthorizedClientUpdateData) async throws(Datadog.Failure) -> Datadog.OrgAuthorizedClientResponse {
        try await self.contract.v2.orgAuthorizedClients.update(orgAuthorizedClientId: self.orgAuthorizedClientId, DatadogContracts16.V2.OrgAuthorizedClients.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.orgAuthorizedClients.delete(orgAuthorizedClientId: self.orgAuthorizedClientId) }
}

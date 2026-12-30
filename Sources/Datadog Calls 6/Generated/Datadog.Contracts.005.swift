public import Datadog_Calls_1
import Datadog_Contracts_16

extension Datadog.Path.V2.OrgAuthorizedClient {
    public struct UserAuthorizedClient: Sendable {
        package let contract: DatadogContracts.API
        package let orgAuthorizedClientId: String
        package let userAuthorizedClientId: String
    }
}

extension Datadog.Path.V2.OrgAuthorizedClient {
    public func userAuthorizedClient(_ userAuthorizedClientId: String) -> Datadog.Path.V2.OrgAuthorizedClient.UserAuthorizedClient {
        .init(contract: contract, orgAuthorizedClientId: orgAuthorizedClientId, userAuthorizedClientId: userAuthorizedClientId)
    }
}

extension Datadog.Path.V2.OrgAuthorizedClient.UserAuthorizedClient {
    public func delete() async throws(Datadog.Failure) {
        try await self.contract.v2.orgAuthorizedClients.userAuthorizedClients.delete(orgAuthorizedClientId: self.orgAuthorizedClientId, userAuthorizedClientId: self.userAuthorizedClientId)
    }
}

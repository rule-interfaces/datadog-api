public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct UserAuthorizedClient: Sendable {
        package let contract: DatadogContracts.API
        package let userAuthorizedClientId: String
    }
}

extension Datadog.Path.V2 {
    public func userAuthorizedClient(_ userAuthorizedClientId: String) -> Datadog.Path.V2.UserAuthorizedClient { .init(contract: contract, userAuthorizedClientId: userAuthorizedClientId) }
}

extension Datadog.Path.V2.UserAuthorizedClient {
    public func get() async throws(Datadog.Failure) -> Datadog.UserAuthorizedClientResponse {
        try await self.contract.v2.userAuthorizedClients.get(userAuthorizedClientId: self.userAuthorizedClientId)
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.userAuthorizedClients.delete(userAuthorizedClientId: self.userAuthorizedClientId) }
}

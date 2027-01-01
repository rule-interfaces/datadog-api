public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.UserAuthorizedClients {
    public struct ClientStep: Sendable {
        package let contract: DatadogContracts.API
        package let clientId: String
    }
}

extension Datadog.Path.V2.UserAuthorizedClients {
    public func client(_ clientId: String) -> Datadog.Path.V2.UserAuthorizedClients.ClientStep { .init(contract: contract, clientId: clientId) }
}

extension Datadog.Path.V2.UserAuthorizedClients.ClientStep {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.userAuthorizedClients.client.delete(clientId: self.clientId) }
}

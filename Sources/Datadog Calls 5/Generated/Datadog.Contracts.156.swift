public import Datadog_Calls_1

extension Datadog.Path.V2.UserAuthorizedClients {
    public struct Client: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.UserAuthorizedClients {
    public var client: Datadog.Path.V2.UserAuthorizedClients.Client { .init(contract: contract) }
}

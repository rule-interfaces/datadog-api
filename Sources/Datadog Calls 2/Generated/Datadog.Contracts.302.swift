public import Datadog_Calls_1

extension Datadog.Path.V2.Oauth2 {
    public struct Clients: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Oauth2 {
    public var clients: Datadog.Path.V2.Oauth2.Clients { .init(contract: contract) }
}

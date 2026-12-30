public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Oauth2: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var oauth2: Datadog.Path.V2.Oauth2 { .init(contract: contract) }
}

public import Datadog_Calls_1

extension Datadog.Path.V2.Oauth2 {
    public struct WellKnown: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Oauth2 {
    public var wellKnown: Datadog.Path.V2.Oauth2.WellKnown { .init(contract: contract) }
}

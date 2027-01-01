public import Datadog_Calls_1
public import Datadog_Calls_3

extension Datadog.Path.V2.Wif {
    public struct Oidc: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif {
    public var oidc: Datadog.Path.V2.Wif.Oidc { .init(contract: contract) }
}

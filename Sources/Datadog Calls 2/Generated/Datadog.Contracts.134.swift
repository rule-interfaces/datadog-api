public import Datadog_Calls_1

extension Datadog.Path.V2.Integrations {
    public struct Okta: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integrations {
    public var okta: Datadog.Path.V2.Integrations.Okta { .init(contract: contract) }
}

public import Datadog_Calls_1

extension Datadog.Path.V2.Integrations {
    public struct ConfluentCloud: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integrations {
    public var confluentCloud: Datadog.Path.V2.Integrations.ConfluentCloud { .init(contract: contract) }
}

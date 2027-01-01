public import Datadog_Calls_1

extension Datadog.Path.V2.Integrations {
    public struct Fastly: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integrations {
    public var fastly: Datadog.Path.V2.Integrations.Fastly { .init(contract: contract) }
}

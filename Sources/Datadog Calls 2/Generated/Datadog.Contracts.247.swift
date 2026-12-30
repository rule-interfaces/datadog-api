public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct Webhooks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var webhooks: Datadog.Path.V2.Integration.Webhooks { .init(contract: contract) }
}

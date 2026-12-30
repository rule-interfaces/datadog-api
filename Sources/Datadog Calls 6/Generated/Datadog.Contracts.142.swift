public import Datadog_Calls_1

extension Datadog.Path.V1.Integration {
    public struct Webhooks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration {
    public var webhooks: Datadog.Path.V1.Integration.Webhooks { .init(contract: contract) }
}

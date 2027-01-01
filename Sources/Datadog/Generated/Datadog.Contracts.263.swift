public import Datadog_Calls_1

extension Datadog.Path.V1.Integration.Webhooks {
    public struct Configuration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Webhooks {
    public var configuration: Datadog.Path.V1.Integration.Webhooks.Configuration { .init(contract: contract) }
}

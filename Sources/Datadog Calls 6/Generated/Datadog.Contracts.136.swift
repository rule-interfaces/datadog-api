public import Datadog_Calls_1

extension Datadog.Path.V1.Integration {
    public struct Slack: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration {
    public var slack: Datadog.Path.V1.Integration.Slack { .init(contract: contract) }
}

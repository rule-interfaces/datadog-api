public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct Slack: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var slack: Datadog.Path.V2.Integration.Slack { .init(contract: contract) }
}

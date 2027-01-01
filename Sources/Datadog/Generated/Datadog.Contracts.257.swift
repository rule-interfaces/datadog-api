public import Datadog_Calls_1

extension Datadog.Path.V1.Integration.Slack {
    public struct Configuration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Slack {
    public var configuration: Datadog.Path.V1.Integration.Slack.Configuration { .init(contract: contract) }
}

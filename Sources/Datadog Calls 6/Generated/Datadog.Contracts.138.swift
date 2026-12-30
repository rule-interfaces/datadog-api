public import Datadog_Calls_1

extension Datadog.Path.V1.Integration.Slack.Configuration {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Slack.Configuration {
    public var accounts: Datadog.Path.V1.Integration.Slack.Configuration.Accounts { .init(contract: contract) }
}

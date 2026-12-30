public import Datadog_Calls_1

extension Datadog.Path.V1.Integration.Slack.Configuration {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountName: String
    }
}

extension Datadog.Path.V1.Integration.Slack.Configuration {
    public func account(_ accountName: String) -> Datadog.Path.V1.Integration.Slack.Configuration.Account { .init(contract: contract, accountName: accountName) }
}

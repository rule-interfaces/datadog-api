public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_14
public import Datadog_Types_7

extension Datadog.Path.V1.Integration.Slack.Configuration.Account {
    public struct Channels: Sendable {
        package let contract: DatadogContracts.API
        package let accountName: String
    }
}

extension Datadog.Path.V1.Integration.Slack.Configuration.Account {
    public var channels: Datadog.Path.V1.Integration.Slack.Configuration.Account.Channels { .init(contract: contract, accountName: accountName) }
}

extension Datadog.Path.V1.Integration.Slack.Configuration.Account.Channels {
    public func list() async throws(Datadog.Failure) -> [Datadog.SlackIntegrationChannel] {
        try await self.contract.v1.integration.slack.configuration.accounts.channels.list(accountName: self.accountName)
    }

    public func create(display: Datadog.SlackIntegrationChannelDisplay? = nil, name: String? = nil) async throws(Datadog.Failure) -> Datadog.SlackIntegrationChannel {
        try await self.contract.v1.integration.slack.configuration.accounts.channels.create(
            accountName: self.accountName,
            DatadogContracts14.V1.Integration.Slack.Configuration.Accounts.Channels.Request.Create(display: display, name: name)
        )
    }
}

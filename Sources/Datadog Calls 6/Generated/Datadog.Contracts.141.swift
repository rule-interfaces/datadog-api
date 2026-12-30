public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_14
public import Datadog_Types_7

extension Datadog.Path.V1.Integration.Slack.Configuration.Account {
    public struct Channel: Sendable {
        package let contract: DatadogContracts.API
        package let accountName: String
        package let channelName: String
    }
}

extension Datadog.Path.V1.Integration.Slack.Configuration.Account {
    public func channel(_ channelName: String) -> Datadog.Path.V1.Integration.Slack.Configuration.Account.Channel { .init(contract: contract, accountName: accountName, channelName: channelName) }
}

extension Datadog.Path.V1.Integration.Slack.Configuration.Account.Channel {
    public func get() async throws(Datadog.Failure) -> Datadog.SlackIntegrationChannel {
        try await self.contract.v1.integration.slack.configuration.accounts.channels.get(accountName: self.accountName, channelName: self.channelName)
    }

    public func update(display: Datadog.SlackIntegrationChannelDisplay? = nil, name: String? = nil) async throws(Datadog.Failure) -> Datadog.SlackIntegrationChannel {
        try await self.contract.v1.integration.slack.configuration.accounts.channels.update(
            accountName: self.accountName,
            channelName: self.channelName,
            DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Request.Update(display: display, name: name)
        )
    }

    public func delete() async throws(Datadog.Failure) {
        try await self.contract.v1.integration.slack.configuration.accounts.channels.delete(accountName: self.accountName, channelName: self.channelName)
    }
}

public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            func list(accountName: String) async throws(Datadog.Failure) -> [Datadog.SlackIntegrationChannel]
            func create(
                accountName: String,
                _ request: DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SlackIntegrationChannel
            func get(accountName: String, channelName: String) async throws(Datadog.Failure) -> Datadog.SlackIntegrationChannel
            func update(
                accountName: String,
                channelName: String,
                _ request: DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SlackIntegrationChannel
            func delete(accountName: String, channelName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels: HTTP.Interface {}

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/slack/configuration/accounts"
        \.accountName
        "channels"
    }
}

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/slack/configuration/accounts"
        \.accountName
        "channels"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Request.Create.self)
    }
}

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/slack/configuration/accounts"
        \.accountName
        "channels"
        \.channelName
    }
}

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/integration/slack/configuration/accounts"
        \.accountName
        "channels"
        \.channelName
        HTTP.Body.json(DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Request.Update.self)
    }
}

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/integration/slack/configuration/accounts"
        \.accountName
        "channels"
        \.channelName
    }
}

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels {
    public enum Request {}
}

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var display: Datadog.SlackIntegrationChannelDisplay?
        public var name: String?

        public init(display: Datadog.SlackIntegrationChannelDisplay? = nil, name: String? = nil) {
            self.display = display
            self.name = name
        }
    }
}

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var display: Datadog.SlackIntegrationChannelDisplay?
        public var name: String?

        public init(display: Datadog.SlackIntegrationChannelDisplay? = nil, name: String? = nil) {
            self.display = display
            self.name = name
        }
    }
}

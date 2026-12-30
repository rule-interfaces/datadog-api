public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1.Integration.Slack.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var channels: DatadogContracts22.V1.Integration.Slack.Configuration.Accounts.Channels { get }
        }
    }
}

extension DatadogContracts22.V1.Integration.Slack.Configuration.Accounts: HTTP.Interface {}

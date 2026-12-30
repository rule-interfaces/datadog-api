public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1.Integration.Slack {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts22.V1.Integration.Slack.Configuration.Accounts { get }
        }
    }
}

extension DatadogContracts22.V1.Integration.Slack.Configuration: HTTP.Interface {}

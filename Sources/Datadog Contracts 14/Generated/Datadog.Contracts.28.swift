public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            var configuration: DatadogContracts14.V1.Integration.Slack.Configuration { get }
        }
    }
}

extension DatadogContracts14.V1.Integration.Slack: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            var userBindings: DatadogContracts12.V2.Integration.Slack.UserBindings { get }
        }
    }
}

extension DatadogContracts12.V2.Integration.Slack: HTTP.Interface {}

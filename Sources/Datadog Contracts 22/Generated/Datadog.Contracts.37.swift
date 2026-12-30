public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            var configuration: DatadogContracts22.V1.Integration.Slack.Configuration { get }
        }
    }
}

extension DatadogContracts22.V1.Integration.Slack: HTTP.Interface {}

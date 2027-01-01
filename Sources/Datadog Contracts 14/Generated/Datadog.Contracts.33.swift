public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var aws: DatadogContracts14.V1.Integration.Aws { get }
            var azure: DatadogContracts14.V1.Integration.Azure { get }
            var gcp: DatadogContracts14.V1.Integration.Gcp { get }
            var pagerduty: DatadogContracts14.V1.Integration.Pagerduty { get }
            var slack: DatadogContracts14.V1.Integration.Slack { get }
            var webhooks: DatadogContracts14.V1.Integration.Webhooks { get }
        }
    }
}

extension DatadogContracts14.V1.Integration: HTTP.Interface {}

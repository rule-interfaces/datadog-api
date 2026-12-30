public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var aws: DatadogContracts22.V1.Integration.Aws { get }
            var azure: DatadogContracts22.V1.Integration.Azure { get }
            var gcp: DatadogContracts22.V1.Integration.Gcp { get }
            var pagerduty: DatadogContracts22.V1.Integration.Pagerduty { get }
            var slack: DatadogContracts22.V1.Integration.Slack { get }
            var webhooks: DatadogContracts22.V1.Integration.Webhooks { get }
        }
    }
}

extension DatadogContracts22.V1.Integration: HTTP.Interface {}

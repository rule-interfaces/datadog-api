public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pagerduty: Pagerduty.Interface, Sendable {
        public protocol Interface {
            var configuration: DatadogContracts14.V1.Integration.Pagerduty.Configuration { get }
        }
    }
}

extension DatadogContracts14.V1.Integration.Pagerduty: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pagerduty: Pagerduty.Interface, Sendable {
        public protocol Interface {
            var configuration: DatadogContracts22.V1.Integration.Pagerduty.Configuration { get }
        }
    }
}

extension DatadogContracts22.V1.Integration.Pagerduty: HTTP.Interface {}

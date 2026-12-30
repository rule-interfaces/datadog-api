public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1.Integration.Pagerduty {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var services: DatadogContracts22.V1.Integration.Pagerduty.Configuration.Services { get }
        }
    }
}

extension DatadogContracts22.V1.Integration.Pagerduty.Configuration: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1.Integration.Pagerduty {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var services: DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services { get }
        }
    }
}

extension DatadogContracts14.V1.Integration.Pagerduty.Configuration: HTTP.Interface {}

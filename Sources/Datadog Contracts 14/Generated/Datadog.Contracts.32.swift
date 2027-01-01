public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var configuration: DatadogContracts14.V1.Integration.Webhooks.Configuration { get }
        }
    }
}

extension DatadogContracts14.V1.Integration.Webhooks: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var configuration: DatadogContracts6.V2.Integration.Webhooks.Configuration { get }
        }
    }
}

extension DatadogContracts6.V2.Integration.Webhooks: HTTP.Interface {}

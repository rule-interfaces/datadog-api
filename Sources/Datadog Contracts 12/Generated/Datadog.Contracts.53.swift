public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Integration.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var authMethod: DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod { get }
        }
    }
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration: HTTP.Interface {}

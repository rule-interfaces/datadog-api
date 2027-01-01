public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Integration.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var authMethod: DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod { get }
        }
    }
}

extension DatadogContracts6.V2.Integration.Webhooks.Configuration: HTTP.Interface {}

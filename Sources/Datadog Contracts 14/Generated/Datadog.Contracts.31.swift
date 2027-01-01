public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1.Integration.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var customVariables: DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables { get }
            var webhooks: DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks { get }
        }
    }
}

extension DatadogContracts14.V1.Integration.Webhooks.Configuration: HTTP.Interface {}

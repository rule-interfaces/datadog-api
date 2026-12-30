public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1.Integration.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var customVariables: DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables { get }
            var webhooks: DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks { get }
        }
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration: HTTP.Interface {}
